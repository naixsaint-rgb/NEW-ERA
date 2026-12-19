import Foundation

/// Tipos de evento, con los mismos nombres que `TipoEvento` en
/// `app/packages/safety_core/lib/src/tipos.dart`.
public enum TipoEvento: String, Sendable, CaseIterable {
    case tomaConfirmada = "toma_confirmada"
    case clipGrabado = "clip_grabado"
    case clipFallido = "clip_fallido"
    case tomaCerradaPorFamiliar = "toma_cerrada_por_familiar"
    case alarmaProgramada = "alarma_programada"
    case alarmaNoProgramada = "alarma_no_programada"
    case ayudaPedida = "ayuda_pedida"
    case llamadaIniciada = "llamada_iniciada"
    case mensajeFamilia = "mensaje_familia"
    case perfilElegido = "perfil_elegido"
    case medicamentoCreado = "medicamento_creado"
    case fichaModificada = "ficha_modificada"
    case fichaCreada = "ficha_creada"
    case preguntaRespondida = "pregunta_respondida"
    case avisoEnviado = "aviso_enviado"
    case ubicacionRegistrada = "ubicacion_registrada"
    case busquedaPedida = "busqueda_pedida"
    case anulacion = "anulacion"
}

/// Tipos de ficha que el reloj lee (`TipoFicha` en
/// `app/lib/core/sync/fichas.dart`; hay más, que se ignoran).
public enum TipoFicha: String, Sendable {
    case medicamento
    case pauta
    case foto
}

/// Ficha que viaja en `ficha_creada` o `ficha_modificada`:
/// `{tipo, fila: {columnas…}, omitidas?: […]}` (más campos que se ignoran).
public struct Ficha: Sendable, Equatable {
    public let tipo: String
    public let fila: ValorJSON
    public let omitidas: [String]

    public init?(evento: Evento) {
        guard
            evento.tipo == TipoEvento.fichaCreada.rawValue
                || evento.tipo == TipoEvento.fichaModificada.rawValue,
            let p = evento.payloadJSON
        else { return nil }
        self.init(payload: p)
    }

    public init?(payload p: ValorJSON) {
        guard let tipo = p["tipo"]?.comoTexto, let fila = p["fila"], case .objeto = fila else {
            return nil
        }
        self.tipo = tipo
        self.fila = fila
        self.omitidas = (p["omitidas"]?.comoLista ?? []).compactMap { $0.comoTexto }
    }

    public var tipoConocido: TipoFicha? { TipoFicha(rawValue: tipo) }
}

/// Fila `medicamento` (`FilasFicha.medicamento`).
public struct FichaMedicamento: Sendable, Equatable, Codable {
    public let id: String
    public let personaId: String
    public let nombre: String
    /// El nombre que ve la persona.
    public let nombreParaPersona: String
    public let forma: String
    public let color: String?
    public let fotoCajaId: String?
    public let fotoPastillaId: String?
    public let registroCima: String?
    public let creadoEn: Int64
    public let retiradoEn: Int64?

    public init?(fila f: ValorJSON) {
        guard
            let id = f["id"]?.comoTexto,
            let personaId = f["persona_id"]?.comoTexto,
            let nombre = f["nombre"]?.comoTexto,
            let nombreParaPersona = f["nombre_para_persona"]?.comoTexto,
            let forma = f["forma"]?.comoTexto,
            let creadoEn = f["creado_en"]?.comoEntero
        else { return nil }
        self.id = id
        self.personaId = personaId
        self.nombre = nombre
        self.nombreParaPersona = nombreParaPersona
        self.forma = forma
        self.color = f["color"]?.comoTexto
        self.fotoCajaId = f["foto_caja_id"]?.comoTexto
        self.fotoPastillaId = f["foto_pastilla_id"]?.comoTexto
        self.registroCima = f["registro_cima"]?.comoTexto
        self.creadoEn = creadoEn
        self.retiradoEn = f["retirado_en"]?.comoEntero
    }
}

