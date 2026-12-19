// Pruebas de la lógica del reloj que no es de pantalla: zonas, tomas,
// rondas y destinatarios contra los vectores del código Dart real
// (`horarios.json`, de `safety_core/test/vectores_horarios_reloj_test.dart`),
// y notificaciones, avisos, batería, preguntas y estado. Todo inventado.

import Foundation
import XCTest

@testable import NewEraNucleo

private func json(_ nombre: String) throws -> ValorJSON {
    let url = try XCTUnwrap(Bundle.module.url(forResource: nombre, withExtension: "json"))
    return try ValorJSON.analizar(Data(contentsOf: url))
}

extension ValorJSON {
    fileprivate var lista: [ValorJSON] { comoLista ?? [] }
    fileprivate func e(_ k: String) -> Int64 { self[k]?.comoEntero ?? -999 }
    fileprivate func s(_ k: String) -> String { self[k]?.comoTexto ?? "" }
}

final class HorariosComoDartTests: XCTestCase {
    func testZonas() throws {
        let v = try json("horarios")
        for c in v["zonas"]!.lista {
            XCTAssertEqual(
                Zonas.horaLocalAUtc(c.s("zona"), Int(c.e("anio")), Int(c.e("mes")), Int(c.e("dia")),
                                    Int(c.e("hora")), Int(c.e("minuto"))),
                c.e("utc"), "\(c.s("zona")) \(c.e("mes"))/\(c.e("dia")) \(c.e("hora")):\(c.e("minuto"))")
        }
        for c in v["fechas"]!.lista {
            let f = Zonas.fechaLocal(c.s("zona"), c.e("utc"))
            XCTAssertEqual(f, FechaCivil(anio: Int(c.e("anio")), mes: Int(c.e("mes")), dia: Int(c.e("dia"))))
        }
    }

    func testFechaCivil() {
        XCTAssertEqual(FechaCivil(anio: 1970, mes: 1, dia: 1).diasDesdeEpoca, 0)
        XCTAssertEqual(FechaCivil(anio: 1970, mes: 1, dia: 1).diaSemana, 4)
        XCTAssertEqual(FechaCivil(anio: 2026, mes: 12, dia: 19).diaSemana, 6) // sábado
        XCTAssertEqual(FechaCivil(anio: 2026, mes: 12, dia: 21).diaSemana, 1) // lunes
        for d in [-1000, -1, 0, 59, 365, 10957, 20806, 30000] {
            XCTAssertEqual(FechaCivil(diasDesdeEpoca: d).diasDesdeEpoca, d)
        }
        XCTAssertEqual(FechaCivil(anio: 2028, mes: 2, dia: 28).sumando(dias: 1), FechaCivil(anio: 2028, mes: 2, dia: 29))
        XCTAssertEqual(FechaCivil(anio: 2026, mes: 12, dia: 31).sumando(dias: 1).compacta, "20270101")
    }

    func testTomas() throws {
        let v = try json("horarios")
        let pautas = v["pautas"]!.lista.compactMap { FichaPauta(fila: $0) }
        XCTAssertEqual(pautas.count, 4)
        for c in v["tomas"]!.lista {
            let r = Horario.proximasTomas(versiones: pautas, desde: c.e("desde"), hasta: c.e("hasta"))
            let esperadas = c["tomas"]!.lista
            XCTAssertEqual(r.map(\.id), esperadas.map { $0.s("id") })
            XCTAssertEqual(r.map(\.previstaPara), esperadas.map { $0.e("previstaPara") })
            XCTAssertEqual(r.map(\.pautaVersionId), esperadas.map { $0.s("pautaVersionId") })
            XCTAssertEqual(r.map(\.fechaLocal), esperadas.map { $0.s("fechaLocal") })
            XCTAssertEqual(r.map(\.horaLocal), esperadas.map { $0.s("horaLocal") })
        }
        // El id es el mismo que calcula `FichaPauta.idToma`.
        let p = pautas[0]
        XCTAssertEqual(p.idToma(anio: 2026, mes: 3, dia: 27, hora: "09:00"), "pauta-a_20260327_0900")
    }

