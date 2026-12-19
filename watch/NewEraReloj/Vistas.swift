import NewEraNucleo
import SwiftUI
import UIKit

// Pantallas del reloj: letra grande, dos botones como mucho, colores oscuros
// con texto blanco (contraste alto sobre el fondo negro del reloj).

enum Colores {
    static let verde = Color(red: 0x1B / 255, green: 0x5E / 255, blue: 0x20 / 255)
    static let rojo = Color(red: 0xB7 / 255, green: 0x1C / 255, blue: 0x1C / 255)
    static let naranja = Color(red: 0xBF / 255, green: 0x36 / 255, blue: 0x0C / 255)
    static let azul = Color(red: 0x0D / 255, green: 0x47 / 255, blue: 0xA1 / 255)

    static func de(_ c: ColorBoton) -> Color {
        switch c {
        case .verde: return verde
        case .rojo: return rojo
        case .naranja: return naranja
        case .azul: return azul
        }
    }
}

/// Botón grande, de lado a lado, con texto blanco.
struct BotonGrande: View {
    let texto: String
    let color: Color
    var alto: CGFloat = 56
    let accion: () -> Void

    var body: some View {
        Button(action: accion) {
            Text(texto)
                .font(.system(size: 22, weight: .bold))
                .foregroundStyle(.white)
                .multilineTextAlignment(.center)
                .minimumScaleFactor(0.6)
                .frame(maxWidth: .infinity, minHeight: alto)
        }
        .buttonStyle(.plain)
        .background(color, in: RoundedRectangle(cornerRadius: 16))
        .accessibilityLabel(texto)
    }
}

struct RaizVista: View {
    @EnvironmentObject var modelo: ModeloReloj

    var body: some View {
        switch modelo.pantalla {
        case .emparejar: EmparejarVista()
        case .ayuda: AyudaVista()
        case .toma(let t): TomaVista(toma: t).id(t.id)
        case .pregunta(let r): PreguntaVista(ronda: r).id(r.id)
        case .inicio: InicioVista()
        }
    }
}

struct EmparejarVista: View {
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: "iphone")
                .font(.system(size: 40))
            Text("Abre la app en el iPhone para emparejar")
                .font(.system(size: 20, weight: .semibold))
                .multilineTextAlignment(.center)
        }
        .padding()
    }
}

struct InicioVista: View {
    @EnvironmentObject var modelo: ModeloReloj

    private func formato(_ patron: String, _ d: Date) -> String {
        let f = DateFormatter()
        f.locale = Locale(identifier: "es_ES")
        f.dateFormat = patron
        f.timeZone = TimeZone(identifier: modelo.zona) ?? .current
        return f.string(from: d)
    }

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                Text(formato("H:mm", modelo.ahora))
                    .font(.system(size: 52, weight: .bold, design: .rounded))
                    .monospacedDigit()
                Text(formato("EEEE d", modelo.ahora).capitalized(with: Locale(identifier: "es_ES")))
                    .font(.system(size: 20, weight: .semibold))
                if modelo.bateriaBaja {
                    Text("Ponlo a cargar")
                        .font(.system(size: 20, weight: .bold))
                        .foregroundStyle(.white)
                        .padding(6)
                        .frame(maxWidth: .infinity)
                        .background(Colores.naranja, in: RoundedRectangle(cornerRadius: 10))
                }
                if let t = modelo.proximaToma {
                    let fecha = Date(timeIntervalSince1970: Double(t.previstaPara) / 1000)
                    Text("Pastilla a las \(formato("H:mm", fecha))")
                        .font(.system(size: 18, weight: .semibold))
                    if let m = modelo.medicamento(t) {
                        Text(m.nombreParaPersona)
                            .font(.system(size: 18))
                            .lineLimit(2)
                    }
                }
                BotonGrande(texto: "Necesito ayuda", color: Colores.rojo) {
                    modelo.pedirAyuda()
                }
                .padding(.top, 4)
            }
        }
    }
}