/// Fila `pauta` (una versión de pauta, `FilasFicha.pauta`). Las pautas no se
/// editan: cada cambio es una versión nueva con el mismo `pautaId`.
public struct FichaPauta: Sendable, Equatable, Codable {
    public let id: String
    public let pautaId: String
    public let version: Int64
    public let medicamentoId: String
    public let personaId: String
    public let dosis: String
    /// Horas locales "HH:mm". En la fila viajan como texto JSON
    /// (`["09:00","21:00"]`), igual que en la base de la app.
    public let horas: [String]
    /// Bit 0 lunes … bit 6 domingo; 127, todos.
    public let diasSemana: Int64
    public let compartimento: String?
    public let vozId: String?
    /// `video`, `foto` o `ninguna`.
    public let comprobacion: String
    public let segundosVideo: Int64
    /// Zona IANA, por ejemplo `Europe/Madrid`.
    public let zonaHoraria: String
    /// ms UTC.
    public let vigenteDesde: Int64
    public let activa: Bool
    public let motivo: String?
    public let creadaPor: String
    public let creadaEn: Int64

    public init?(fila f: ValorJSON) {
        guard
            let id = f["id"]?.comoTexto,
            let pautaId = f["pauta_id"]?.comoTexto,
            let version = f["version"]?.comoEntero,
            let medicamentoId = f["medicamento_id"]?.comoTexto,
            let personaId = f["persona_id"]?.comoTexto,
            let dosis = f["dosis"]?.comoTexto,
            let horasTexto = f["horas"]?.comoTexto,
            let horasJSON = try? ValorJSON.analizar(horasTexto),
            let horasLista = horasJSON.comoLista,
            let zonaHoraria = f["zona_horaria"]?.comoTexto,
            let vigenteDesde = f["vigente_desde"]?.comoEntero,
            let activa = f["activa"]?.comoBooleano,
            let creadaPor = f["creada_por"]?.comoTexto,
            let creadaEn = f["creada_en"]?.comoEntero
        else { return nil }
        self.id = id
        self.pautaId = pautaId
        self.version = version
        self.medicamentoId = medicamentoId
        self.personaId = personaId
        self.dosis = dosis
        self.horas = horasLista.compactMap { $0.comoTexto }
        self.diasSemana = f["dias_semana"]?.comoEntero ?? 127
        self.compartimento = f["compartimento"]?.comoTexto
        self.vozId = f["voz_id"]?.comoTexto
        self.comprobacion = f["comprobacion"]?.comoTexto ?? "video"
        self.segundosVideo = f["segundos_video"]?.comoEntero ?? 10
        self.zonaHoraria = zonaHoraria
        self.vigenteDesde = vigenteDesde
        self.activa = activa
        self.motivo = f["motivo"]?.comoTexto
        self.creadaPor = creadaPor
        self.creadaEn = creadaEn
    }

    /// `true` si la máscara incluye `diaSemana` (1 lunes … 7 domingo, como
    /// `DiasSemana.incluye` en Dart).
    public func incluye(diaSemana: Int) -> Bool {
        guard (1...7).contains(diaSemana) else { return false }
        return (diasSemana >> Int64(diaSemana - 1)) & 1 == 1
    }

    /// Id de la toma de esta pauta en la fecha local `anio`-`mes`-`dia` a la
    /// hora `hora` ("HH:mm"): `<pautaId>_<yyyyMMdd>_<HHmm>`, como
    /// `proximas_tomas.dart`. Es el `sujeto` de `toma_confirmada`.
    public func idToma(anio: Int, mes: Int, dia: Int, hora: String) -> String {
        let hhmm = hora.replacingOccurrences(of: ":", with: "")
        return pautaId + "_" + dos(anio, 4) + dos(mes, 2) + dos(dia, 2) + "_" + hhmm
    }

