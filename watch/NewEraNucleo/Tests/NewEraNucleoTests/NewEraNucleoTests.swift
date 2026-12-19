// Pruebas del núcleo del reloj contra los vectores que genera el código Dart
// real (`app/test/vectores_reloj_test.dart`, `vectores.json`). Todo lo de
// los vectores es inventado y SOLO PARA PRUEBAS.

import Foundation

#if canImport(FoundationNetworking)
    import FoundationNetworking // Linux; en Apple no hace falta.
#endif
import XCTest

@testable import NewEraNucleo

// MARK: - Ayudas

private func cargarVectores() throws -> ValorJSON {
    let url = try XCTUnwrap(Bundle.module.url(forResource: "vectores", withExtension: "json"))
    return try ValorJSON.analizar(Data(contentsOf: url))
}

extension ValorJSON {
    fileprivate func t(_ clave: String) -> String { self[clave]?.comoTexto ?? "" }
    fileprivate func n(_ clave: String) -> Int64 { self[clave]?.comoEntero ?? -1 }
    fileprivate func l(_ clave: String) -> [ValorJSON] { self[clave]?.comoLista ?? [] }
}

private func llavesDe(_ v: ValorJSON) throws -> LlavesCirculo {
    try LlavesCirculo(claveHex: v.t("clave_circulo"), version: Int(v.n("version_clave")))
}

private func eventoDe(_ s: ValorJSON) throws -> Evento {
    let e = try XCTUnwrap(s["evento"])
    return Evento(
        ulid: e.t("ulid"),
        circuloId: e.t("circuloId"),
        autor: e.t("autor"),
        dispositivo: e.t("dispositivo"),
        tipo: e.t("tipo"),
        sujeto: e["sujeto"]?.comoTexto,
        ocurridoEn: e.n("ocurridoEn"),
        registradoEn: e.n("registradoEn"),
        payload: e.t("payload"),
        corrigeA: e["corrigeA"]?.comoTexto
    )
}

private func recibidoDe(_ s: ValorJSON, posicion: Int64) throws -> SobreRecibido {
    SobreRecibido(
        posicion: posicion,
        ulid: s.t("ulid"),
        remitente: s.t("remitente"),
        versionClave: Int(s.n("version_clave")),
        nonce: try XCTUnwrap(Data(base64Encoded: s.t("nonce"))),
        contenido: try XCTUnwrap(Data(base64Encoded: s.t("contenido")))
    )
}

private func sobre(_ v: ValorJSON, tipo: String) throws -> ValorJSON {
    try XCTUnwrap(v.l("sobres").first { $0["evento"]?.t("tipo") == tipo })
}

private func sobre(_ v: ValorJSON, sujeto: String) throws -> ValorJSON {
    try XCTUnwrap(v.l("sobres").first { $0["evento"]?["sujeto"]?.comoTexto == sujeto })
}

// MARK: - URLProtocol simulado

struct RespuestaSimulada: Sendable {
    var codigo = 200
    var cabeceras: [String: String] = ["Content-Type": "application/json"]
    var datos = Data()
}

struct PeticionVista: @unchecked Sendable {
    let peticion: URLRequest
    let cuerpo: Data

    var consulta: [String: String] {
        let c = URLComponents(url: peticion.url!, resolvingAgainstBaseURL: false)
        var r = [String: String]()
        for q in c?.queryItems ?? [] { r[q.name] = q.value ?? "" }
        return r
    }
}

/// Responde con lo que diga la prueba; nulo = sin red.
typealias Respondedor = @Sendable (URLRequest, Data, Int) -> RespuestaSimulada?

final class Registro: @unchecked Sendable {
    static let compartido = Registro()
    private let cerrojo = NSLock()
    private var vistas = [PeticionVista]()
    private var respondedor: Respondedor = { _, _, _ in nil }

    func reiniciar(_ r: @escaping Respondedor) {
        cerrojo.lock()
        defer { cerrojo.unlock() }
        vistas = []
        respondedor = r
    }

    func responder(_ p: URLRequest, _ cuerpo: Data) -> RespuestaSimulada? {
        cerrojo.lock()
        let n = vistas.count
        vistas.append(PeticionVista(peticion: p, cuerpo: cuerpo))
        let r = respondedor
        cerrojo.unlock()
        return r(p, cuerpo, n)
    }

    var peticiones: [PeticionVista] {
        cerrojo.lock()
        defer { cerrojo.unlock() }
        return vistas
    }
}

final class ProtocoloSimulado: URLProtocol {
    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        let r = Registro.compartido.responder(request, Self.cuerpo(de: request))
        guard let r, let url = request.url,
              let http = HTTPURLResponse(url: url, statusCode: r.codigo, httpVersion: "HTTP/1.1", headerFields: r.cabeceras)
        else {
            client?.urlProtocol(self, didFailWithError: URLError(.notConnectedToInternet))
            return
        }
        client?.urlProtocol(self, didReceive: http, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: r.datos)
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}

    /// URLSession pasa el cuerpo como `httpBodyStream` al protocolo.
    static func cuerpo(de r: URLRequest) -> Data {
        if let b = r.httpBody { return b }
        guard let s = r.httpBodyStream else { return Data() }
        s.open()
        defer { s.close() }
        var d = Data()
        var buf = [UInt8](repeating: 0, count: 4096)
        while s.hasBytesAvailable {
            let n = s.read(&buf, maxLength: buf.count)
            if n <= 0 { break }
            d.append(buf, count: n)
        }
        return d
    }
}

