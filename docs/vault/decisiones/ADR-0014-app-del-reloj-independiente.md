# NACHO · ADR-0014 · App del Apple Watch independiente del iPhone

Fecha: 2026-12-19. Estado: aceptada (decisión del promotor del 19/12: reloj independiente; HIPOTENUSA para
los pasos 1 a 3). Detalle técnico: [[specs/reloj-watchos]].

## NACHO · Contexto
La persona lleva un Apple Watch Series 12 con datos móviles y se olvida a menudo el iPhone. El reloj tiene que
avisar de las pastillas, hacer las preguntas, pedir ayuda y dar su posición sin el iPhone cerca. No hay cuenta
de Apple Developer todavía ni Xcode en la sesión: se compila en un Mac de GitHub, gratis por ser público.

## NACHO · Alternativas y decisiones
1. **Dónde vive el target del reloj.** Añadirlo a `Runner.xcodeproj` de Flutter (editado a mano, riesgo de
   romper la app de iPhone) o un proyecto aparte. Elegido: `watch/project.yml` generado con XcodeGen en la CI,
   app de un solo target, independiente (`WKRunsIndependentlyOfCompanionApp`) y con el iPhone como compañera.
   Pendiente para distribuirla: meterla dentro de Runner o publicarla aparte.
2. **Núcleo compartido.** `watch/NewEraNucleo`, paquete Swift con el cifrado, el cartero, ntfy, horarios, ids de
   toma y ronda y reglas de aviso; probado en la CI con vectores generados por el código Dart real.
3. **Cómo llega la clave.** `updateApplicationContext` (queda guardado en los dos dispositivos), `sendMessage`
   (exige tener el reloj al alcance) o `transferUserInfo` (elegido): solo vale la última transferencia; en el
   reloj, al llavero, nunca a UserDefaults; si cambia el círculo, el reloj borra todo.
4. **Quién avisa.** Lo que nace en el reloj (ayuda, «mal», dolor nuevo, batería) lo avisa el reloj al momento y
   sube el `aviso_enviado`. Lo deducido (toma sin confirmar, ronda sin respuesta) lo avisa el iPhone; el reloj
   es el respaldo: si el iPhone dio señales en los últimos 10 minutos espera 3 más, si no avisa al vencer. Se
   prefiere un aviso doble a uno perdido.
5. **Preguntas con dos botones por pantalla**, en árbol, con las mismas respuestas que la app.
6. **Batería.** Por debajo del 30 % el reloj pide cargarlo; al 15 %, aviso `bateria_baja` (prioridad 4) a la
   familia, una vez por descarga.
7. **Notificaciones locales en el reloj**: toma a los 0, 2 y 5 minutos, ronda a los 0 y 2, ventana de 48 h.

## NACHO · Consecuencias
- La app del reloj no se ha compilado nunca al escribir este ADR; la compila el trabajo `reloj` de la CI.
- Sin verificar hasta tener la cuenta de Apple y el reloj en la muñeca: que suene con el iPhone apagado, cada
  cuánto corren las tareas en segundo plano, si suena dos veces con el iPhone cerca, el altavoz de las frases y
  la posición en segundo plano. Plan de prueba en la spec.
- Pendiente: la frase de voz «cargar» no existe aún en la app de familia.
