# NewEraNucleo

Protocolo y cifrado del cartero para la app del reloj (watchOS), idéntico byte a byte al de la app
Flutter. Solo Foundation y CryptoKit. Las pantallas del reloj van aparte.

- `Llaves.swift`: HKDF-SHA256 de la clave del círculo (token, sobres, clips, tema de aviso por familiar).
- `CifradoSobres.swift`: AES-256-GCM de sobres y trozos de clip.
- `EventoEnSobre.swift`: formato del evento dentro del sobre (relleno a 256 bytes) y abrir/cerrar sobres.
- `ValorJSON.swift`: JSON con orden de claves y números como `jsonEncode` de Dart.
- `Ulid.swift`, `Modelos.swift`, `ClienteCartero.swift` (PostgREST), `CanalNtfy.swift`.
- `Zonas.swift`, `Horario.swift`: tomas previstas y rondas con los mismos ids y reglas que safety_core.
- `PlanReloj.swift` (notificaciones de 48 h, próxima pastilla, preguntas de dos botones),
  `Avisos.swift` (destinatarios, quién avisa entre iPhone y reloj, batería),
  `EstadoReloj.swift` (lo que guarda el reloj de los sobres), `Emparejamiento.swift` (datos del
  iPhone, eventos del reloj, sincronización).

La app de watchOS que lo usa está en `../NewEraReloj` (proyecto en `../project.yml`, XcodeGen) y se
describe en `docs/vault/specs/reloj-watchos.md`.

Pruebas: `swift test` (en macOS; la CI lo corre en el trabajo `reloj`). Los vectores
(`Tests/NewEraNucleoTests/vectores.json`) los genera el código Dart real:

```
cd app && GENERAR_VECTORES_RELOJ=1 flutter test test/vectores_reloj_test.dart
```

Los de horarios (`horarios.json`) salen de safety_core:

```
cd app/packages/safety_core && GENERAR_VECTORES_RELOJ=1 dart test test/vectores_horarios_reloj_test.dart
```

Sin la variable, esos tests comprueban que el JSON sigue saliendo igual del código Dart. Todo lo de los
vectores es inventado y solo para pruebas.