private func sesionSimulada() -> URLSession {
    let c = URLSessionConfiguration.ephemeral
    c.protocolClasses = [ProtocoloSimulado.self]
    return URLSession(configuration: c)
}

private func json(_ texto: String) -> Data { Data(texto.utf8) }

final class Esperas: @unchecked Sendable {
    private let cerrojo = NSLock()
    private var lista = [Duration]()
    func apuntar(_ d: Duration) {
        cerrojo.lock()
        lista.append(d)
        cerrojo.unlock()
    }
    var todas: [Duration] {
        cerrojo.lock()
        defer { cerrojo.unlock() }
        return lista
    }
}

// MARK: - Claves

final class ClavesTests: XCTestCase {
    func testDerivaLasMismasClavesQueDart() throws {
        let v = try cargarVectores()
        let llaves = try llavesDe(v)
        XCTAssertEqual(llaves.token, v.t("token"))
        XCTAssertEqual(Hex.texto(llaves.bytesSobres), v.t("clave_sobres"))
        XCTAssertEqual(Hex.texto(llaves.bytesClips), v.t("clave_clips"))
        XCTAssertEqual(canalRealtime(token: llaves.token), v.t("canal_realtime"))
        let temas = v.l("temas_aviso")
        XCTAssertFalse(temas.isEmpty)
        for t in temas {
            XCTAssertEqual(
                try TemaAviso.derivar(claveHex: v.t("clave_circulo"), miembroId: t.t("miembro_id")),
                t.t("tema")
            )
        }
        // Dart acepta la clave en mayúsculas.
        XCTAssertEqual(try LlavesCirculo(claveHex: v.t("clave_circulo").uppercased()).token, v.t("token"))
    }

    func testRechazaClavesMalFormadas() {
        XCTAssertThrowsError(try LlavesCirculo(claveHex: "abc"))
        XCTAssertThrowsError(try LlavesCirculo(claveHex: String(repeating: "z", count: 64)))
        XCTAssertThrowsError(try LlavesCirculo(claveHex: String(repeating: "a", count: 62)))
    }

    func testHex() {
        XCTAssertEqual(Hex.bytes("0aFF"), Data([0x0A, 0xFF]))
        XCTAssertEqual(Hex.texto(Data([0x0A, 0xFF])), "0aff")
        XCTAssertNil(Hex.bytes("0"))
    }
}

// MARK: - Ulid

final class UlidTests: XCTestCase {
    func testMismosUlidQueDart() throws {
        let v = try cargarVectores()
        var g = GeneradorUlid()
        let casos = v.l("ulids")
        XCTAssertEqual(casos.count, 3)
        for c in casos {
            let azar = (c["aleatorios"]?.comoLista ?? []).compactMap { $0.comoEntero }.map { Int($0) }
            let u = g.generar(ahoraMs: c.n("tiempo_ms"), aleatorios: azar)
            XCTAssertEqual(u, c.t("ulid"))
            XCTAssertTrue(GeneradorUlid.esValido(u))
            XCTAssertEqual(GeneradorUlid.tiempoDe(u), c.n("tiempo_ms"))
        }
        // Los ulid de los sobres llevan la hora del evento.
        for s in v.l("sobres") {
            XCTAssertEqual(GeneradorUlid.tiempoDe(s.t("ulid")), s["evento"]?.n("ocurridoEn"))
        }
    }

    func testAzarDelSistemaYMonotonia() {
        var g = GeneradorUlid()
        let a = g.generar(ahoraMs: 1_797_681_600_000)
        let b = g.generar(ahoraMs: 1_797_681_600_000)
        let c = g.generar(ahoraMs: 1_797_681_599_000) // reloj que retrocede
        XCTAssertTrue(GeneradorUlid.esValido(a))
        XCTAssertLessThan(a, b)
        XCTAssertLessThan(b, c)
        XCTAssertFalse(GeneradorUlid.esValido("01MA72RNKV3AHRZ6DMV29GQY5I")) // I no es Crockford
        XCTAssertNil(GeneradorUlid.tiempoDe("corto"))
    }
}

// MARK: - Sobres

final class SobresTests: XCTestCase {
    func testDescifraLosSobresDeDart() throws {
        let v = try cargarVectores()
        let llaves = try llavesDe(v)
        let sobres = v.l("sobres")
        XCTAssertGreaterThanOrEqual(sobres.count, 3)
        for (i, s) in sobres.enumerated() {
            let r = try recibidoDe(s, posicion: Int64(i + 1))
            let claro = CifradoSobres.descifrar(nonce: r.nonce, contenido: r.contenido, llaves: llaves, ulid: r.ulid)
            XCTAssertEqual(claro, Data(base64Encoded: s.t("claro_base64")), s.t("descripcion"))
            XCTAssertEqual(claro.map { $0.count % EventoEnSobre.bloque }, 0)
            let e = Sobres.abrir(r, llaves: llaves, circuloId: v.t("circulo_id"))
            XCTAssertEqual(e, try eventoDe(s), s.t("descripcion"))
        }
    }

