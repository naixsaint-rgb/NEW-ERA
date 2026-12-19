import Foundation
import NewEraNucleo
import Security

/// La clave del círculo y lo que llega con ella, en el llavero del reloj
/// (nunca en `UserDefaults` ni en archivos).
enum Llavero {
    static let servicio = "io.github.naixsaintrgb.newera.reloj"
    static let cuenta = "emparejamiento"

    private static func consulta() -> [String: Any] {
        [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: servicio,
            kSecAttrAccount as String: cuenta,
        ]
    }

    static func leer() -> DatosEmparejamiento? {
        var q = consulta()
        q[kSecReturnData as String] = true
        q[kSecMatchLimit as String] = kSecMatchLimitOne
        var r: CFTypeRef?
        guard SecItemCopyMatching(q as CFDictionary, &r) == errSecSuccess, let datos = r as? Data else { return nil }
        return try? JSONDecoder().decode(DatosEmparejamiento.self, from: datos)
    }

    @discardableResult
    static func guardar(_ d: DatosEmparejamiento) -> Bool {
        guard let datos = try? JSONEncoder().encode(d) else { return false }
        SecItemDelete(consulta() as CFDictionary)
        var q = consulta()
        q[kSecValueData as String] = datos
        // Legible en segundo plano tras el primer desbloqueo; no sale del
        // reloj (ni a copias ni a otros dispositivos).
        q[kSecAttrAccessible as String] = kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
        return SecItemAdd(q as CFDictionary, nil) == errSecSuccess
    }
}

/// Estado del reloj, eventos por subir y archivos (fotos y audios) en
/// `Application Support/NewEra`, con protección de datos.
enum Almacen {
    static var carpeta: URL {
        let base = FileManager.default.urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
        let c = base.appendingPathComponent("NewEra", isDirectory: true)
        try? FileManager.default.createDirectory(at: c, withIntermediateDirectories: true)
        return c
    }

    static var archivos: URL {
        let c = carpeta.appendingPathComponent("archivos", isDirectory: true)
        try? FileManager.default.createDirectory(at: c, withIntermediateDirectories: true)
        return c
    }

    private static var rutaEstado: URL { carpeta.appendingPathComponent("estado.json") }
    private static var rutaCola: URL { carpeta.appendingPathComponent("cola.json") }

    private static func escribir(_ datos: Data, en url: URL) {
        // SIN VERIFICAR: que `completeUntilFirstUserAuthentication` deje leer
        // en las tareas de segundo plano del reloj (así es en iOS).
        try? datos.write(to: url, options: [.atomic, .completeFileProtectionUntilFirstUserAuthentication])
    }

    static func cargarEstado() -> EstadoReloj {
        guard let d = try? Data(contentsOf: rutaEstado),
            let e = try? JSONDecoder().decode(EstadoReloj.self, from: d)
        else { return EstadoReloj() }
        return e
    }

    static func guardar(_ e: EstadoReloj) {
        if let d = try? JSONEncoder().encode(e) { escribir(d, en: rutaEstado) }
    }

    static func cargarCola() -> [Evento] {
        guard let d = try? Data(contentsOf: rutaCola), let c = try? JSONDecoder().decode([Evento].self, from: d) else {
            return []
        }
        return c
    }

    static func guardar(cola: [Evento]) {
        if let d = try? JSONEncoder().encode(cola) { escribir(d, en: rutaCola) }
    }

    static func aplicar(_ c: CambiosArchivos) {
        for nombre in c.borrar {
            try? FileManager.default.removeItem(at: archivos.appendingPathComponent(nombre))
        }
        for a in c.escribir {
            escribir(a.datos, en: archivos.appendingPathComponent(a.nombre))
        }
    }

    static func borrar(_ nombres: [String]) {
        var c = CambiosArchivos()
        c.borrar = nombres
        aplicar(c)
    }

    static func url(_ nombre: String) -> URL { archivos.appendingPathComponent(nombre) }

    /// Empieza de cero (otro círculo): borra estado, cola y archivos.
    static func vaciar() {
        try? FileManager.default.removeItem(at: carpeta)
    }

    /// Id propio del reloj (`dispositivo` y `remitente`). No es secreto.
    static var dispositivo: String {
        let clave = "newera.reloj.dispositivo"
        if let d = UserDefaults.standard.string(forKey: clave) { return d }
        let nuevo = UUID().uuidString.lowercased()
        UserDefaults.standard.set(nuevo, forKey: clave)
        return nuevo
    }
}
