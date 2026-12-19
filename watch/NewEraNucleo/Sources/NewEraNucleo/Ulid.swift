import Foundation

/// ULID como `Ulid` de `app/packages/safety_core/lib/src/ulid.dart`: 26
/// caracteres Crockford base 32, 10 de tiempo (ms UTC, 48 bits) y 16
/// aleatorios (80 bits). Monótono dentro del mismo milisegundo: si la hora no
/// avanza, se incrementa el aleatorio anterior en vez de sortear otro.
///
/// A diferencia de Dart (estado estático), el estado vive en el generador:
/// la app del reloj debe usar uno solo.
public struct GeneradorUlid: Sendable {
    static let alfabeto = Array("0123456789ABCDEFGHJKMNPQRSTVWXYZ".utf8)

    private var ultimoTiempo: Int64 = -1
    private var ultimosAleatorios = [Int](repeating: 0, count: 16)

    public init() {}

    /// Ulid con la hora `ahoraMs` (ms UTC) y el azar del sistema (en las
    /// plataformas de Apple, `SystemRandomNumberGenerator` es criptográfico).
    public mutating func generar(ahoraMs: Int64) -> String {
        var azar = SystemRandomNumberGenerator()
        return generar(ahoraMs: ahoraMs, azar: &azar)
    }

    public mutating func generar<R: RandomNumberGenerator>(ahoraMs: Int64, azar: inout R) -> String {
        var sorteados = [Int]()
        sorteados.reserveCapacity(16)
        for _ in 0..<16 {
            sorteados.append(Int.random(in: 0..<32, using: &azar))
        }
        return generar(ahoraMs: ahoraMs, aleatorios: sorteados)
    }

    /// Con los 16 dígitos aleatorios dados (0 a 31). Para pruebas, y como
    /// paso común de los otros dos.
    public mutating func generar(ahoraMs: Int64, aleatorios: [Int]) -> String {
        precondition(aleatorios.count == 16 && aleatorios.allSatisfy { (0..<32).contains($0) })
        if ahoraMs <= ultimoTiempo {
            var a = ultimosAleatorios
            var i = 15
            while i >= 0 {
                if a[i] < 31 {
                    a[i] += 1
                    break
                }
                a[i] = 0
                i -= 1
            }
            ultimosAleatorios = a
            return Self.componer(tiempo: ultimoTiempo, aleatorios: a)
        }
        ultimoTiempo = ahoraMs
        ultimosAleatorios = aleatorios
        return Self.componer(tiempo: ahoraMs, aleatorios: aleatorios)
    }

    static func componer(tiempo: Int64, aleatorios: [Int]) -> String {
        var digitos = [Int](repeating: 0, count: 10)
        var t = tiempo
        for i in stride(from: 9, through: 0, by: -1) {
            digitos[i] = Int(t % 32)
            t /= 32
        }
        let bytes = (digitos + aleatorios).map { alfabeto[$0] }
        return String(decoding: bytes, as: UTF8.self)
    }

    /// Instante (ms UTC) de un ulid; nulo si no es un ulid válido.
    public static func tiempoDe(_ ulid: String) -> Int64? {
        guard esValido(ulid) else { return nil }
        var t: Int64 = 0
        for c in ulid.utf8.prefix(10) {
            guard let i = alfabeto.firstIndex(of: c) else { return nil }
            t = t * 32 + Int64(i)
        }
        return t
    }

    /// Mismo formato que exige el servidor: `^[0-9A-HJKMNP-TV-Z]{26}$`.
    public static func esValido(_ ulid: String) -> Bool {
        let u = Array(ulid.utf8)
        return u.count == 26 && u.allSatisfy { alfabeto.contains($0) }
    }
}