    func testRondas() throws {
        let v = try json("horarios")
        for c in v["rondas"]!.lista {
            let f = c["ajustes"]!
            let ajustes = AjustesControl(
                activado: f["activado"]!.comoBooleano!, desde: Int(f.e("desde_hora")), hasta: Int(f.e("hasta_hora")),
                cadaHoras: Int(f.e("cada_horas")), activoDesde: f["activo_desde"]?.comoEntero)
            let r = Rondas.rondas(
                ajustes: ajustes, zona: c.s("zona"), desde: c.e("desde"), hasta: c.e("hasta"),
                tomas: c["tomas"]!.lista.compactMap(\.comoEntero))
            let esperadas = c["rondas"]!.lista
            XCTAssertEqual(r.map(\.id), esperadas.map { $0.s("id") })
            XCTAssertEqual(r.map(\.hora), esperadas.map { $0.e("hora") })
            XCTAssertEqual(r.map(\.enPunto), esperadas.map { $0.e("enPunto") })
            XCTAssertEqual(r.map(\.fechaLocal), esperadas.map { $0.s("fechaLocal") })
            XCTAssertEqual(r.map(\.horaLocal), esperadas.map { $0.s("horaLocal") })
            if f["activado"]!.comoBooleano! {
                XCTAssertNotNil(AjustesControl(fila: f))
            }
        }
        XCTAssertTrue(Rondas.esIdRonda("ronda_20261219_0900"))
        XCTAssertFalse(Rondas.esIdRonda("pauta-a_20261219_0900"))
        XCTAssertNil(AjustesControl(fila: try ValorJSON.analizar(
            #"{"activado":true,"desde_hora":5,"hasta_hora":21,"cada_horas":1,"modificado_en":0}"#)))
    }

    func testDestinatariosYMotivos() throws {
        let v = try json("horarios")
        for c in v["destinatarios"]!.lista {
            let f = c["familiares"]!.lista.map { (x: ValorJSON) -> FamiliarAviso in
                var orden: Int?
                if let o = x["orden"]?.comoEntero { orden = Int(o) }
                return FamiliarAviso(id: x.s("id"), orden: orden)
            }
            XCTAssertEqual(ReglasAviso.porPuesto(f), c["por_puesto"]!.lista.compactMap(\.comoTexto))
            for e in 0...3 {
                XCTAssertEqual(
                    ReglasAviso.destinatarios(f, escalon: e),
                    c["escalones"]!["\(e)"]!.lista.compactMap(\.comoTexto))
            }
        }
        guard case .objeto(let motivos) = v["motivos"]! else { return XCTFail() }
        XCTAssertEqual(motivos.count, MotivoAviso.allCases.count)
        for par in motivos {
            let m = try XCTUnwrap(MotivoAviso(rawValue: par.clave))
            XCTAssertEqual(Int64(m.prioridad), par.valor.comoEntero)
        }
    }
}

// MARK: - Notificaciones, agenda y preguntas

private let minuto: Int64 = 60_000

private func toma(_ id: String, _ t: Int64) -> TomaPrevista {
    TomaPrevista(id: id, pautaId: "p", pautaVersionId: "v", medicamentoId: "m", previstaPara: t,
                 fechaLocal: "2026-12-19", horaLocal: "09:00")
}

private func ronda(_ id: String, _ t: Int64) -> RondaControl {
    RondaControl(id: id, fechaLocal: "2026-12-19", horaLocal: "10:00", enPunto: t, hora: t)
}

final class PlanRelojTests: XCTestCase {
    func testNotificacionesDeTomasYRondas() {
        let ahora: Int64 = 1_000 * minuto
        let tomas = [toma("t1", ahora + 10 * minuto), toma("t2", ahora - 3 * minuto), toma("hecha", ahora + 20 * minuto)]
        let rondas = [ronda("ronda_a", ahora + 30 * minuto), ronda("ronda_b", ahora + 40 * minuto)]
        let r = PlanNotificaciones.calcular(
            tomas: tomas, rondas: rondas, hechas: ["hecha"], respondidas: ["ronda_b"], ahora: ahora)
        XCTAssertEqual(r.map(\.id), ["t2#2", "t1#0", "t1#1", "t1#2", "ronda_a#0", "ronda_a#1"])
        XCTAssertEqual(r.first?.fecha, ahora + 2 * minuto)
        XCTAssertEqual(PlanNotificaciones.sujeto(deId: "ronda_a#1"), "ronda_a")
        XCTAssertEqual(PlanNotificaciones.sujeto(deId: "sin"), "sin")
    }

    func testNotificacionesConTopeYHorizonte() {
        let ahora: Int64 = 0
        let tomas = (1...40).map { toma("t\($0)", Int64($0) * 60 * minuto) }
        let r = PlanNotificaciones.calcular(tomas: tomas, rondas: [], hechas: [], respondidas: [], ahora: ahora)
        XCTAssertEqual(r.count, PlanNotificaciones.tope)
        XCTAssertTrue(r.allSatisfy { $0.fecha < PlanNotificaciones.horizonte })
        XCTAssertEqual(r, r.sorted { $0.fecha < $1.fecha })
        let lejos = PlanNotificaciones.calcular(
            tomas: [toma("x", 49 * 60 * minuto)], rondas: [], hechas: [], respondidas: [], ahora: 0)
        XCTAssertTrue(lejos.isEmpty)
    }

    func testAgenda() {
        let ahora: Int64 = 1_000 * minuto
        let tomas = [toma("pasada", ahora - 40 * minuto), toma("ahora", ahora - 5 * minuto), toma("luego", ahora + 60 * minuto)]
        XCTAssertEqual(Agenda.tomaEnCurso(tomas, hechas: [], ahora: ahora)?.id, "ahora")
        XCTAssertEqual(Agenda.proxima(tomas, hechas: ["ahora"], ahora: ahora)?.id, "luego")
        XCTAssertNil(Agenda.tomaEnCurso(tomas, hechas: ["ahora"], ahora: ahora))
        let rondas = [ronda("ronda_x", ahora - minuto)]
        XCTAssertEqual(Agenda.rondaAbierta(rondas, respondidas: [], ahora: ahora)?.id, "ronda_x")
        XCTAssertNil(Agenda.rondaAbierta(rondas, respondidas: ["ronda_x"], ahora: ahora))
    }

    func testPreguntasConDosBotonesYLasRespuestasDeLaApp() {
        func dosBotones(_ n: NodoPregunta) -> Bool {
            switch n {
            case .respuesta: return true
            case .mas(_, _, let a, let b): return dosBotones(a) && dosBotones(b)
            }
        }
        let p = PreguntaReloj.todas
        XCTAssertEqual(p.map(\.tipo), ["estado", "dolor", "plan"])
        XCTAssertEqual(p.map(\.uso), ["como_estas", "te_duele", "que_haras"])
        // Mismas claves que `pregunta_pantalla.dart`.
        XCTAssertEqual(p[0].a.claves + p[0].b.claves, ["bien", "regular", "mal"])
        XCTAssertEqual(p[1].a.claves + p[1].b.claves, ["nada", "poco", "mucho"])
        XCTAssertEqual(p[2].a.claves + p[2].b.claves, ["pasear", "descansar", "tele", "otra"])
        XCTAssertTrue(p.allSatisfy { dosBotones($0.a) && dosBotones($0.b) })
    }
}

// MARK: - Avisos y batería

final class AvisosRelojTests: XCTestCase {
    func testQuienAvisa() {
        let vence: Int64 = 10_000 * minuto
        let a = AvisoPendiente(motivo: .tomaSinConfirmar, sujeto: "t", vence: vence, escalon: 1)
        // Nacido en el reloj: al momento, salvo si ya está enviado.
        XCTAssertTrue(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: true, yaEnviado: false, ultimaSenalIphone: vence, ahora: vence))
        XCTAssertFalse(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: true, yaEnviado: true, ultimaSenalIphone: nil, ahora: vence))
        // iPhone vivo: espera 3 min.
        let vivo = vence - minuto
        XCTAssertFalse(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: false, ultimaSenalIphone: vivo, ahora: vence + 2 * minuto))
        XCTAssertTrue(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: false, ultimaSenalIphone: vivo, ahora: vence + 3 * minuto))
        XCTAssertFalse(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: true, ultimaSenalIphone: vivo, ahora: vence + 3 * minuto))
        // iPhone callado más de 10 min (o nunca visto): al vencer.
        XCTAssertTrue(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: false, ultimaSenalIphone: vence - 11 * minuto, ahora: vence))
        XCTAssertTrue(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: false, ultimaSenalIphone: nil, ahora: vence))
        // Fuera de la ventana de 30 min: nada.
        XCTAssertFalse(ReglasAviso.relojDebeAvisar(a, nacidoEnReloj: false, yaEnviado: false, ultimaSenalIphone: nil, ahora: vence + 31 * minuto))
        XCTAssertEqual(ReglasAviso.clave(a, miembroId: "f1"), "toma_sin_confirmar|t|1|f1")
    }

    func testDeducidos() {
        let t0: Int64 = 10_000 * minuto
        let r = ReglasAviso.deducidos(
            tomas: [toma("t", t0), toma("h", t0)], rondas: [ronda("ronda_x", t0), ronda("ronda_y", t0)],
            hechas: ["h"], respondidas: ["ronda_y"], ahora: t0 + 10 * minuto)
        XCTAssertEqual(r.map(\.motivo), [.tomaSinConfirmar, .tomaSinConfirmar, .rondaSinRespuesta])
        XCTAssertEqual(r.map(\.escalon), [1, 2, 0])
        XCTAssertTrue(ReglasAviso.deducidos(tomas: [toma("t", t0)], rondas: [], hechas: [], respondidas: [], ahora: t0 + 4 * minuto).isEmpty)
    }

    func testAlResponder() {
        XCTAssertEqual(ReglasAviso.alResponder(tipo: "estado", respuesta: "mal", ronda: "r", dolorAntes: 0, ahora: 5)?.motivo, .estadoMal)
        XCTAssertNil(ReglasAviso.alResponder(tipo: "estado", respuesta: "regular", ronda: "r", dolorAntes: 0, ahora: 5))
        XCTAssertEqual(ReglasAviso.alResponder(tipo: "dolor", respuesta: "poco", ronda: "r", dolorAntes: 0, ahora: 5)?.motivo, .dolorNuevo)
        XCTAssertNil(ReglasAviso.alResponder(tipo: "dolor", respuesta: "poco", ronda: "r", dolorAntes: 1, ahora: 5))
        XCTAssertNil(ReglasAviso.alResponder(tipo: "plan", respuesta: "pasear", ronda: "r", dolorAntes: 0, ahora: 5))
    }

    func testBateria() {
        var b = EstadoBateria()
        var n = 0
        let sujeto: () -> String = { n += 1; return "s\(n)" }
        XCTAssertEqual(b.evaluar(nivel: 50, cargando: false, nuevoSujeto: sujeto).mostrar, false)
        let d1 = b.evaluar(nivel: 29, cargando: false, nuevoSujeto: sujeto)
        XCTAssertTrue(d1.mostrar && d1.sonar && !d1.avisar)
        let d2 = b.evaluar(nivel: 20, cargando: false, nuevoSujeto: sujeto)
        XCTAssertTrue(d2.mostrar && !d2.sonar && !d2.avisar)
        let d3 = b.evaluar(nivel: 14, cargando: false, nuevoSujeto: sujeto)
        XCTAssertTrue(d3.avisar)
        XCTAssertEqual(b.sujetoAviso, "s1")
        XCTAssertFalse(b.evaluar(nivel: 10, cargando: false, nuevoSujeto: sujeto).avisar)
        // Al cargar se rearma.
        XCTAssertFalse(b.evaluar(nivel: 10, cargando: true, nuevoSujeto: sujeto).mostrar)
        XCTAssertEqual(b, EstadoBateria())
        XCTAssertTrue(b.evaluar(nivel: 10, cargando: false, nuevoSujeto: sujeto).avisar)
        XCTAssertEqual(b.sujetoAviso, "s2")
        // Sin dato: no cambia nada.
        let antes = b
        XCTAssertFalse(b.evaluar(nivel: nil, cargando: false, nuevoSujeto: sujeto).mostrar)
        XCTAssertEqual(b, antes)
    }
}

