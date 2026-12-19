import Foundation
import NewEraNucleo
import SwiftUI

/// Por qué corre un ciclo (sincronizar, avisar, programar).
enum OrigenCiclo: Sendable {
    case arranque, abrir, segundoPlano, notificacion, emparejado, accion
}

/// Qué pantalla toca.
enum Pantalla: Equatable {
    case emparejar
    case ayuda
    case toma(TomaPrevista)
    case pregunta(RondaControl)
    case inicio
}

/// Todo lo del reloj: estado guardado, cartero, avisos y notificaciones.
/// La lógica que no es de pantalla está en `NewEraNucleo` (con pruebas).
@MainActor
final class ModeloReloj: ObservableObject {
    static let compartido = ModeloReloj()

    @Published private(set) var datos: DatosEmparejamiento?
    @Published private(set) var estado = EstadoReloj()
    @Published private(set) var ahora = Date()
    @Published private(set) var bateriaBaja = false
    @Published private(set) var avisandoAyuda = false
    @Published var mostrandoAyuda = false

    private var cola: [Evento] = []
    private var fabrica: FabricaEventos?
    private var ocupado = false
    private var otraVez = false
    private var reloj: Timer?
    private var ultimaPosicion: Date?
    /// Avisos que fallaron: no se reintentan hasta esta hora.
    private var pausados: [String: Date] = [:]
    /// Ya se apuntó un `aviso_enviado` fallido para esta clave.
    private var fallosApuntados: Set<String> = []
    private var arrancado = false

    let voz = Voz()
    let ubicador = Ubicador()
    private let ntfy = CanalNtfy()

    private var ahoraMs: Int64 { Int64(Date().timeIntervalSince1970 * 1000) }

    var zona: String { estado.zonaHoraria ?? datos?.zonaHoraria ?? TimeZone.current.identifier }

    // MARK: Arranque y emparejamiento

    func arrancar() async {
        guard !arrancado else { return }
        arrancado = true
        datos = Llavero.leer()
        estado = Almacen.cargarEstado()
        cola = Almacen.cargarCola()
        prepararFabrica()
        reloj = Timer.scheduledTimer(withTimeInterval: 30, repeats: true) { _ in
            Task { @MainActor in ModeloReloj.compartido.tic() }
        }
        await Notificaciones.pedirPermiso()
        if datos != nil, estado.ubicacionVigente { ubicador.pedirPermiso() }
        await ciclo(.arranque)
    }

    private func prepararFabrica() {
        guard let d = datos else {
            fabrica = nil
            return
        }
        fabrica = FabricaEventos(circuloId: d.circuloId, personaId: d.personaId, dispositivo: Almacen.dispositivo)
    }

    /// Llegan del iPhone la clave y el cartero.
    func emparejado(_ nuevos: DatosEmparejamiento) async {
        if nuevos == datos { return }
        if let viejos = datos, viejos.circuloId != nuevos.circuloId || viejos.claveHex != nuevos.claveHex {
            // Otro círculo: se empieza de cero (lo viejo no se puede leer).
            Almacen.vaciar()
            estado = EstadoReloj()
            cola = []
        }
        guard Llavero.guardar(nuevos) else { return }
        datos = nuevos
        prepararFabrica()
        await ciclo(.emparejado)
    }

    func senalIphone() {
        estado.ultimaSenalIphone = max(estado.ultimaSenalIphone ?? 0, ahoraMs)
    }

    private func tic() {
        ahora = Date()
        if EnlaceTelefono.compartido.iphoneCerca { senalIphone() }
        revisarBateria()
    }

    // MARK: Lo que se ve

    var tomas: [TomaPrevista] {
        let t = ahoraMs
        return Horario.proximasTomas(
            versiones: estado.versionesPauta, desde: t - 24 * 3_600_000, hasta: t + PlanNotificaciones.horizonte)
    }

    var rondas: [RondaControl] {
        let t = ahoraMs
        return Rondas.rondas(
            ajustes: estado.ajustesControl, zona: zona, desde: t - 3_600_000, hasta: t + PlanNotificaciones.horizonte,
            tomas: tomas.map(\.previstaPara))
    }

    var pantalla: Pantalla {
        _ = ahora  // se recalcula con el reloj
        if datos == nil { return .emparejar }
        if mostrandoAyuda { return .ayuda }
        let t = ahoraMs
        if let toma = Agenda.tomaEnCurso(tomas, hechas: estado.idsHechas, ahora: t) { return .toma(toma) }
        if let r = Agenda.rondaAbierta(rondas, respondidas: estado.rondasRespondidas, ahora: t) {
            return .pregunta(r)
        }
        return .inicio
    }

    var proximaToma: TomaPrevista? { Agenda.proxima(tomas, hechas: estado.idsHechas, ahora: ahoraMs) }

    func medicamento(_ t: TomaPrevista) -> FichaMedicamento? { estado.medicamento(deToma: t) }

