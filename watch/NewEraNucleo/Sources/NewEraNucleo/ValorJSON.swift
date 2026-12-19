import Foundation

/// Un par clave-valor de un objeto JSON (los objetos guardan el orden).
public struct ParJSON: Sendable, Equatable {
    public let clave: String
    public let valor: ValorJSON

    public init(_ clave: String, _ valor: ValorJSON) {
        self.clave = clave
        self.valor = valor
    }
}

/// Valor JSON propio, con el orden de las claves y la diferencia entre
/// entero y decimal, para escribir exactamente lo mismo que `jsonEncode` de
/// Dart (mismos bytes dentro del sobre). No se usa `JSONEncoder` porque no
/// conserva el orden de las claves y escapa `/`; ni `JSONSerialization`
/// porque no distingue `true` de `1` sin CoreFoundation.
public enum ValorJSON: Sendable, Equatable {
    case nulo
    case booleano(Bool)
    case entero(Int64)
    case decimal(Double)
    case texto(String)
    case lista([ValorJSON])
    case objeto([ParJSON])

    // MARK: Lectura cómoda

    /// El valor de `clave` en un objeto (el primero si se repite).
    public subscript(clave: String) -> ValorJSON? {
        guard case .objeto(let pares) = self else { return nil }
        return pares.first { $0.clave == clave }?.valor
    }

    public var comoTexto: String? {
        if case .texto(let s) = self { return s }
        return nil
    }

    /// Solo los enteros (como `as int` en Dart).
    public var comoEntero: Int64? {
        if case .entero(let n) = self { return n }
        return nil
    }

    /// Enteros y decimales (como `num` en Dart).
    public var comoNumero: Double? {
        switch self {
        case .entero(let n): return Double(n)
        case .decimal(let d): return d
        default: return nil
        }
    }

    public var comoBooleano: Bool? {
        if case .booleano(let b) = self { return b }
        return nil
    }

    public var comoLista: [ValorJSON]? {
        if case .lista(let l) = self { return l }
        return nil
    }

    public var esNulo: Bool {
        if case .nulo = self { return true }
        return false
    }

    /// Como `as String?` en Dart: si falta o es `null`, vale (`ok`) y es nil;
    /// si es texto, vale; si es otra cosa, no vale (`ok` falso).
    static func textoONulo(_ v: ValorJSON?) -> (ok: Bool, valor: String?) {
        switch v {
        case nil, .nulo?: return (true, nil)
        case .texto(let s)?: return (true, s)
        default: return (false, nil)
        }
    }

    // MARK: Escritura (como jsonEncode de Dart)

    /// JSON compacto, sin espacios, con las claves en su orden, igual que
    /// `jsonEncode` de Dart.
    public func escribir() -> String {
        var salida = ""
        escribir(en: &salida)
        return salida
    }

    func escribir(en s: inout String) {
        switch self {
        case .nulo:
            s += "null"
        case .booleano(let b):
            s += b ? "true" : "false"
        case .entero(let n):
            s += String(n)
        case .decimal(let d):
            s += Self.decimalComoDart(d)
        case .texto(let t):
            Self.escribirTexto(t, en: &s)
        case .lista(let l):
            s += "["
            for (i, v) in l.enumerated() {
                if i > 0 { s += "," }
                v.escribir(en: &s)
            }
            s += "]"
        case .objeto(let pares):
            s += "{"
            for (i, p) in pares.enumerated() {
                if i > 0 { s += "," }
                Self.escribirTexto(p.clave, en: &s)
                s += ":"
                p.valor.escribir(en: &s)
            }
            s += "}"
        }
    }

    /// Como `_JsonStringifier.writeStringContent` de `dart:convert`: escapa
    /// `"` y `\`, y los caracteres de control con `\b \t \n \f \r` o `\u00xx`
    /// (hexadecimal en minúsculas). Lo demás (acentos, `/`, emojis) va tal
    /// cual en UTF-8.
    static func escribirTexto(_ t: String, en s: inout String) {
        s += "\""
        for u in t.unicodeScalars {
            switch u.value {
            case 0x22: s += "\\\""
            case 0x5C: s += "\\\\"
            case 0x08: s += "\\b"
            case 0x09: s += "\\t"
            case 0x0A: s += "\\n"
            case 0x0C: s += "\\f"
            case 0x0D: s += "\\r"
            case 0..<0x20:
                let h = Array("0123456789abcdef")
                s += "\\u00"
                s.append(h[Int(u.value >> 4)])
                s.append(h[Int(u.value & 0xF)])
            default:
                s.unicodeScalars.append(u)
            }
        }
        s += "\""
    }