// MARK: - Estado del reloj

private let circulo = "circulo-prueba-reloj"

private func ev(
    _ tipo: TipoEvento, sujeto: String?, payload: String, t: Int64, ulid: String = "01JFZZZZZZZZZZZZZZZZZZZZZZ",
    dispositivo: String = "otro"
) -> Evento {
    Evento(ulid: ulid, circuloId: circulo, autor: "a", dispositivo: dispositivo, tipo: tipo.rawValue,
           sujeto: sujeto, ocurridoEn: t, registradoEn: t, payload: payload)
}

final class EstadoRelojTests: XCTestCase {
    let m = MaterializadorReloj(circuloId: circulo, dispositivoIphone: "iphone")

    func testFichasDeLosVectoresDeDart() throws {
        // Los sobres que cifra la app Flutter (vectores.json) se abren y se
        // aplican al estado.
        let v = try json("vectores")
        let llaves = try LlavesCirculo(claveHex: v.s("clave_circulo"), version: Int(v.e("version_clave")))
        var s = EstadoReloj()
        var escritos = [String]()
        for (i, x) in v["sobres"]!.lista.enumerated() {
            let sobre = SobreRecibido(
                posicion: Int64(i + 1), ulid: x.s("ulid"), remitente: x.s("remitente"),
                versionClave: Int(x.e("version_clave")),
                nonce: try XCTUnwrap(Data(base64Encoded: x.s("nonce"))),
                contenido: try XCTUnwrap(Data(base64Encoded: x.s("contenido"))))
            guard let e = Sobres.abrir(sobre, llaves: llaves) else { continue }
            let mm = MaterializadorReloj(circuloId: e.circuloId, dispositivoIphone: nil)
            escritos += mm.aplicar(e, a: &s).escribir.map(\.nombre)
        }
        XCTAssertNotNil(s.medicamentos["med-prueba-1"])
        XCTAssertEqual(s.versionesPauta.count, s.pautas.count)
        XCTAssertFalse(s.pautas.isEmpty)
        XCTAssertTrue(s.fotos.contains("foto-prueba-1"))
        XCTAssertTrue(escritos.contains("foto-foto-prueba-1"))
        XCTAssertFalse(s.hechas.isEmpty)
        XCTAssertFalse(s.respuestas.isEmpty)
        XCTAssertFalse(s.avisosEnviados.isEmpty)
        // Ida y vuelta por JSON.
        let otra = try JSONDecoder().decode(EstadoReloj.self, from: JSONEncoder().encode(s))
        XCTAssertEqual(otra, s)
    }

