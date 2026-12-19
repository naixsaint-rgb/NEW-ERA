import CryptoKit
import Foundation

/// Contenido de un sobre (o de un trozo de clip) ya cifrado.
public struct SobreSellado: Sendable, Equatable {
    /// 12 bytes. En el servidor va en base64 (16 caracteres, sin relleno).
    public let nonce: Data
    /// Cifrado seguido de la etiqueta de autenticación (16 bytes).
    public let contenido: Data

    public init(nonce: Data, contenido: Data) {
        self.nonce = nonce
        self.contenido = contenido
    }
}

/// AES-256-GCM de los sobres, igual que `CifradoSobres` en
/// `app/lib/core/cripto/cifrado_sobres.dart`.
///
/// Nonce aleatorio de 12 bytes; dato asociado (AAD)
/// `newera/sobre/v1|<ulid>|<versión>` en UTF-8: el servidor no puede cambiar
/// el contenido de un sobre por el de otro sin que el descifrado falle.
public enum CifradoSobres {
    public static let bytesNonce = 12
    public static let bytesEtiqueta = 16

    /// `nonceFijo` es SOLO para pruebas (vectores compartidos con Dart). Fuera
    /// de ellas se deja nulo y el nonce sale al azar. Repetir un nonce con la
    /// misma clave rompe AES-GCM.
    public static func cifrar(
        _ claro: Data,
        llaves: LlavesCirculo,
        ulid: String,
        nonceFijo: Data? = nil
    ) throws -> SobreSellado {
        try sellar(
            claro,
            clave: llaves.claveSobres,
            aad: aad(ulid: ulid, version: llaves.version),
            nonceFijo: nonceFijo
        )
    }

    /// El claro, o nulo si el sobre no es de esta clave, de este ulid, de
    /// esta versión o está alterado.
    public static func descifrar(
        nonce: Data,
        contenido: Data,
        llaves: LlavesCirculo,
        ulid: String
    ) -> Data? {
        abrir(
            nonce: nonce,
            contenido: contenido,
            clave: llaves.claveSobres,
            aad: aad(ulid: ulid, version: llaves.version)
        )
    }

    static func aad(ulid: String, version: Int) -> Data {
        Data("newera/sobre/v1|\(ulid)|\(version)".utf8)
    }

    static func sellar(
        _ claro: Data,
        clave: SymmetricKey,
        aad: Data,
        nonceFijo: Data?
    ) throws -> SobreSellado {
        let nonce: AES.GCM.Nonce
        if let fijo = nonceFijo {
            nonce = try AES.GCM.Nonce(data: fijo)
        } else {
            nonce = AES.GCM.Nonce()
        }
        let caja = try AES.GCM.seal(claro, using: clave, nonce: nonce, authenticating: aad)
        var contenido = Data(caja.ciphertext)
        contenido.append(Data(caja.tag))
        return SobreSellado(nonce: nonce.withUnsafeBytes { Data($0) }, contenido: contenido)
    }

    static func abrir(nonce: Data, contenido: Data, clave: SymmetricKey, aad: Data) -> Data? {
        guard nonce.count == bytesNonce, contenido.count >= bytesEtiqueta else { return nil }
        let bytes = [UInt8](contenido)
        let corte = bytes.count - bytesEtiqueta
        do {
            let caja = try AES.GCM.SealedBox(
                nonce: AES.GCM.Nonce(data: nonce),
                ciphertext: Data(bytes[0..<corte]),
                tag: Data(bytes[corte...])
            )
            return try AES.GCM.open(caja, using: clave, authenticating: aad)
        } catch {
            return nil
        }
    }
}

/// AES-256-GCM de cada trozo de un clip, igual que `CifradoClips` en Dart:
/// clave propia y AAD `newera/clip/v1|<clipId>|<n>|<total>|<versión>`.
public enum CifradoClips {
    /// `nonceFijo`: SOLO para pruebas, como en `CifradoSobres`.
    public static func cifrar(
        _ claro: Data,
        llaves: LlavesCirculo,
        clipId: String,
        n: Int,
        total: Int,
        nonceFijo: Data? = nil
    ) throws -> SobreSellado {
        try CifradoSobres.sellar(
            claro,
            clave: llaves.claveClips,
            aad: aad(clipId: clipId, n: n, total: total, version: llaves.version),
            nonceFijo: nonceFijo
        )
    }

    public static func descifrar(
        nonce: Data,
        contenido: Data,
        llaves: LlavesCirculo,
        clipId: String,
        n: Int,
        total: Int
    ) -> Data? {
        CifradoSobres.abrir(
            nonce: nonce,
            contenido: contenido,
            clave: llaves.claveClips,
            aad: aad(clipId: clipId, n: n, total: total, version: llaves.version)
        )
    }

    static func aad(clipId: String, n: Int, total: Int, version: Int) -> Data {
        Data("newera/clip/v1|\(clipId)|\(n)|\(total)|\(version)".utf8)
    }
}