    /// `double.toString()` de Dart: los dígitos más cortos que vuelven al
    /// mismo número (los mismos que da `description` en Swift) con las reglas
    /// de formato de JavaScript, más `.0` en los enteros. Ejemplos: `40.0`,
    /// `-3.654321`, `0.0001`, `1e-7`, `1e+21`.
    // SIN VERIFICAR: comprobado contra Dart solo con los números de los
    // vectores (40.0, -3.654321, 12.5); los exponenciales siguen la regla de
    // JavaScript, que es la documentada para `double.toString` en Dart.
    static func decimalComoDart(_ d: Double) -> String {
        guard d.isFinite else { return "null" } // Dart lanza; aquí no se rompe.
        if d == 0 { return d.sign == .minus ? "-0.0" : "0.0" }
        let negativo = d < 0
        // Swift: "123.456", "1e-05", "1.5e-07", "1e+16".
        let desc = (negativo ? -d : d).description
        let partes = desc.split(separator: "e", maxSplits: 1)
        let mantisa = partes[0]
        let exp = partes.count > 1 ? Int(partes[1]) ?? 0 : 0
        let trozos = mantisa.split(separator: ".", maxSplits: 1)
        let entera = String(trozos[0])
        let fraccion = trozos.count > 1 ? String(trozos[1]) : ""
        var digitos = Array(entera + fraccion)
        var n = entera.count + exp // valor = 0.d1d2… × 10^n
        while let p = digitos.first, p == "0" {
            digitos.removeFirst()
            n -= 1
        }
        while let u = digitos.last, u == "0" {
            digitos.removeLast()
        }
        if digitos.isEmpty { return negativo ? "-0.0" : "0.0" }
        let k = digitos.count
        let ds = String(digitos)
        var r: String
        if k <= n && n <= 21 {
            r = ds + String(repeating: "0", count: n - k) + ".0"
        } else if 0 < n && n <= 21 {
            r = String(digitos[0..<n]) + "." + String(digitos[n...])
        } else if -6 < n && n <= 0 {
            r = "0." + String(repeating: "0", count: -n) + ds
        } else {
            let e = n - 1
            let signo = e < 0 ? "-" : "+"
            r = String(digitos[0])
            if k > 1 { r += "." + String(digitos[1...]) }
            r += "e" + signo + String(abs(e))
        }
        return negativo ? "-" + r : r
    }

    // MARK: Lectura de texto JSON

    /// Errores del analizador.
    public enum ErrorJSON: Error, Sendable, Equatable {
        case malFormado(posicion: Int)
        case demasiadoProfundo
    }

    /// Analiza un JSON completo. Admite espacios al final (el relleno de los
    /// sobres).
    public static func analizar(_ texto: String) throws -> ValorJSON {
        try analizar(Data(texto.utf8))
    }

    public static func analizar<D: DataProtocol>(_ bytes: D) throws -> ValorJSON {
        var a = Analizador(bytes: [UInt8](bytes))
        a.saltarEspacios()
        let v = try a.valor(profundidad: 0)
        a.saltarEspacios()
        guard a.i == a.bytes.count else { throw ErrorJSON.malFormado(posicion: a.i) }
        return v
    }
}

/// Analizador recursivo sencillo (RFC 8259) sobre bytes UTF-8.
private struct Analizador {
    let bytes: [UInt8]
    var i = 0
    static let maxProfundidad = 64

    init(bytes: [UInt8]) {
        self.bytes = bytes
    }

    func error() -> ValorJSON.ErrorJSON { .malFormado(posicion: i) }

    mutating func saltarEspacios() {
        while i < bytes.count, [0x20, 0x09, 0x0A, 0x0D].contains(bytes[i]) {
            i += 1
        }
    }

    mutating func literal(_ s: String) throws {
        let u = Array(s.utf8)
        guard i + u.count <= bytes.count, Array(bytes[i..<(i + u.count)]) == u else {
            throw error()
        }
        i += u.count
    }