    private func dos(_ n: Int, _ ancho: Int) -> String {
        let s = String(n)
        return String(repeating: "0", count: max(0, ancho - s.count)) + s
    }
}

/// Fila `foto` (`FilasFicha.foto`): bytes en base64.
public struct FichaFoto: Sendable, Equatable {
    public let id: String
    public let mime: String
    public let creadaEn: Int64
    public let bytes: Data

    public init?(fila f: ValorJSON) {
        guard
            let id = f["id"]?.comoTexto,
            let mime = f["mime"]?.comoTexto,
            let creadaEn = f["creada_en"]?.comoEntero,
            let b64 = f["bytes"]?.comoTexto,
            let bytes = Data(base64Encoded: b64)
        else { return nil }
        self.id = id
        self.mime = mime
        self.creadaEn = creadaEn
        self.bytes = bytes
    }
}

// MARK: - Payloads de los eventos que escribe el reloj

/// `toma_confirmada`, con la toma como sujeto: `{origen}` (`reloj`, `movil`
/// o `familiar`; ver `toma_pantalla.dart` y `piezas_hoy.dart`).
public struct TomaConfirmada: Sendable, Equatable {
    public let origen: String

    public init(origen: String = "reloj") {
        self.origen = origen
    }

    public init?(payload p: ValorJSON) {
        guard case .objeto = p else { return nil }
        origen = p["origen"]?.comoTexto ?? "movil"
    }

    public var payload: ValorJSON { .objeto([ParJSON("origen", .texto(origen))]) }
}

/// `pregunta_respondida`, con la ronda como sujeto (ver
/// `control_horas_repositorio.dart`): `{ronda, tipo: estado|dolor|plan,
/// respuesta, tiempo_ms, origen, pregunta_id}`.
public struct PreguntaRespondida: Sendable, Equatable {
    public let ronda: String
    public let tipo: String
    public let respuesta: String
    public let tiempoMs: Int64?
    public let origen: String
    public let preguntaId: String?

    public init(
        ronda: String,
        tipo: String,
        respuesta: String,
        tiempoMs: Int64,
        origen: String = "reloj",
        preguntaId: String?
    ) {
        self.ronda = ronda
        self.tipo = tipo
        self.respuesta = respuesta
        self.tiempoMs = max(0, tiempoMs)
        self.origen = origen
        self.preguntaId = preguntaId
    }

    public init?(payload p: ValorJSON) {
        guard
            let ronda = p["ronda"]?.comoTexto,
            let tipo = p["tipo"]?.comoTexto,
            let respuesta = p["respuesta"]?.comoTexto,
            !respuesta.isEmpty
        else { return nil }
        self.ronda = ronda
        self.tipo = tipo
        self.respuesta = respuesta
        self.tiempoMs = p["tiempo_ms"]?.comoEntero
        self.origen = p["origen"]?.comoTexto ?? "movil"
        self.preguntaId = p["pregunta_id"]?.comoTexto
    }

    /// En el orden de Dart. `pregunta_id` va siempre (nulo si no hay), como
    /// en `control_horas_repositorio.dart`.
    public var payload: ValorJSON {
        .objeto([
            ParJSON("ronda", .texto(ronda)),
            ParJSON("tipo", .texto(tipo)),
            ParJSON("respuesta", .texto(respuesta)),
            ParJSON("tiempo_ms", .entero(tiempoMs ?? 0)),
            ParJSON("origen", .texto(origen)),
            ParJSON("pregunta_id", preguntaId.map(ValorJSON.texto) ?? .nulo),
        ])
    }
}

/// `ayuda_pedida`: sin sujeto y con payload vacío (`llamadas.dart`).
public struct AyudaPedida: Sendable, Equatable {
    public init() {}

    public init?(payload p: ValorJSON) {
        guard case .objeto = p else { return nil }
    }

    public var payload: ValorJSON { .objeto([]) }
}

