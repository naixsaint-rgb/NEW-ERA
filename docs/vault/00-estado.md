# NACHO · Estado del proyecto

Actualizado: 2026-12-19 (sesión 5). Plan vigente: [[planes/PLAN-v3]]. Interfaz: [[specs/interfaz-ios]]. Método del catálogo: [[metodo/METODO-base-de-datos-sin-juez]].

## Dónde estamos
- HIPOTENUSA dada el 12/10/2026 para la semana 1 del plan v3.
- Hecho en esta sesión: investigación (ronda 1, 18 dimensiones; catálogo contrario al consenso, 15 temas,
  647 filas), plan v2 (tres líneas), plan v3 (app de la persona y app de la familia) con las decisiones
  del promotor, repositorio con memoria, bóveda y catálogo.
- Hecho (sesión 1, tarde): app Flutter con dos perfiles, safety_core (35 tests) y app (64 tests) en verde,
  catálogo dentro de la app, CI con demo web y APK, codemagic.yaml. Commit 05e1e81.
- CI en verde (análisis, 99 tests, build web, APK de Android) desde el commit 4d36143; solo falla el despliegue
  a Pages porque Pages no está activado en el repositorio (el token del flujo no puede activarlo).
- Demo web en GitHub Pages: https://naixsaint-rgb.github.io/NEW-ERA/ (se activó el 2/11 creando la rama
  `gh-pages`; la CI la publica sola en cada push). La carpeta demo/web y el enlace de githack se han retirado.
- Sesión 2 (26/10): el promotor pidió una interfaz "tipo Apple iOS" para todos y más sencilla para la persona.
  Vio tres opciones con maquetas y una propuesta de conjunto, dijo que se usen todas y dio **TRIÁNGULO**.
  Hecho: tema claro y oscuro con tokens, ajuste de aspecto (automático, claro, oscuro, noche 22–08), componentes
  iOS (`app/lib/shared/ios/`), cinco pestañas (Hoy, Resumen, Medicación, Alimentación, Ideas y tablas) con botón
  "Más", Hoy con Ayer · Hoy · Mañana · Semana, Resumen con cifras reales, Medicación con pastillero semanal y
  pastillas con foto, persona (inicio, Mis pastillas, toma) y pregunta en modo prueba. Revisión con tres lentes y
  correcciones. 193 tests en verde. ADR-0005. Capturas de cada pantalla en `specs/capturas-ios/`.
- Sesión 3 (2/11): método del catálogo en la bóveda (`metodo/`); Pages activo por la rama `gh-pages` y publicado
  por la CI; cartero cifrado con Supabase para los eventos (`supabase/schema.sql`, `supabase/README.md`, proyecto
  en `supabase/proyecto.json`, pendiente de ejecutar el SQL en el proyecto); Calendario en la barra con mes y
  hechos, Ideas y tablas en Más, botón Más en píldora; emparejamiento por QR o código y fichas por el cartero
  (ADR-0006); voces grabadas por la familia con consentimiento, por el cartero, en la toma, en «Muy bien», en la
  pregunta y en la alarma de Android (ADR-0007); vídeo y foto de comprobación por el cartero en trozos cifrados,
  con «Ver vídeo» en Hoy y caducidad a 7 días (ADR-0008); control por horas real: rondas de 9 a 21 ajustables desde
  la familia, respuestas guardadas y por el cartero, «sin respuesta» deducido por la familia, semáforo y avisos del
  día (ADR-0009); avisos reales a la familia por ntfy.sh sin cuentas ni datos, escalado 5/10 min, con la app
  cerrada en Android (ADR-0010); semilla de la demo con rondas y aviso. 359 tests. Regla fija de modelos y ahorro en CLAUDE.md.