    func testCodificaYCifraLosMismosBytes() throws {
        let v = try cargarVectores()
        let llaves = try llavesDe(v)
        for s in v.l("sobres") {
            let e = try eventoDe(s)
            XCTAssertEqual(EventoEnSobre.codificar(e), Data(base64Encoded: s.t("claro_base64")), s.t("descripcion"))
            let nonce = try XCTUnwrap(Data(base64Encoded: s.t("nonce")))
            let sellado = try Sobres.sellar(e, llaves: llaves, remitente: s.t("remitente"), nonceFijo: nonce)
            XCTAssertEqual(sellado.contenido.base64EncodedString(), s.t("contenido"), s.t("descripcion"))
            XCTAssertEqual(sellado.nonce.base64EncodedString(), s.t("nonce"))
            XCTAssertEqual(sellado.ulid, s.t("ulid"))
            XCTAssertEqual(sellado.versionClave, llaves.version)
        }
    }

    func testNonceAlAzarSeAbre() throws {
        let v = try cargarVectores()
        let llaves = try llavesDe(v)
        let e = try eventoDe(try sobre(v, tipo: "toma_confirmada"))
        let a = try Sobres.sellar(e, llaves: llaves, remitente: "reloj")
        let b = try Sobres.sellar(e, llaves: llaves, remitente: "reloj")
        XCTAssertEqual(a.nonce.count, 12)
        XCTAssertNotEqual(a.nonce, b.nonce)
        let r = SobreRecibido(posicion: 1, ulid: a.ulid, remitente: "reloj", versionClave: a.versionClave, nonce: a.nonce, contenido: a.contenido)
        XCTAssertEqual(Sobres.abrir(r, llaves: llaves), e)
    }

    func testRechazaSobresAlteradosODeOtroUlid() throws {
        let v = try cargarVectores()
        let llaves = try llavesDe(v)
        let sobres = v.l("sobres")
        let r = try recibidoDe(sobres[0], posicion: 1)
        let otro = try recibidoDe(sobres[1], posicion: 2)

        // Un bit cambiado en el contenido o en la etiqueta.
        for posicion in [0, r.contenido.count - 1] {
            var alterado = [UInt8](r.contenido)
            alterado[posicion] ^= 0x01
            XCTAssertNil(CifradoSobres.descifrar(nonce: r.nonce, contenido: Data(alterado), llaves: llaves, ulid: r.ulid))
        }
        // Otro nonce.
        var nonce = [UInt8](r.nonce)
        nonce[0] ^= 0x80
        XCTAssertNil(CifradoSobres.descifrar(nonce: Data(nonce), contenido: r.contenido, llaves: llaves, ulid: r.ulid))
        // Otro ulid como dato asociado.
        XCTAssertNil(CifradoSobres.descifrar(nonce: r.nonce, contenido: r.contenido, llaves: llaves, ulid: otro.ulid))
        // El contenido de un sobre bajo el ulid de otro.
        let cambiado = SobreRecibido(posicion: 1, ulid: otro.ulid, remitente: r.remitente, versionClave: r.versionClave, nonce: r.nonce, contenido: r.contenido)
        XCTAssertNil(Sobres.abrir(cambiado, llaves: llaves))
        // Otra versión de clave (fuera y en el dato asociado).
        let version2 = SobreRecibido(posicion: 1, ulid: r.ulid, remitente: r.remitente, versionClave: 2, nonce: r.nonce, contenido: r.contenido)
        XCTAssertNil(Sobres.abrir(version2, llaves: llaves))
        let llaves2 = try LlavesCirculo(claveHex: v.t("clave_circulo"), version: 2)
        XCTAssertNil(Sobres.abrir(version2, llaves: llaves2))
        // Otra clave.
        let ajenas = try LlavesCirculo(claveHex: String(repeating: "11", count: 32))
        XCTAssertNil(Sobres.abrir(r, llaves: ajenas))
        // Nonce corto o contenido sin etiqueta.
        XCTAssertNil(CifradoSobres.descifrar(nonce: Data(count: 8), contenido: r.contenido, llaves: llaves, ulid: r.ulid))
        XCTAssertNil(CifradoSobres.descifrar(nonce: r.nonce, contenido: Data(count: 10), llaves: llaves, ulid: r.ulid))
        // Otro círculo.
        XCTAssertNil(Sobres.abrir(r, llaves: llaves, circuloId: "otro-circulo"))
        XCTAssertNotNil(Sobres.abrir(r, llaves: llaves, circuloId: v.t("circulo_id")))

        // Bien cifrado con el ulid de fuera, pero dentro dice otro ulid.
        let claro = try XCTUnwrap(Data(base64Encoded: sobres[0].t("claro_base64")))
        let sellado = try CifradoSobres.cifrar(claro, llaves: llaves, ulid: otro.ulid)
        let mentira = SobreRecibido(posicion: 3, ulid: otro.ulid, remitente: "x", versionClave: 1, nonce: sellado.nonce, contenido: sellado.contenido)
        XCTAssertNotNil(CifradoSobres.descifrar(nonce: sellado.nonce, contenido: sellado.contenido, llaves: llaves, ulid: otro.ulid))
        XCTAssertNil(Sobres.abrir(mentira, llaves: llaves))
    }