    func foto(_ t: TomaPrevista) -> URL? {
        guard let id = medicamento(t)?.fotoPastillaId, estado.fotos.contains(id) else { return nil }
        return Almacen.url(MaterializadorReloj.archivoFoto(id))
    }

    func vozPreferida(_ t: TomaPrevista) -> String? {
        estado.pautas[t.pautaVersionId]?.vozId
    }

    /// Una notificación abre su toma o su pregunta (si aún toca: la
    /// pantalla sale sola de la hora y de lo que está hecho).
    func abrir(sujeto: String?) {
        guard sujeto != nil else { return }
        mostrandoAyuda = false
        ahora = Date()
    }

    // MARK: Acciones de la persona

    func confirmarToma(_ t: TomaPrevista) {
        guard estado.hechas[t.id] == nil, var f = fabrica else { return }
        let e = f.tomaConfirmada(t.id, ahora: ahoraMs)
        fabrica = f
        registrar(e)
        voz.sonar(estado.frase(uso: "muy_bien", vozPreferida: vozPreferida(t))?.archivo)
        Task {
            await Notificaciones.quitar(sujeto: t.id)
            await registrarPosicion(origen: "alarma")
            await ciclo(.accion)
        }
    }

    func responder(ronda: RondaControl, tipo: String, uso: String, respuesta: String, tiempoMs: Int64) {
        guard var f = fabrica else { return }
        let t = ahoraMs
        let dolorAntes = estado.dolorAntes(zona: zona, ahora: t)
        let r = PreguntaRespondida(
            ronda: ronda.id, tipo: tipo, respuesta: respuesta, tiempoMs: tiempoMs, origen: "reloj", preguntaId: nil)
        let e = f.preguntaRespondida(r, ahora: t)
        fabrica = f
        registrar(e)
        Task { await Notificaciones.quitar(sujeto: ronda.id) }
        if let a = ReglasAviso.alResponder(tipo: tipo, respuesta: respuesta, ronda: ronda.id, dolorAntes: dolorAntes, ahora: t) {
            Task { await avisar(a, nacidoEnReloj: true) }
        }
    }

    func terminarRonda() {
        Task { await ciclo(.accion) }
    }

    func pedirAyuda() {
        guard var f = fabrica, !avisandoAyuda else { return }
        mostrandoAyuda = true
        avisandoAyuda = true
        let e = f.ayudaPedida(ahora: ahoraMs)
        fabrica = f
        registrar(e)
        Task {
            await avisar(AvisoPendiente(motivo: .ayudaPedida, sujeto: e.ulid, vence: e.ocurridoEn), nacidoEnReloj: true)
            await registrarPosicion(origen: "ayuda")
            await subir()
            avisandoAyuda = false
        }
    }

    // MARK: Eventos

    /// Aplica el evento al estado (como si llegara del cartero) y lo deja en
    /// la cola de subida.
    private func registrar(_ e: Evento) {
        guard let d = datos else { return }
        let m = MaterializadorReloj(circuloId: d.circuloId, dispositivoIphone: d.dispositivoIphone)
        Almacen.aplicar(m.aplicar(e, a: &estado))
        cola.append(e)
        Almacen.guardar(estado)
        Almacen.guardar(cola: cola)
    }

    private func subir() async {
        guard let d = datos, !cola.isEmpty,
            let s = try? SincronizadorReloj(datos: d, remitente: Almacen.dispositivo)
        else { return }
        let enviados = cola
        let aceptados = await s.enviar(enviados)
        cola.removeAll { aceptados.contains($0.ulid) }
        Almacen.guardar(cola: cola)
    }

    // MARK: Ciclo

    /// Recibe del cartero, sube lo pendiente, avisa si toca, programa las
    /// notificaciones y mira la batería y la posición. Si ya hay uno en
    /// marcha, se repite al acabar.
    func ciclo(_ origen: OrigenCiclo) async {
        if !arrancado && origen != .arranque {
            await arrancar()
            return
        }
        if ocupado {
            otraVez = true
            return
        }
        ocupado = true
        defer { ocupado = false }
        repeat {
            otraVez = false
            await pasada()
        } while otraVez
    }

    private func pasada() async {
        ahora = Date()
        guard let d = datos, let s = try? SincronizadorReloj(datos: d, remitente: Almacen.dispositivo) else { return }
        var e = estado
        if let r = try? await s.recibir(&e) {
            Almacen.aplicar(r.cambios)
            if r.alDia { Almacen.borrar(e.podar(ahora: ahoraMs)) }
            estado = e
            Almacen.guardar(estado)
        }
        await subir()
        if EnlaceTelefono.compartido.iphoneCerca { senalIphone() }
        await revisarAvisos()
        await reprogramarNotificaciones()
        revisarBateria()
        await posicionPeriodica()
        await subir()
    }

    // MARK: Avisos

    private func revisarAvisos() async {
        let lista = ReglasAviso.deducidos(
            tomas: tomas, rondas: rondas, hechas: estado.idsHechas, respondidas: estado.rondasRespondidas, ahora: ahoraMs)
        for a in lista { await avisar(a, nacidoEnReloj: false) }
    }

