# NACHO · App del Apple Watch de la persona (watchOS)

Fecha: 2026-12-19 · Estado: **escrita sin compilar** (aquí no hay Xcode). La compila la CI de GitHub
(trabajo `reloj`, `macos-26`). Reloj: Apple Watch Series 12 GPS + Cellular; tiene que funcionar sin el
iPhone cerca. Relacionado: [[ios-alarmkit]], plan v3 §2.2–2.5 y §4, `watch/NewEraNucleo/README.md`.

## NACHO · Qué hay y dónde

| Pieza | Archivos |
|---|---|
| Proyecto (XcodeGen, se genera en la CI) | `watch/project.yml` |
| App SwiftUI | `watch/NewEraReloj/*.swift` (app y delegado, enlace con el iPhone, llavero y almacén, servicios, modelo, pantallas) |
| Lógica sin pantallas, con pruebas | `watch/NewEraNucleo/Sources/NewEraNucleo/{Zonas,Horario,PlanReloj,Avisos,EstadoReloj,Emparejamiento}.swift` |
| Vectores Dart → Swift de horarios | `app/packages/safety_core/test/vectores_horarios_reloj_test.dart` → `watch/NewEraNucleo/Tests/NewEraNucleoTests/horarios.json` |
| iPhone: paso de la clave | `app/ios/Runner/RelojCanal.swift`, `app/lib/core/plataforma/reloj/enlace_reloj.dart`, `enviarAlRelojProvider` (se llama al arrancar el perfil persona) |
| Motivo nuevo de aviso | `bateria_baja` en `safety_core/lib/src/avisos.dart`; texto en Hoy («Al reloj le queda poca batería») |

## NACHO · Contrato iPhone → reloj

Canal `newera/reloj`, método `enviar` con todo como texto: `f` ("1"), `clave` (64 hex), `versionClave`,
`circuloId`, `personaId`, `url`, `claveAnon`, `dispositivo` (id del iPhone en los eventos), `zona`.
Respuesta `{ok, motivo?: sin_reloj | sin_app | sin_sesion}`. Va por `transferUserInfo` (cola del sistema;
se cancela la anterior pendiente). En el reloj, `DatosEmparejamiento(diccionario:)` lo valida y se
guarda en el llavero (`AfterFirstUnlockThisDeviceOnly`). Otro círculo u otra clave: el reloj vacía su
estado y empieza desde la posición 0.

## NACHO · Qué hace el reloj

- **Datos**: al arrancar, al abrir, al tocar una notificación y en `WKApplicationRefreshBackgroundTask`
  (a la próxima revisión de avisos o cada 15 min, lo que antes llegue). Lee los sobres, los descifra y
  guarda en `Application Support/NewEra/estado.json` solo: medicamentos, pautas, fotos de las pastillas,
  voces y frases aprobadas con audio, ajustes del control por horas, consentimiento de ubicación,
  familiares (para los temas de aviso), tomas hechas, respuestas y avisos ya enviados. Fotos y audios en
  archivos aparte; las fotos que ningún medicamento usa se borran al quedar al día.
- **Inicio**: hora grande, día, próxima pastilla y botón «Necesito ayuda».
- **Toma**: notificaciones locales con sonido a los minutos 0, 2 y 5 de cada toma de las próximas 48 h
  (tope 60 pendientes). Pantalla con foto, nombre, «Tomada» (enorme) y «Necesito ayuda». Suena la frase
  `toma` de la voz de la pauta; al confirmar, `muy_bien`. Evento `toma_confirmada {origen: reloj}` con
  el mismo id de toma que la app.
- **Pregunta**: rondas con los ajustes de la familia (mismos ids y retrasos que `rondas.dart`),
  notificación a los minutos 0 y 2. Las tres preguntas con dos botones por pantalla: «No muy bien» →
  Regular/Mal; «Sí, me duele» → Un poco/Mucho; «Otra cosa» → Descansar/(Ver la tele/Otra cosa). Las
  claves son las de la app. `pregunta_respondida {origen: reloj}` por pregunta.