    func testGanaLaFichaMasNuevaYOtroCirculoNoEntra() {
        var s = EstadoReloj()
        func miembro(_ nombre: String, orden: String, t: Int64, ulid: String) -> Evento {
            ev(.fichaModificada, sujeto: "f1", payload:
                #"{"tipo":"miembro","fila":{"id":"f1","circulo_id":"\#(circulo)","nombre":"\#(nombre)","orden_escalado":\#(orden),"baja_en":null}}"#,
               t: t, ulid: ulid)
        }
        m.aplicar(miembro("B", orden: "2", t: 20, ulid: "01B"), a: &s)
        m.aplicar(miembro("A", orden: "1", t: 10, ulid: "01A"), a: &s)
        XCTAssertEqual(s.miembros["f1"]?.valor.nombre, "B")
        XCTAssertEqual(s.familiares, [FamiliarAviso(id: "f1", orden: 2)])
        let fuera = Evento(ulid: "01C", circuloId: "otro", autor: "a", dispositivo: "d", tipo: "toma_confirmada",
                           sujeto: "t", ocurridoEn: 1, registradoEn: 1, payload: "{}")
        m.aplicar(fuera, a: &s)
        XCTAssertTrue(s.hechas.isEmpty)
    }

    func testVocesFrasesYConsentimiento() {
        var s = EstadoReloj()
        m.aplicar(ev(.fichaCreada, sujeto: "f1", payload:
            #"{"tipo":"miembro","fila":{"id":"f1","circulo_id":"\#(circulo)","nombre":"A","orden_escalado":null,"baja_en":null}}"#, t: 1), a: &s)
        m.aplicar(ev(.fichaCreada, sujeto: "v1", payload:
            #"{"tipo":"voz","fila":{"id":"v1","miembro_id":"f1","tipo":"grabada","creada_en":1,"retirada_en":null}}"#, t: 2), a: &s)
        let c = m.aplicar(ev(.fichaCreada, sujeto: "fr1", payload:
            #"{"tipo":"frase","fila":{"id":"fr1","voz_id":"v1","texto":"x","uso":"como_estas","aprobada":true,"creada_en":3},"audio":"AAEC","audio_ext":"m4a"}"#, t: 3), a: &s)
        XCTAssertEqual(c.escribir.map(\.nombre), ["frase-fr1-3.m4a"])
        XCTAssertEqual(s.frase(uso: "como_estas")?.id, "fr1")
        XCTAssertNil(s.frase(uso: "toma"))
        // Retirar la voz borra el audio y la frase deja de sonar.
        let r = m.aplicar(ev(.fichaModificada, sujeto: "v1", payload:
            #"{"tipo":"voz","fila":{"id":"v1","miembro_id":"f1","tipo":"grabada","creada_en":1,"retirada_en":9}}"#, t: 9, ulid: "01Z"), a: &s)
        XCTAssertEqual(r.borrar, ["frase-fr1-3.m4a"])
        XCTAssertNil(s.frase(uso: "como_estas"))

        XCTAssertFalse(s.ubicacionVigente)
        m.aplicar(ev(.fichaCreada, sujeto: "c1", payload:
            #"{"tipo":"consentimiento","fila":{"id":"c1","circulo_id":"\#(circulo)","sobre":"ubicacion","otorgado_en":5,"revoca_a":null}}"#, t: 5), a: &s)
        XCTAssertTrue(s.ubicacionVigente)
        m.aplicar(ev(.fichaCreada, sujeto: "c2", payload:
            #"{"tipo":"consentimiento","fila":{"id":"c2","circulo_id":"\#(circulo)","sobre":"ubicacion","otorgado_en":6,"revoca_a":"c1"}}"#, t: 6), a: &s)
        XCTAssertFalse(s.ubicacionVigente)
    }

    func testSenalesDelIphoneYAvisosYDolor() {
        var s = EstadoReloj()
        m.aplicar(ev(.alarmaProgramada, sujeto: "t", payload: "{}", t: 77, dispositivo: "iphone"), a: &s)
        XCTAssertEqual(s.ultimaSenalIphone, 77)
        m.aplicar(ev(.avisoEnviado, sujeto: "t", payload:
            #"{"tipo":"toma_sin_confirmar","miembroId":"f1","canal":"ntfy","resultado":"enviado","escalon":1}"#, t: 80), a: &s)
        m.aplicar(ev(.avisoEnviado, sujeto: "t", payload:
            #"{"tipo":"toma_sin_confirmar","miembroId":"f2","canal":"ntfy","resultado":"fallido","escalon":1}"#, t: 80), a: &s)
        XCTAssertEqual(Set(s.avisosEnviados.keys), ["toma_sin_confirmar|t|1|f1"])
        let ahora: Int64 = 1_797_667_200_000 // 19/12/2026 9:00 en Madrid
        m.aplicar(ev(.preguntaRespondida, sujeto: "ronda_20261219_0900", payload:
            #"{"ronda":"ronda_20261219_0900","tipo":"dolor","respuesta":"poco","tiempo_ms":1,"origen":"movil","pregunta_id":null}"#,
            t: ahora), a: &s)
        XCTAssertEqual(s.dolorAntes(zona: "Europe/Madrid", ahora: ahora + minuto), 1)
        XCTAssertEqual(s.dolorAntes(zona: "Europe/Madrid", ahora: ahora + 24 * 60 * minuto), 0)
        XCTAssertEqual(s.rondasRespondidas, ["ronda_20261219_0900"])
        _ = s.podar(ahora: ahora + 4 * 24 * 60 * minuto)
        XCTAssertTrue(s.respuestas.isEmpty)
    }

    func testEmparejamientoYEventosDelReloj() throws {
        let clave = String(repeating: "ab", count: 32)
        let d = [
            "f": "1", "clave": clave, "versionClave": "1", "circuloId": "c", "personaId": "p",
            "url": "https://ejemplo.supabase.co", "claveAnon": "anon", "dispositivo": "iphone", "zona": "Europe/Madrid",
        ]
        let datos = try XCTUnwrap(DatosEmparejamiento(diccionario: d))
        XCTAssertEqual(datos.dispositivoIphone, "iphone")
        var mala = d
        mala["url"] = "http://x"
        XCTAssertNil(DatosEmparejamiento(diccionario: mala))
        mala = d
        mala["clave"] = "corta"
        XCTAssertNil(DatosEmparejamiento(diccionario: mala))

        var f = FabricaEventos(circuloId: "c", personaId: "p", dispositivo: "reloj")
        let t = f.tomaConfirmada("pauta-a_20261219_0900", ahora: 1000)
        XCTAssertEqual(t.payload, #"{"origen":"reloj"}"#)
        XCTAssertEqual(t.autor, "p")
        let a = f.avisoEnviado(AvisoPendiente(motivo: .bateriaBaja, sujeto: "s", vence: 1), miembroId: "f1",
                               resultado: .enviado, ahora: 1000)
        XCTAssertEqual(a.payload, #"{"tipo":"bateria_baja","miembroId":"f1","canal":"ntfy","resultado":"enviado"}"#)
        XCTAssertGreaterThan(a.ulid, t.ulid)
        XCTAssertTrue(GeneradorUlid.esValido(f.ulid(ahora: 1000)))
    }
}