    mutating func valor(profundidad: Int) throws -> ValorJSON {
        guard profundidad < Self.maxProfundidad else { throw ValorJSON.ErrorJSON.demasiadoProfundo }
        guard i < bytes.count else { throw error() }
        switch bytes[i] {
        case 0x7B: // {
            i += 1
            var pares = [ParJSON]()
            saltarEspacios()
            if i < bytes.count, bytes[i] == 0x7D {
                i += 1
                return .objeto(pares)
            }
            while true {
                saltarEspacios()
                guard i < bytes.count, bytes[i] == 0x22 else { throw error() }
                let clave = try texto()
                saltarEspacios()
                guard i < bytes.count, bytes[i] == 0x3A else { throw error() }
                i += 1
                saltarEspacios()
                let v = try valor(profundidad: profundidad + 1)
                pares.append(ParJSON(clave, v))
                saltarEspacios()
                guard i < bytes.count else { throw error() }
                if bytes[i] == 0x2C {
                    i += 1
                    continue
                }
                if bytes[i] == 0x7D {
                    i += 1
                    return .objeto(pares)
                }
                throw error()
            }
        case 0x5B: // [
            i += 1
            var lista = [ValorJSON]()
            saltarEspacios()
            if i < bytes.count, bytes[i] == 0x5D {
                i += 1
                return .lista(lista)
            }
            while true {
                saltarEspacios()
                lista.append(try valor(profundidad: profundidad + 1))
                saltarEspacios()
                guard i < bytes.count else { throw error() }
                if bytes[i] == 0x2C {
                    i += 1
                    continue
                }
                if bytes[i] == 0x5D {
                    i += 1
                    return .lista(lista)
                }
                throw error()
            }
        case 0x22:
            return .texto(try texto())
        case 0x74:
            try literal("true")
            return .booleano(true)
        case 0x66:
            try literal("false")
            return .booleano(false)
        case 0x6E:
            try literal("null")
            return .nulo
        default:
            return try numero()
        }
    }

    mutating func numero() throws -> ValorJSON {
        let inicio = i
        var decimal = false
        while i < bytes.count {
            let c = bytes[i]
            if (0x30...0x39).contains(c) || c == 0x2D || c == 0x2B {
                i += 1
            } else if c == 0x2E || c == 0x65 || c == 0x45 {
                decimal = true
                i += 1
            } else {
                break
            }
        }
        guard i > inicio else { throw error() }
        let s = String(decoding: bytes[inicio..<i], as: UTF8.self)
        if !decimal, let n = Int64(s) { return .entero(n) }
        guard let d = Double(s), d.isFinite else { throw error() }
        return .decimal(d)
    }

    mutating func hex4() throws -> UInt32 {
        guard i + 4 <= bytes.count else { throw error() }
        var v: UInt32 = 0
        for _ in 0..<4 {
            let c = bytes[i]
            let d: UInt32
            switch c {
            case 0x30...0x39: d = UInt32(c - 0x30)
            case 0x61...0x66: d = UInt32(c - 0x61 + 10)
            case 0x41...0x46: d = UInt32(c - 0x41 + 10)
            default: throw error()
            }
            v = v << 4 | d
            i += 1
        }
        return v
    }

    mutating func texto() throws -> String {
        i += 1 // comilla de apertura
        var salida = [UInt8]()
        func anadir(_ u: UInt32) {
            let escalar = Unicode.Scalar(u) ?? "\u{FFFD}"
            salida.append(contentsOf: Array(String(Character(escalar)).utf8))
        }
        while i < bytes.count {
            let c = bytes[i]
            if c == 0x22 {
                i += 1
                return String(decoding: salida, as: UTF8.self)
            }
            if c == 0x5C {
                i += 1
                guard i < bytes.count else { throw error() }
                let e = bytes[i]
                i += 1
                switch e {
                case 0x22: salida.append(0x22)
                case 0x5C: salida.append(0x5C)
                case 0x2F: salida.append(0x2F)
                case 0x62: salida.append(0x08)
                case 0x66: salida.append(0x0C)
                case 0x6E: salida.append(0x0A)
                case 0x72: salida.append(0x0D)
                case 0x74: salida.append(0x09)
                case 0x75:
                    var u = try hex4()
                    if (0xD800..<0xDC00).contains(u),
                       i + 6 <= bytes.count, bytes[i] == 0x5C, bytes[i + 1] == 0x75
                    {
                        let guardado = i
                        i += 2
                        let bajo = try hex4()
                        if (0xDC00..<0xE000).contains(bajo) {
                            u = 0x10000 + ((u - 0xD800) << 10) + (bajo - 0xDC00)
                        } else {
                            i = guardado
                        }
                    }
                    anadir(u)
                default:
                    throw error()
                }
                continue
            }
            guard c >= 0x20 else { throw error() }
            salida.append(c)
            i += 1
        }
        throw error()
    }
}