- **Ayuda**: `ayuda_pedida`, aviso ntfy fijo a todos y una posición si hay consentimiento.
- **Posición**: solo con consentimiento vigente; al pedir ayuda, en cada toma y cada 15 min si el iPhone
  no está al alcance. `ubicacion_registrada` con la batería del reloj.
- **Batería**: por debajo del 30 % la pantalla pide «Ponlo a cargar» (y la frase `cargar` si algún día
  existe); por debajo del 15 %, un aviso `bateria_baja` a todos por descarga.

## NACHO · Que nada se duplique

- Eventos: idempotentes por id de toma y de ronda, como en la app; el reloj no repite una toma ya
  hecha ni pregunta una ronda ya contestada (lo sabe tras sincronizar).
- Avisos (`ReglasAviso.relojDebeAvisar`): lo que nace en el reloj (ayuda, «mal» o dolor nuevo
  contestados en el reloj, batería) lo avisa el reloj al momento y sube el `aviso_enviado` junto con el
  evento, así el iPhone ya lo ve apuntado. Lo deducido (toma sin confirmar, ronda sin respuesta) lo manda
  el iPhone; el reloj es el respaldo: si el iPhone dio señales hace menos de 10 min (un evento suyo en
  el cartero o estar al alcance por WatchConnectivity), espera 3 min más; si no, avisa al vencer. Siempre
  tras sincronizar y solo si no está ya apuntado como enviado. El riesgo que queda es un aviso doble si el
  iPhone tarda más de 3 min en subir su `aviso_enviado`; se prefiere a un aviso perdido (en iOS los avisos
  del iPhone solo salen con la app abierta).

## NACHO · Sin verificar (en el código con `// SIN VERIFICAR:`)

- XcodeGen: tipo `application` + `platform: watchOS` como app de un solo target.
- `WKApplicationDelegate` aislado al hilo principal (si no, error de Swift 6 en la CI).
- Presupuesto de tareas en segundo plano en watchOS 27; que CoreLocation entregue posición dentro de una.
- Tope de notificaciones pendientes en watchOS; que `.timeSensitive` pase la Concentración.
- `isReachable` en watchOS con la app del iPhone cerrada.
- Que `.playback` suene por el altavoz del reloj sin auriculares.
- Protección en disco de la cola de `transferUserInfo`.
- Distribución: para TestFlight/App Store la app del reloj tiene que ir dentro de la app de iPhone
  (Runner) o publicarse aparte; hoy solo se compila suelta.

## NACHO · Primera prueba en el reloj real (cuando haya cuenta de Apple Developer)

1. Instalar iPhone y reloj desde Xcode (mismo equipo; bundle `io.github.naixsaintrgb.newera.watchkitapp`).
2. Sin abrir la app del iPhone: el reloj enseña «Abre la app en el iPhone para emparejar».
3. Abrir el perfil persona en el iPhone: el reloj pasa a Inicio en menos de un minuto.
4. Pauta de prueba a 3 minutos: suena en el reloj (0, 2, 5), foto y nombre, «Tomada»; la familia lo ve.
5. Lo mismo con el iPhone apagado y el reloj solo con datos móviles.
6. No confirmar: a los 5 y 10 min llega ntfy a la familia una sola vez (con iPhone vivo y sin él).
7. Ronda: las tres preguntas; «Mal» avisa al momento; la familia ve las respuestas con origen reloj.
8. «Necesito ayuda» lejos del iPhone: aviso y posición.
9. Batería al 29 % y al 14 %: pantalla y un solo aviso.
10. Con el iPhone cerca: ¿suena dos veces (AlarmKit reenviado + notificación del reloj)? Apuntarlo.
11. Dejarlo un día: ¿cada cuánto corren las tareas en segundo plano?