- Sesión 4 (19/11): Supabase restaurado y con el SQL ejecutado, comprobado contra el proyecto real (sobres,
  aislamiento por código, sin cambios ni borrados, trozos de vídeo, CORS). Con HIPOTENUSA se terminan las pantallas
  de familia que decían «llega en la semana N»: Círculo (añadir, editar, quitar, papel y teléfono), respuestas en
  Ayer y Semana, Alarmas real, Calendario con citas y turnos, Alimentación, Consultas (ADR-0011). Esquema local 8.
  489 tests. Decisión: avisos a todos a la vez, sin orden.
  Después, con HIPOTENUSA para los puntos 3 y 1: ubicación con permiso, zona segura con aviso y modo perdida
  (revisada por Opus, tres fallos corregidos) y capa nativa de iPhone con AlarmKit, escrita SIN COMPILAR
  (`specs/ios-alarmkit.md`). ADR-0012. Esquema local 9. 524 tests y 51 en safety_core.
  Mapa de calles descargado en el móvil, sin teselas remotas (ADR-0013): hecho y probado solo con un archivo de
  prueba; falta lanzar el flujo «Mapas» en GitHub y comprobar tamaños y rótulos con datos reales. 546 tests.
- Sesión 5 (29/11): Sabiondo, el agente que busca cada idea del promotor sin juez, con su comprobador y regla fija
  en `CLAUDE.md`. Catálogo con presencia simulada (44 filas) y tema nuevo Ray Peat (72): 16 temas, 763 filas.
- Bloqueo detectado el 19/12: el flujo «Mapas» no se puede lanzar porque `main` solo tiene el README; GitHub solo
  ofrece los flujos manuales que están en la rama principal. Sin la Release `mapas`, la app no tiene mapa que bajar.
- Sesión 6 (19/12): mapas generados (19 comunidades); iPhone + Apple Watch Series 12 con datos, reloj independiente;
  la CI compila en un Mac de GitHub la app de iPhone (AlarmKit incluido) y la app del reloj, las dos sin firmar y sin
  avisos (ADR-0014). Lo único que falta para instalarlas es la cuenta de Apple Developer.
- Pendiente de la sesión 2: lo que no existe sigue marcado "llega en la semana N" (pulso, pasos y sueño con el reloj;
  vistas Ayer y Semana con respuestas). El aviso a la familia que anuncian Hoy y Resumen es el escalado
  configurado; el envío real llega en la semana 4 del plan.

## Qué sigue
1. Probar el APK con dos móviles Android (el servidor ya está listo).
2. AlarmKit real en iOS 26 (capa Swift) y, con ella, avisos en segundo plano también en iPhone.
3. Pendientes de la revisión de Opus: pantalla de error si falla el cifrado, pérdida de clave con base existente,
   excluir vídeos de la copia de iCloud, alarma que sigue sonando mientras se graba el vídeo.
4. Decisión del promotor: en /persona hay más de tres botones a la vez (la especificación pedía tres).

## Bloqueos y pendientes
- Alta en Apple Developer: la familia la hará después de la demo (hoy en desarrollo).
- Orden de familiares para los avisos: decidido el 19/11/2026, no hay orden, se avisa a todos a la vez.
- Conocido en la demo web: aviso "RenderBox was not laid out" en consola al cargar; no bloquea, pero se corrige en la semana 2.
- La demo web ya no depende de gstatic.com para el motor gráfico (CanvasKit va en la propia carpeta).
- Chromium sin cabeza sin idioma del sistema anuncia "en-US@posix" y el motor web de Flutter falla al arrancar;
  no afecta a navegadores reales. El guion de capturas fija el idioma es-ES.
- Sin verificar: que AlarmKit suene en bucle indefinido y acepte audio propio; límites de TestFlight con Apple ID gratuito.
- Avisos por ntfy: sin verificar `ntfy://` en iPhone, `newera://hoy` desde la app ntfy, y la revisión en segundo
  plano en Android real; pasos del familiar en el ADR-0010.
- Control por horas: iOS sigue en stub; en Android real sin verificar el tono suave, el bucle y la apertura a
  pantalla completa de la pregunta.
- Vídeo por el cartero: sin verificar contra el proyecto real (tamaño máximo de petición con lotes de ~437 KB,
  `pg_cron` desde el SQL Editor) ni en móvil real (15 fps y 500 kbps, `video_player`).
- Voces: sin probar en móvil real (grabación, reproducción, alarma con voz); los audios no los cifra la app (semana 3,
  con los vídeos); falta excluir `Documents/voces` de iCloud (Swift) y el selector de voz por pauta.

## Preguntas abiertas al promotor
- Quién está de guardia de noche (se puede anotar ya como turno en el Calendario).
