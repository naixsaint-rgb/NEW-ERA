import Foundation

/// Una fila de `eventos` tal cual viaja dentro de un sobre (ver
/// `app/lib/core/sync/evento_en_sobre.dart` y la tabla `Eventos` de
/// `app/lib/core/db/tablas.dart`).
///
/// `payload` es TEXTO: el JSON del payload ya codificado (en la base de la
/// app es una columna de texto). Para leerlo, `payloadJSON`.
public struct Evento: Sendable, Equatable, Codable {
    public let ulid: String
    public let circuloId: String
    public let autor: String
    public let dispositivo: String
    public let tipo: String
    public let sujeto: String?
    /// ms UTC.
    public let ocurridoEn: Int64
    /// ms UTC.
    public let registradoEn: Int64
    public let payload: String
    public let corrigeA: String?

    public init(
        ulid: String,
        circuloId: String,
        autor: String,
        dispositivo: String,
        tipo: String,
        sujeto: String? = nil,
        ocurridoEn: Int64,
        registradoEn: Int64,
        payload: String = "{}",
        corrigeA: String? = nil
    ) {
        self.ulid = ulid
        self.circuloId = circuloId
        self.autor = autor
        self.dispositivo = dispositivo
        self.tipo = tipo
        self.sujeto = sujeto
        self.ocurridoEn = ocurridoEn
        self.registradoEn = registradoEn
        self.payload = payload
        self.corrigeA = corrigeA
    }

    /// Evento nuevo con el payload ya ordenado como lo escribe Dart.
    public init(
        ulid: String,
        circuloId: String,
        autor: String,
        dispositivo: String,
        tipo: TipoEvento,
        sujeto: String? = nil,
        ocurridoEn: Int64,
        registradoEn: Int64,
        payload: ValorJSON,
        corrigeA: String? = nil
    ) {
        self.init(
            ulid: ulid,
            circuloId: circuloId,
            autor: autor,
            dispositivo: dispositivo,
            tipo: tipo.rawValue,
            sujeto: sujeto,
            ocurridoEn: ocurridoEn,
            registradoEn: registradoEn,
            payload: payload.escribir(),
            corrigeA: corrigeA
        )
    }

    /// El tipo conocido, o nulo si es uno que este reloj no conoce.
    public var tipoConocido: TipoEvento? { TipoEvento(rawValue: tipo) }

    /// El payload analizado; nulo si no es JSON.
    public var payloadJSON: ValorJSON? { try? ValorJSON.analizar(payload) }
}

/// Lo que va dentro de un sobre, igual que `EventoEnSobre` en Dart: el evento
/// en JSON con las claves en este orden (`f`, `ulid`, `circuloId`, `autor`,
/// `dispositivo`, `tipo`, `sujeto`, `ocurridoEn`, `registradoEn`, `payload`,
/// `corrigeA`), relleno con espacios (0x20) hasta un múltiplo de 256 bytes
/// (siempre al menos un espacio: 256 bytes justos pasan a 512).
public enum EventoEnSobre {
    public static let formato: Int64 = 1
    public static let bloque = 256

    public static func codificar(_ e: Evento) -> Data {
        let json = ValorJSON.objeto([
            ParJSON("f", .entero(formato)),
            ParJSON("ulid", .texto(e.ulid)),
            ParJSON("circuloId", .texto(e.circuloId)),
            ParJSON("autor", .texto(e.autor)),
            ParJSON("dispositivo", .texto(e.dispositivo)),
            ParJSON("tipo", .texto(e.tipo)),
            ParJSON("sujeto", e.sujeto.map(ValorJSON.texto) ?? .nulo),
            ParJSON("ocurridoEn", .entero(e.ocurridoEn)),
            ParJSON("registradoEn", .entero(e.registradoEn)),
            ParJSON("payload", .texto(e.payload)),
            ParJSON("corrigeA", e.corrigeA.map(ValorJSON.texto) ?? .nulo),
        ])
        var bytes = Data(json.escribir().utf8)
        let total = (bytes.count / bloque + 1) * bloque
        bytes.append(Data(repeating: 0x20, count: total - bytes.count))
        return bytes
    }

    /// El evento, o nulo si no es un evento de un formato conocido. Tolera
    /// campos desconocidos.
    public static func decodificar(_ bytes: Data) -> Evento? {
        guard let d = try? ValorJSON.analizar(bytes) else { return nil }
        // En Dart `d['f'] != formato` compara números: 1 y 1.0 valen.
        guard d["f"]?.comoNumero == Double(formato) else { return nil }
        guard
            let ulid = d["ulid"]?.comoTexto,
            let circuloId = d["circuloId"]?.comoTexto,
            let autor = d["autor"]?.comoTexto,
            let dispositivo = d["dispositivo"]?.comoTexto,
            let tipo = d["tipo"]?.comoTexto,
            let ocurridoEn = d["ocurridoEn"]?.comoEntero,
            let registradoEn = d["registradoEn"]?.comoEntero,
            let payload = d["payload"]?.comoTexto
        else { return nil }
        let sujeto = ValorJSON.textoONulo(d["sujeto"])
        let corrigeA = ValorJSON.textoONulo(d["corrigeA"])
        guard sujeto.ok, corrigeA.ok else { return nil }
        return Evento(
            ulid: ulid,
            circuloId: circuloId,
            autor: autor,
            dispositivo: dispositivo,
            tipo: tipo,
            sujeto: sujeto.valor,
            ocurridoEn: ocurridoEn,
            registradoEn: registradoEn,
            payload: payload,
            corrigeA: corrigeA.valor
        )
    }
}

/// Cerrar y abrir sobres con eventos, como `ServicioSync` en Dart.
public enum Sobres {
    /// Cifra `evento` para dejarlo en el cartero. `nonceFijo` SOLO para
    /// pruebas.
    public static func sellar(
        _ evento: Evento,
        llaves: LlavesCirculo,
        remitente: String,
        nonceFijo: Data? = nil
    ) throws -> SobreParaDejar {
        let s = try CifradoSobres.cifrar(
            EventoEnSobre.codificar(evento),
            llaves: llaves,
            ulid: evento.ulid,
            nonceFijo: nonceFijo
        )
        return SobreParaDejar(
            ulid: evento.ulid,
            remitente: remitente,
            versionClave: llaves.version,
            nonce: s.nonce,
            contenido: s.contenido
        )
    }

    /// El evento de un sobre recibido, o nulo si no es de esta clave o de
    /// esta versión, está alterado, el ulid de dentro no es el de fuera o
    /// (si se da `circuloId`) es de otro círculo. Igual que `_abrir` en Dart.
    public static func abrir(
        _ sobre: SobreRecibido,
        llaves: LlavesCirculo,
        circuloId: String? = nil
    ) -> Evento? {
        guard sobre.versionClave == llaves.version else { return nil }
        guard
            let claro = CifradoSobres.descifrar(
                nonce: sobre.nonce,
                contenido: sobre.contenido,
                llaves: llaves,
                ulid: sobre.ulid
            ),
            let e = EventoEnSobre.decodificar(claro),
            e.ulid == sobre.ulid
        else { return nil }
        if let c = circuloId, e.circuloId != c { return nil }
        return e
    }
}