    func testClips() throws {
        let llaves = try llavesDe(try cargarVectores())
        let claro = Data("trozo de prueba".utf8)
        let s = try CifradoClips.cifrar(claro, llaves: llaves, clipId: "clip-1", n: 0, total: 2)
        XCTAssertEqual(CifradoClips.descifrar(nonce: s.nonce, contenido: s.contenido, llaves: llaves, clipId: "clip-1", n: 0, total: 2), claro)
        XCTAssertNil(CifradoClips.descifrar(nonce: s.nonce, contenido: s.contenido, llaves: llaves, clipId: "clip-1", n: 1, total: 2))
        // Un trozo no se abre como sobre.
        XCTAssertNil(CifradoSobres.descifrar(nonce: s.nonce, contenido: s.contenido, llaves: llaves, ulid: "clip-1"))
    }

    func testDecodificarToleraCamposDesconocidos() {
        let conExtra = """
        {"f":1,"nuevo":{"a":[1,2.5,true,null]},"ulid":"U","circuloId":"c","autor":"a","dispositivo":"d",\
        "tipo":"tipo_futuro","ocurridoEn":5,"registradoEn":6,"payload":"{}","otro":"x"}
        """
        let e = EventoEnSobre.decodificar(Data((conExtra + "   ").utf8))
        XCTAssertEqual(e?.tipo, "tipo_futuro")
        XCTAssertNil(e?.sujeto)
        XCTAssertNil(e?.tipoConocido)
        XCTAssertNil(EventoEnSobre.decodificar(Data(conExtra.replacingOccurrences(of: "\"f\":1", with: "\"f\":2").utf8)))
        XCTAssertNil(EventoEnSobre.decodificar(Data(conExtra.replacingOccurrences(of: "\"ocurridoEn\":5", with: "\"ocurridoEn\":\"5\"").utf8)))
        XCTAssertNil(EventoEnSobre.decodificar(Data(conExtra.replacingOccurrences(of: "\"payload\":\"{}\"", with: "\"payload\":{}").utf8)))
        XCTAssertNil(EventoEnSobre.decodificar(Data("no es json".utf8)))
    }

    func testRellenoABloques() {
        let e = Evento(ulid: "U", circuloId: "c", autor: "a", dispositivo: "d", tipo: "t", ocurridoEn: 1, registradoEn: 2)
        let c = EventoEnSobre.codificar(e)
        XCTAssertEqual(c.count, 256)
        XCTAssertEqual(c.last, 0x20)
        XCTAssertEqual(EventoEnSobre.decodificar(c), e)
    }
}

// MARK: - Modelos

final class ModelosTests: XCTestCase {
    func testPayloadsComoLosEscribeDart() throws {
        let v = try cargarVectores()
        // Ida y vuelta: analizar y volver a escribir da el mismo texto.
        for s in v.l("sobres") {
            let p = try eventoDe(s).payload
            XCTAssertEqual(try ValorJSON.analizar(p).escribir(), p, s.t("descripcion"))
        }
        XCTAssertEqual(
            TomaConfirmada(origen: "reloj").payload.escribir(),
            try eventoDe(try sobre(v, tipo: "toma_confirmada")).payload
        )
        XCTAssertEqual(AyudaPedida().payload.escribir(), try eventoDe(try sobre(v, tipo: "ayuda_pedida")).payload)
        XCTAssertEqual(
            UbicacionRegistrada(lat: 40.0, lon: -3.654321, precision: 12.5, bateria: 57, origen: "ayuda").payload.escribir(),
            try eventoDe(try sobre(v, tipo: "ubicacion_registrada")).payload
        )
        XCTAssertEqual(
            AvisoEnviado(tipo: "toma_sin_confirmar", miembroId: "familiar-prueba-1", resultado: .enviado, escalon: 1).payload.escribir(),
            try eventoDe(try sobre(v, tipo: "aviso_enviado")).payload
        )
        XCTAssertEqual(
            PreguntaRespondida(
                ronda: "ronda_20261219_1000",
                tipo: "estado",
                respuesta: "bien",
                tiempoMs: 4200,
                origen: "reloj",
                preguntaId: "pregunta-prueba-1"
            ).payload.escribir(),
            try eventoDe(try sobre(v, tipo: "pregunta_respondida")).payload
        )
    }