    /// Próxima vez que hay que mirar los avisos (para la tarea en segundo
    /// plano): el siguiente vencimiento, con el margen de respaldo.
    func proximaRevision() -> Date? {
        let t = ahoraMs
        var instantes = [Int64]()
        for x in tomas where estado.hechas[x.id] == nil {
            for e in [1, 2] { instantes.append(x.previstaPara + Int64(ReglasAviso.minutoEscalon[e]!) * 60_000) }
        }
        for r in rondas where !estado.rondasRespondidas.contains(r.id) {
            instantes.append(r.hora + Rondas.esperaRespuesta)
        }
        guard let siguiente = instantes.map({ $0 + ReglasAviso.esperaRespaldo }).filter({ $0 > t }).min() else { return nil }
        return Date(timeIntervalSince1970: Double(siguiente) / 1000)
    }

    /// Envía `a` a quien le toque si el reloj debe hacerlo (`ReglasAviso`),
    /// sin repetir lo ya apuntado en el cartero, y apunta `aviso_enviado`.
    private func avisar(_ a: AvisoPendiente, nacidoEnReloj: Bool) async {
        guard let d = datos else { return }
        for m in ReglasAviso.destinatarios(estado.familiares, escalon: a.escalon) {
            let clave = ReglasAviso.clave(a, miembroId: m)
            if let p = pausados[clave], p > Date() { continue }
            let debe = ReglasAviso.relojDebeAvisar(
                a, nacidoEnReloj: nacidoEnReloj, yaEnviado: estado.avisosEnviados[clave] != nil,
                ultimaSenalIphone: estado.ultimaSenalIphone, ahora: ahoraMs)
            guard debe, let tema = try? TemaAviso.derivar(claveHex: d.claveHex, miembroId: m) else { continue }
            // Reserva en memoria mientras se envía.
            pausados[clave] = Date(timeIntervalSinceNow: 5 * 60)
            let r = await ntfy.publicar(tema: tema, prioridad: a.motivo.prioridad)
            guard var f = fabrica else { continue }
            if r == .enviado {
                pausados[clave] = nil
                registrar(f.avisoEnviado(a, miembroId: m, resultado: .enviado, ahora: ahoraMs))
            } else {
                pausados[clave] = Date(timeIntervalSinceNow: 2 * 60)
                if !fallosApuntados.contains(clave) {
                    fallosApuntados.insert(clave)
                    registrar(f.avisoEnviado(a, miembroId: m, resultado: .fallido, ahora: ahoraMs))
                }
            }
            fabrica = f
        }
    }

    // MARK: Notificaciones

    private func reprogramarNotificaciones() async {
        let plan = PlanNotificaciones.calcular(
            tomas: tomas, rondas: rondas, hechas: estado.idsHechas, respondidas: estado.rondasRespondidas,
            ahora: ahoraMs)
        var nombres = [String: String]()
        for t in tomas { nombres[t.id] = medicamento(t)?.nombreParaPersona ?? "" }
        let n = nombres
        await Notificaciones.reprogramar(plan) { x in
            switch x.tipo {
            case .toma: return ("Es la hora de la pastilla", n[x.sujeto] ?? "")
            case .ronda: return ("¿Cómo estás?", "Toca para contestar")
            }
        }
    }

    // MARK: Batería y posición

    private func revisarBateria() {
        guard var f = fabrica else { return }
        let b = Bateria.leer()
        var eb = estado.bateria
        let decision = eb.evaluar(nivel: b.nivel, cargando: b.cargando) { f.ulid(ahora: ahoraMs) }
        fabrica = f
        bateriaBaja = decision.mostrar
        if eb != estado.bateria {
            estado.bateria = eb
            Almacen.guardar(estado)
        }
        if decision.sonar { voz.sonar(estado.frase(uso: "cargar")?.archivo) }
        if decision.avisar, let s = eb.sujetoAviso {
            Task { await avisar(AvisoPendiente(motivo: .bateriaBaja, sujeto: s, vence: ahoraMs), nacidoEnReloj: true) }
        }
    }

    /// Cada 15 min, si el iPhone no está cerca y la ubicación está encendida.
    private func posicionPeriodica() async {
        guard !EnlaceTelefono.compartido.iphoneCerca else { return }
        if let u = ultimaPosicion, Date().timeIntervalSince(u) < 15 * 60 { return }
        await registrarPosicion(origen: "segundo_plano")
    }

    private func registrarPosicion(origen: String) async {
        guard estado.ubicacionVigente, fabrica != nil else { return }
        ubicador.pedirPermiso()
        guard let p = await ubicador.leer(), var f = fabrica else { return }
        ultimaPosicion = Date()
        let u = UbicacionRegistrada(
            lat: p.lat, lon: p.lon, precision: p.precision, bateria: Bateria.leer().nivel, origen: origen)
        let e = f.ubicacion(u, ahora: ahoraMs)
        fabrica = f
        registrar(e)
    }
}