struct TomaVista: View {
    @EnvironmentObject var modelo: ModeloReloj
    let toma: TomaPrevista

    var body: some View {
        ScrollView {
            VStack(spacing: 6) {
                if let url = modelo.foto(toma), let datos = try? Data(contentsOf: url), let img = UIImage(data: datos) {
                    Image(uiImage: img)
                        .resizable()
                        .scaledToFit()
                        .frame(maxHeight: 80)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .accessibilityHidden(true)
                }
                Text(modelo.medicamento(toma)?.nombreParaPersona ?? "Tu pastilla")
                    .font(.system(size: 20, weight: .bold))
                    .multilineTextAlignment(.center)
                    .lineLimit(3)
                BotonGrande(texto: "Tomada", color: Colores.verde, alto: 80) {
                    modelo.confirmarToma(toma)
                }
                BotonGrande(texto: "Necesito ayuda", color: Colores.rojo, alto: 44) {
                    modelo.pedirAyuda()
                }
            }
        }
        .onAppear {
            modelo.voz.sonar(modelo.estado.frase(uso: "toma", vozPreferida: modelo.vozPreferida(toma))?.archivo)
        }
        .onDisappear { modelo.voz.parar() }
    }
}

/// Las tres preguntas de la ronda, con dos botones por pantalla
/// (`PreguntaReloj.todas`).
struct PreguntaVista: View {
    @EnvironmentObject var modelo: ModeloReloj
    let ronda: RondaControl

    @State private var indice = 0
    /// Camino dentro del árbol de la pregunta actual (nil: la raíz).
    @State private var nodo: (NodoPregunta, NodoPregunta)?
    @State private var mostradaEn = Date()
    @State private var gracias = false

    private var pregunta: PreguntaReloj? {
        indice < PreguntaReloj.todas.count ? PreguntaReloj.todas[indice] : nil
    }

    var body: some View {
        if gracias {
            Text("Gracias")
                .font(.system(size: 30, weight: .bold))
                .task {
                    try? await Task.sleep(for: .seconds(2))
                    modelo.terminarRonda()
                }
        } else if let p = pregunta {
            let par = nodo ?? (p.a, p.b)
            ScrollView {
                VStack(spacing: 8) {
                    Text(p.texto)
                        .font(.system(size: 22, weight: .bold))
                        .multilineTextAlignment(.center)
                    boton(par.0, de: p)
                    boton(par.1, de: p)
                }
            }
            .onAppear { sonar(p) }
            .onChange(of: indice) { _, _ in
                if let q = pregunta { sonar(q) }
            }
        }
    }

    private func sonar(_ p: PreguntaReloj) {
        modelo.voz.sonar(modelo.estado.frase(uso: p.uso)?.archivo)
    }

    private func boton(_ n: NodoPregunta, de p: PreguntaReloj) -> some View {
        BotonGrande(texto: n.texto, color: Colores.de(n.color)) {
            switch n {
            case .mas(_, _, let a, let b):
                nodo = (a, b)
            case .respuesta(let clave, _, _):
                let ms = Int64(Date().timeIntervalSince(mostradaEn) * 1000)
                modelo.responder(ronda: ronda, tipo: p.tipo, uso: p.uso, respuesta: clave, tiempoMs: ms)
                modelo.voz.parar()
                nodo = nil
                mostradaEn = Date()
                indice += 1
                if indice >= PreguntaReloj.todas.count { gracias = true }
            }
        }
    }
}

struct AyudaVista: View {
    @EnvironmentObject var modelo: ModeloReloj

    var body: some View {
        ScrollView {
            VStack(spacing: 8) {
                Text("Ya hemos avisado a tu familia.")
                    .font(.system(size: 20, weight: .bold))
                    .multilineTextAlignment(.center)
                Text("Quédate donde estás.")
                    .font(.system(size: 18))
                if modelo.avisandoAyuda {
                    ProgressView()
                }
                BotonGrande(texto: "Volver", color: Colores.azul) {
                    modelo.mostrandoAyuda = false
                }
            }
        }
    }
}