    func testEventoNuevoConPayloadOrdenado() throws {
        let v = try cargarVectores()
        let esperado = try eventoDe(try sobre(v, tipo: "toma_confirmada"))
        let e = Evento(
            ulid: esperado.ulid,
            circuloId: esperado.circuloId,
            autor: esperado.autor,
            dispositivo: esperado.dispositivo,
            tipo: TipoEvento.tomaConfirmada,
            sujeto: esperado.sujeto,
            ocurridoEn: esperado.ocurridoEn,
            registradoEn: esperado.registradoEn,
            payload: TomaConfirmada().payload
        )
        XCTAssertEqual(e, esperado)
    }

    func testLeeFichasYEventos() throws {
        let v = try cargarVectores()
        let med = try XCTUnwrap(Ficha(evento: try eventoDe(try sobre(v, sujeto: "med-prueba-1"))))
        XCTAssertEqual(med.tipoConocido, .medicamento)
        let m = try XCTUnwrap(FichaMedicamento(fila: med.fila))
        XCTAssertEqual(m.nombreParaPersona, "La \"blanca\" pequeña")
        XCTAssertEqual(m.fotoPastillaId, "foto-prueba-1")
        XCTAssertNil(m.fotoCajaId)
        XCTAssertNil(m.retiradoEn)

        let pf = try XCTUnwrap(Ficha(evento: try eventoDe(try sobre(v, sujeto: "pauta-prueba-1-v1"))))
        XCTAssertEqual(pf.tipoConocido, .pauta)
        let p = try XCTUnwrap(FichaPauta(fila: pf.fila))
        XCTAssertEqual(p.horas, ["09:00", "21:00"])
        XCTAssertEqual(p.medicamentoId, m.id)
        XCTAssertTrue(p.activa)
        XCTAssertEqual(p.comprobacion, "foto")
        XCTAssertEqual(p.compartimento, "mañana")
        XCTAssertTrue(p.incluye(diaSemana: 7))
        let toma = try eventoDe(try sobre(v, tipo: "toma_confirmada"))
        XCTAssertEqual(p.idToma(anio: 2026, mes: 12, dia: 19, hora: "09:00"), toma.sujeto)

        let ff = try XCTUnwrap(Ficha(evento: try eventoDe(try sobre(v, sujeto: "foto-prueba-1"))))
        let f = try XCTUnwrap(FichaFoto(fila: ff.fila))
        XCTAssertEqual(f.mime, "image/jpeg")
        XCTAssertEqual(f.bytes.count, 24)
        XCTAssertEqual(f.bytes.first, 255)

        XCTAssertEqual(TomaConfirmada(payload: try XCTUnwrap(toma.payloadJSON))?.origen, "reloj")
        let pr = try XCTUnwrap(PreguntaRespondida(payload: try XCTUnwrap(try eventoDe(try sobre(v, tipo: "pregunta_respondida")).payloadJSON)))
        XCTAssertEqual(pr.respuesta, "bien")
        XCTAssertEqual(pr.tiempoMs, 4200)
        let u = try XCTUnwrap(UbicacionRegistrada(payload: try XCTUnwrap(try eventoDe(try sobre(v, tipo: "ubicacion_registrada")).payloadJSON)))
        XCTAssertEqual(u.bateria, 57)
        XCTAssertEqual(u.lat, 40.0)
        let a = try XCTUnwrap(AvisoEnviado(payload: try XCTUnwrap(try eventoDe(try sobre(v, tipo: "aviso_enviado")).payloadJSON)))
        XCTAssertEqual(a.resultado, .enviado)
        XCTAssertEqual(a.escalon, 1)
        XCTAssertNotNil(AyudaPedida(payload: try XCTUnwrap(try eventoDe(try sobre(v, tipo: "ayuda_pedida")).payloadJSON)))

        // Campos desconocidos: se ignoran. Fuera de rango: nula.
        let raro = try ValorJSON.analizar(#"{"lat":1,"lon":2,"precision":3,"bateria":101,"futuro":[1]}"#)
        XCTAssertNil(UbicacionRegistrada(payload: raro)?.bateria)
        XCTAssertNil(UbicacionRegistrada(payload: try ValorJSON.analizar(#"{"lat":91,"lon":2,"precision":3}"#)))
        XCTAssertEqual(UbicacionRegistrada(lat: 1, lon: 2, precision: 3, bateria: nil, origen: "alarma").payload.escribir(),
                       #"{"lat":1.0,"lon":2.0,"precision":3.0,"origen":"alarma"}"#)
    }
}

// MARK: - JSON

final class JSONTests: XCTestCase {
    func testDecimalesComoDart() {
        // Salida de `double.toString()` en Dart 3 (Flutter 3.47).
        let casos: [(Double, String)] = [
            (40.0, "40.0"), (-3.654321, "-3.654321"), (12.5, "12.5"), (0.0001, "0.0001"),
            (0.00001, "0.00001"), (0.000001, "0.000001"), (1e-7, "1e-7"), (1.5e-7, "1.5e-7"),
            (1e16, "10000000000000000.0"), (1e20, "100000000000000000000.0"), (1e21, "1e+21"),
            (1.2345e22, "1.2345e+22"), (123456789.125, "123456789.125"), (-0.5, "-0.5"),
            (9007199254740992.0, "9007199254740992.0"), (Double.leastNonzeroMagnitude, "5e-324"),
            (1.7976931348623157e308, "1.7976931348623157e+308"), (0.0, "0.0"),
        ]
        for (d, esperado) in casos {
            XCTAssertEqual(ValorJSON.decimal(d).escribir(), esperado, "\(d)")
        }
    }

    func testTextosComoDart() throws {
        // Salida de `jsonEncode` en Dart.
        let t = "a\u{01}\u{1F}\u{08}\u{0C}\n\r\t\"\\/ñ😀"
        let esperado = #""a\u0001\u001f\b\f\n\r\t\"\\/ñ😀""#
        XCTAssertEqual(ValorJSON.texto(t).escribir(), esperado)
        XCTAssertEqual(try ValorJSON.analizar(esperado), .texto(t))
        XCTAssertEqual(try ValorJSON.analizar(#""\ud83d\ude00 \u00f1 \/""#), .texto("😀 ñ /"))
    }

    func testAnalizador() throws {
        let v = try ValorJSON.analizar(" {\"a\": [1, -2, 3.0, 1e3, true, false, null], \"b\": {}} \n ")
        XCTAssertEqual(v["a"]?.comoLista?.count, 7)
        XCTAssertEqual(v["a"]?.comoLista?[0], .entero(1))
        XCTAssertEqual(v["a"]?.comoLista?[2], .decimal(3.0))
        XCTAssertEqual(v["a"]?.comoLista?[3], .decimal(1000))
        XCTAssertEqual(v.escribir(), #"{"a":[1,-2,3.0,1000.0,true,false,null],"b":{}}"#)
        for malo in ["", "{", "[1,]", "{\"a\" 1}", "tru", "\"sin cerrar", "1 2", "{\"a\":1,}"] {
            XCTAssertThrowsError(try ValorJSON.analizar(malo), malo)
        }
        XCTAssertThrowsError(try ValorJSON.analizar(String(repeating: "[", count: 100) + String(repeating: "]", count: 100)))
    }
}

// MARK: - Cliente del cartero

final class ClienteCarteroTests: XCTestCase {
    private func peticionDart(_ v: ValorJSON, _ i: Int) throws -> ValorJSON {
        let l = try XCTUnwrap(v["rest"]?["peticiones"]?.comoLista)
        return l[i]
    }

    private func consulta(_ p: ValorJSON) -> [String: String] {
        guard case .objeto(let pares)? = p["consulta"] else { return [:] }
        var r = [String: String]()
        for par in pares { r[par.clave] = par.valor.comoTexto ?? "" }
        return r
    }

    private func comprobarCabeceras(_ vista: PeticionVista, _ dart: ValorJSON, file: StaticString = #filePath, line: UInt = #line) {
        guard case .objeto(let pares)? = dart["cabeceras"] else {
            return XCTFail("sin cabeceras", file: file, line: line)
        }
        XCTAssertFalse(pares.isEmpty, file: file, line: line)
        for par in pares {
            XCTAssertEqual(vista.peticion.value(forHTTPHeaderField: par.clave), par.valor.comoTexto, par.clave, file: file, line: line)
        }
    }

    private func cliente(_ v: ValorJSON, tamLote: Int = 100) throws -> ClienteCartero {
        let config = try XCTUnwrap(ConfigCartero(url: v["rest"]!.t("url"), claveAnonima: v["rest"]!.t("clave_anon")))
        return try ClienteCartero(config: config, llaves: try llavesDe(v), sesion: sesionSimulada(), tamLote: tamLote)
    }

    func testConfig() {
        XCTAssertEqual(ConfigCartero(url: " https://x.supabase.co/ ", claveAnonima: " k ")?.url, "https://x.supabase.co")
        XCTAssertNil(ConfigCartero(url: "http://x.supabase.co", claveAnonima: "k"))
        XCTAssertNil(ConfigCartero(url: "https://x.supabase.co/ruta", claveAnonima: "k"))
        XCTAssertNil(ConfigCartero(url: "https://x.supabase.co", claveAnonima: " "))
        let c = ConfigCartero(url: "https://x.supabase.co", claveAnonima: "k")!
        XCTAssertThrowsError(try ClienteCartero(config: c, token: "A" + String(repeating: "a", count: 63)))
    }

    func testLeerComoDart() async throws {
        let v = try cargarVectores()
        let sobres = v.l("sobres")
        let filas = ValorJSON.lista([
            .objeto([
                ParJSON("id", .entero(42)), ParJSON("ulid", .texto(sobres[0].t("ulid"))),
                ParJSON("remitente", .texto(sobres[0].t("remitente"))), ParJSON("version_clave", .entero(1)),
                ParJSON("nonce", .texto(sobres[0].t("nonce"))), ParJSON("contenido", .texto(sobres[0].t("contenido"))),
            ]),
            // Ilegible: cuenta para el cursor, pero no sale.
            .objeto([ParJSON("id", .entero(44)), ParJSON("ulid", .texto("X")), ParJSON("nonce", .entero(3))]),
            .objeto([
                ParJSON("id", .entero(43)), ParJSON("ulid", .texto(sobres[1].t("ulid"))),
                ParJSON("remitente", .nulo), ParJSON("version_clave", .entero(1)),
                ParJSON("nonce", .texto(sobres[1].t("nonce"))), ParJSON("contenido", .texto(sobres[1].t("contenido"))),
            ]),
        ]).escribir()
        Registro.compartido.reiniciar { _, _, _ in RespuestaSimulada(datos: json(filas)) }

        let c = try cliente(v)
        let pagina = try await c.leer(despuesDe: 41)
        XCTAssertEqual(pagina.filas, 3)
        XCTAssertEqual(pagina.ultimo, 44)
        XCTAssertEqual(pagina.sobres.map(\.posicion), [42, 43])
        XCTAssertEqual(pagina.sobres[1].remitente, "")
        let llaves = try llavesDe(v)
        XCTAssertEqual(Sobres.abrir(pagina.sobres[0], llaves: llaves), try eventoDe(sobres[0]))

        let vistas = Registro.compartido.peticiones
        XCTAssertEqual(vistas.count, 1)
        let dart = try peticionDart(v, 2)
        XCTAssertEqual(vistas[0].peticion.httpMethod, dart.t("metodo"))
        XCTAssertEqual(vistas[0].peticion.url?.host, "ejemplo.supabase.co")
        XCTAssertEqual(vistas[0].peticion.url?.path, dart.t("ruta"))
        XCTAssertEqual(vistas[0].consulta, consulta(dart))
        comprobarCabeceras(vistas[0], dart)
        XCTAssertEqual(vistas[0].peticion.timeoutInterval, 20)
    }

    func testLeerConErrorDelServidor() async throws {
        let v = try cargarVectores()
        Registro.compartido.reiniciar { _, _, _ in RespuestaSimulada(codigo: 401, datos: json("{}")) }
        do {
            _ = try await cliente(v).leer(despuesDe: 0)
            XCTFail("debía fallar")
        } catch {
            XCTAssertEqual(error as? ErrorCartero, .http(401))
        }
    }

    func testDejarComoDart() async throws {
        let v = try cargarVectores()
        let dartPost = try peticionDart(v, 0)
        let dartGet = try peticionDart(v, 1)
        let fila = try XCTUnwrap(dartPost["cuerpo"]?.comoLista?.first)
        Registro.compartido.reiniciar { r, _, _ in
            r.httpMethod == "POST"
                ? RespuestaSimulada(codigo: 201)
                : RespuestaSimulada(datos: json(#"[{"ulid":"\#(fila.t("ulid"))"}]"#))
        }
        let s = SobreParaDejar(
            ulid: fila.t("ulid"),
            remitente: fila.t("remitente"),
            versionClave: Int(fila.n("version_clave")),
            nonce: try XCTUnwrap(Data(base64Encoded: fila.t("nonce"))),
            contenido: try XCTUnwrap(Data(base64Encoded: fila.t("contenido")))
        )
        let c = try cliente(v)
        let r = await c.dejar([s])
        XCTAssertEqual(r.aceptados, [s.ulid])
        XCTAssertEqual(r.rechazados, [])

        let vistas = Registro.compartido.peticiones
        XCTAssertEqual(vistas.count, 2)
        XCTAssertEqual(vistas[0].peticion.httpMethod, "POST")
        XCTAssertEqual(vistas[0].peticion.url?.path, dartPost.t("ruta"))
        XCTAssertEqual(vistas[0].consulta, consulta(dartPost))
        comprobarCabeceras(vistas[0], dartPost)
        XCTAssertEqual(try ValorJSON.analizar(vistas[0].cuerpo), dartPost["cuerpo"])
        XCTAssertEqual(vistas[1].peticion.httpMethod, "GET")
        XCTAssertEqual(vistas[1].consulta, consulta(dartGet))
        comprobarCabeceras(vistas[1], dartGet)
    }

    func testDejarSeparaElLoteQueRechazaElServidor() async throws {
        let v = try cargarVectores()
        let sobres = try v.l("sobres").prefix(3).map { s in
            SobreParaDejar(
                ulid: s.t("ulid"), remitente: "reloj", versionClave: 1,
                nonce: try XCTUnwrap(Data(base64Encoded: s.t("nonce"))),
                contenido: try XCTUnwrap(Data(base64Encoded: s.t("contenido")))
            )
        }
        let malo = sobres[1].ulid
        let bueno = [sobres[0].ulid, sobres[2].ulid]
        Registro.compartido.reiniciar { r, cuerpo, _ in
            if r.httpMethod == "POST" {
                let texto = String(decoding: cuerpo, as: UTF8.self)
                return RespuestaSimulada(codigo: texto.contains(malo) ? 400 : 201)
            }
            let lista = bueno.map { #"{"ulid":"\#($0)"}"# }.joined(separator: ",")
            return RespuestaSimulada(datos: json("[\(lista)]"))
        }
        let c = try cliente(v, tamLote: 2)
        let r = await c.dejar(sobres)
        XCTAssertEqual(r.aceptados, bueno)
        XCTAssertEqual(r.rechazados, [malo])
        // [0, 1] falla y va de uno en uno (1 + 2); [2] entra (1).
        XCTAssertEqual(Registro.compartido.peticiones.filter { $0.peticion.httpMethod == "POST" }.count, 4)
    }

    func testDejarSinRedNoLanza() async throws {
        let v = try cargarVectores()
        Registro.compartido.reiniciar { _, _, _ in nil }
        let s = SobreParaDejar(ulid: v.l("sobres")[0].t("ulid"), remitente: "reloj", versionClave: 1, nonce: Data(count: 12), contenido: Data(count: 20))
        let c = try cliente(v)
        let r = await c.dejar([s])
        XCTAssertEqual(r.aceptados, [])
        XCTAssertEqual(r.rechazados, [s.ulid])
    }
}

// MARK: - Avisos ntfy

final class CanalNtfyTests: XCTestCase {
    func testPublicaElAvisoFijo() async throws {
        let v = try cargarVectores()
        let ntfy = try XCTUnwrap(v["ntfy"])
        XCTAssertEqual(TextoAviso.cuerpo, ntfy.t("cuerpo"))
        XCTAssertEqual(TextoAviso.titulo, ntfy.t("titulo"))
        XCTAssertEqual(TextoAviso.etiquetas, ntfy.t("etiquetas"))
        XCTAssertEqual(TextoAviso.enlace, ntfy.t("enlace"))

        let tema = try XCTUnwrap(v.l("temas_aviso").first).t("tema")
        Registro.compartido.reiniciar { _, _, _ in RespuestaSimulada() }
        let canal = CanalNtfy(servidor: ntfy.t("servidor"), sesion: sesionSimulada())
        let r = await canal.publicar(tema: tema, prioridad: 9)
        XCTAssertEqual(r, .enviado)
        let vistas = Registro.compartido.peticiones
        XCTAssertEqual(vistas.count, 1)
        let p = vistas[0].peticion
        XCTAssertEqual(p.httpMethod, "POST")
        XCTAssertEqual(p.url?.absoluteString, "https://ntfy.sh/\(tema)")
        XCTAssertEqual(p.value(forHTTPHeaderField: "Title"), "NEW-ERA")
        XCTAssertEqual(p.value(forHTTPHeaderField: "Priority"), "5")
        XCTAssertEqual(p.value(forHTTPHeaderField: "Tags"), "bell")
        XCTAssertEqual(p.value(forHTTPHeaderField: "Click"), "newera://hoy")
        XCTAssertEqual(p.value(forHTTPHeaderField: "Content-Type"), "text/plain; charset=utf-8")
        XCTAssertEqual(String(decoding: vistas[0].cuerpo, as: UTF8.self), "NEW-ERA: hay un aviso. Abre la app.")
        XCTAssertEqual(p.timeoutInterval, 15)
    }

    func testReintentosYErrores() async throws {
        let esperas = Esperas()
        let tema = String(repeating: "a", count: 64)
        // 429 con Retry-After y después bien.
        Registro.compartido.reiniciar { _, _, n in
            n == 0 ? RespuestaSimulada(codigo: 429, cabeceras: ["Retry-After": "3"]) : RespuestaSimulada()
        }
        let canal = CanalNtfy(sesion: sesionSimulada(), esperar: { esperas.apuntar($0) })
        let ok = await canal.publicar(tema: tema, prioridad: 4)
        XCTAssertEqual(ok, .enviado)
        XCTAssertEqual(esperas.todas, [.seconds(3)])

        // 400: no se reintenta.
        Registro.compartido.reiniciar { _, _, _ in RespuestaSimulada(codigo: 400) }
        let mal = await canal.publicar(tema: tema, prioridad: 4)
        XCTAssertEqual(mal, .fallido)
        XCTAssertEqual(Registro.compartido.peticiones.count, 1)

        // Sin red: 4 intentos y falla.
        Registro.compartido.reiniciar { _, _, _ in nil }
        let sinRed = await canal.publicar(tema: tema, prioridad: 4)
        XCTAssertEqual(sinRed, .fallido)
        XCTAssertEqual(Registro.compartido.peticiones.count, 4)

        // Tema no válido: ni se intenta.
        Registro.compartido.reiniciar { _, _, _ in RespuestaSimulada() }
        let raro = await canal.publicar(tema: "con espacio", prioridad: 4)
        XCTAssertEqual(raro, .fallido)
        XCTAssertEqual(Registro.compartido.peticiones.count, 0)
        XCTAssertFalse(CanalNtfy.temaValido(String(repeating: "a", count: 65)))
    }

    func testEsperaCreciente() {
        let e = CanalNtfy.esperaCreciente(3, minima: .seconds(2), maxima: .seconds(60))
        XCTAssertGreaterThanOrEqual(e, .seconds(8))
        XCTAssertLessThanOrEqual(e, .milliseconds(9600))
        XCTAssertEqual(CanalNtfy.esperaCreciente(30, minima: .seconds(2), maxima: .seconds(60)), .seconds(60))
    }
}
