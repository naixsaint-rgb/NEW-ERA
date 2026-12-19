import CryptoKit
import Foundation

/// Errores de las claves.
public enum ErrorLlaves: Error, Sendable, Equatable {
    /// La clave del círculo no son 64 caracteres hexadecimales.
    case claveNoValida
}

/// Lo que se saca de la clave del círculo, igual que `LlavesCirculo` en
/// `app/lib/core/cripto/cifrado_sobres.dart`.
///
/// De los 32 bytes de la clave salen, con HKDF-SHA256 (sal vacía, 32 bytes
/// de salida, info = etiqueta en UTF-8) y una etiqueta distinta para cada uso:
/// - `token`: `newera/v1/token-servidor`, en hexadecimal en minúsculas. Va al
///   servidor en la cabecera `x-circulo-token`.
/// - clave de los sobres: `newera/v1/sobres/aes-256-gcm` (AES-256-GCM).
/// - clave de los clips: `newera/v1/clips/aes-256-gcm` (AES-256-GCM).
///
/// La sal vacía de Dart (`Hkdf.deriveKey` sin `nonce`) equivale a la de
/// RFC 5869 (32 ceros): HMAC rellena la clave con ceros hasta el bloque.
///
/// Las claves derivadas se guardan como bytes (`Data`, que es `Sendable`) y
/// se convierten en `SymmetricKey` al usarlas.
public struct LlavesCirculo: Sendable {
    public static let infoToken = "newera/v1/token-servidor"
    public static let infoSobres = "newera/v1/sobres/aes-256-gcm"
    public static let infoClips = "newera/v1/clips/aes-256-gcm"

    /// Versión de la clave del círculo (`newera.circulo.clave.version`).
    public let version: Int

    /// 64 caracteres hexadecimales. Identifica el círculo ante el servidor.
    public let token: String

    let bytesSobres: Data
    let bytesClips: Data

    var claveSobres: SymmetricKey { SymmetricKey(data: bytesSobres) }
    var claveClips: SymmetricKey { SymmetricKey(data: bytesClips) }

    /// Deriva el token y las claves de `claveHex` (64 hex, mayúsculas o
    /// minúsculas, como acepta Dart).
    public init(claveHex: String, version: Int = 1) throws {
        guard let semilla = Hex.bytes(claveHex), semilla.count == 32 else {
            throw ErrorLlaves.claveNoValida
        }
        self.version = version
        self.token = Hex.texto(Self.hkdf(semilla, info: Self.infoToken))
        self.bytesSobres = Self.hkdf(semilla, info: Self.infoSobres)
        self.bytesClips = Self.hkdf(semilla, info: Self.infoClips)
    }

    /// HKDF-SHA256 de 32 bytes con sal vacía, como `Hkdf(hmac: Hmac.sha256(),
    /// outputLength: 32)` del paquete `cryptography` de Dart.
    static func hkdf(_ semilla: Data, info: String) -> Data {
        let k = HKDF<SHA256>.deriveKey(
            inputKeyMaterial: SymmetricKey(data: semilla),
            salt: Data(),
            info: Data(info.utf8),
            outputByteCount: 32
        )
        return k.withUnsafeBytes { Data($0) }
    }
}

/// Tema de ntfy de cada familiar, igual que `TemaAviso` en
/// `app/lib/core/cripto/tema_aviso.dart`: HKDF-SHA256 de la clave del círculo
/// con la etiqueta `newera/v1/aviso/<miembroId>`, en hexadecimal (64).
public enum TemaAviso {
    /// Servidor público y gratuito de ntfy (sin cuenta).
    public static let servidor = "ntfy.sh"

    public static func etiqueta(_ miembroId: String) -> String {
        "newera/v1/aviso/\(miembroId)"
    }

    /// Tema de `miembroId` con la clave del círculo `claveHex` (64 hex).
    public static func derivar(claveHex: String, miembroId: String) throws -> String {
        guard let semilla = Hex.bytes(claveHex), semilla.count == 32 else {
            throw ErrorLlaves.claveNoValida
        }
        return Hex.texto(LlavesCirculo.hkdf(semilla, info: etiqueta(miembroId)))
    }
}

/// Canal de Realtime del círculo: `aviso_` + SHA-256 del token (texto UTF-8)
/// en hexadecimal, como `SupabaseTransport.temaAvisos` y el disparador
/// `sobres_avisar_nuevos` de `supabase/schema.sql`.
public func canalRealtime(token: String) -> String {
    "aviso_" + Hex.texto(Data(SHA256.hash(data: Data(token.utf8))))
}

/// Hexadecimal como `hexABytes` y `bytesAHex` de Dart.
public enum Hex {
    /// `"0aff"` → `[0x0a, 0xff]`. Nulo si la longitud es impar o hay algo
    /// que no es hexadecimal.
    public static func bytes(_ hex: String) -> Data? {
        let u = Array(hex.utf8)
        guard u.count % 2 == 0 else { return nil }
        var r = Data(capacity: u.count / 2)
        var i = 0
        while i < u.count {
            guard let a = valor(u[i]), let b = valor(u[i + 1]) else { return nil }
            r.append(a << 4 | b)
            i += 2
        }
        return r
    }

    /// `[0x0a, 0xff]` → `"0aff"` (minúsculas).
    public static func texto<D: DataProtocol>(_ bytes: D) -> String {
        let digitos = Array("0123456789abcdef".utf8)
        var r = [UInt8]()
        r.reserveCapacity(bytes.count * 2)
        for b in bytes {
            r.append(digitos[Int(b >> 4)])
            r.append(digitos[Int(b & 0x0f)])
        }
        return String(decoding: r, as: UTF8.self)
    }

    private static func valor(_ c: UInt8) -> UInt8? {
        switch c {
        case 0x30...0x39: return c - 0x30
        case 0x61...0x66: return c - 0x61 + 10
        case 0x41...0x46: return c - 0x41 + 10
        default: return nil
        }
    }
}