/// `ubicacion_registrada`, con la persona como sujeto
/// (`LecturaUbicacion.payload`): `{lat, lon, precision, bateria?, origen}`.
/// La batería (0 a 100) solo va si se pudo leer.
public struct UbicacionRegistrada: Sendable, Equatable {
    public let lat: Double
    public let lon: Double
    /// Radio de error en metros.
    public let precision: Double
    public let bateria: Int?
    /// `app_abierta`, `segundo_plano`, `alarma`, `ayuda` o `busqueda`.
    public let origen: String?

    public init(lat: Double, lon: Double, precision: Double, bateria: Int?, origen: String) {
        self.lat = lat
        self.lon = lon
        self.precision = precision
        self.bateria = bateria
        self.origen = origen
    }

    /// Nula si falta algo o está fuera de rango, como `desdePayload` en Dart.
    public init?(payload p: ValorJSON) {
        guard
            let lat = p["lat"]?.comoNumero,
            let lon = p["lon"]?.comoNumero,
            let prec = p["precision"]?.comoNumero,
            abs(lat) <= 90, abs(lon) <= 180, prec >= 0, !prec.isNaN
        else { return nil }
        self.lat = lat
        self.lon = lon
        self.precision = prec
        if let b = p["bateria"]?.comoEntero, (0...100).contains(b) {
            self.bateria = Int(b)
        } else {
            self.bateria = nil
        }
        self.origen = p["origen"]?.comoTexto
    }

    /// `lat`, `lon` y `precision` son `double` en Dart: se escriben como
    /// decimales (40 → `40.0`).
    public var payload: ValorJSON {
        var pares = [
            ParJSON("lat", .decimal(lat)),
            ParJSON("lon", .decimal(lon)),
            ParJSON("precision", .decimal(precision)),
        ]
        if let b = bateria { pares.append(ParJSON("bateria", .entero(Int64(b)))) }
        pares.append(ParJSON("origen", origen.map(ValorJSON.texto) ?? .nulo))
        return .objeto(pares)
    }
}

/// `aviso_enviado`, con el origen como sujeto (toma, ronda o ulid):
/// `{tipo, miembroId, canal: ntfy, resultado: enviado|fallido, escalon?}`
/// (`envio_avisos.dart`). `escalon` solo va si es mayor que 0.
public struct AvisoEnviado: Sendable, Equatable {
    /// `MotivoAviso`: `toma_sin_confirmar`, `ayuda_pedida`, `estado_mal`,
    /// `dolor_nuevo`, `ronda_sin_respuesta`, `fuera_de_zona`.
    public let tipo: String
    public let miembroId: String
    public let canal: String
    public let resultado: ResultadoAviso
    public let escalon: Int

    public init(
        tipo: String,
        miembroId: String,
        canal: String = "ntfy",
        resultado: ResultadoAviso,
        escalon: Int = 0
    ) {
        self.tipo = tipo
        self.miembroId = miembroId
        self.canal = canal
        self.resultado = resultado
        self.escalon = escalon
    }

    public init?(payload p: ValorJSON) {
        guard
            let tipo = p["tipo"]?.comoTexto,
            let miembroId = p["miembroId"]?.comoTexto,
            let r = p["resultado"]?.comoTexto,
            let resultado = ResultadoAviso(rawValue: r)
        else { return nil }
        self.tipo = tipo
        self.miembroId = miembroId
        self.canal = p["canal"]?.comoTexto ?? "ntfy"
        self.resultado = resultado
        self.escalon = Int(p["escalon"]?.comoEntero ?? 0)
    }

    public var payload: ValorJSON {
        var pares = [
            ParJSON("tipo", .texto(tipo)),
            ParJSON("miembroId", .texto(miembroId)),
            ParJSON("canal", .texto(canal)),
            ParJSON("resultado", .texto(resultado.rawValue)),
        ]
        if escalon > 0 { pares.append(ParJSON("escalon", .entero(Int64(escalon)))) }
        return .objeto(pares)
    }
}
