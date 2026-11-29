# NACHO · Sabiondo: el agente que busca cada idea

Creado el 29/11/2026 a petición del promotor. Hace el paso 2 del [[METODO-base-de-datos-sin-juez]] para una
idea suelta, y su comprobador hace el paso 3.

## NACHO · Qué es
- Dos archivos: `.claude/agents/sabiondo.md` (busca, con Sonnet) y `.claude/agents/sabiondo-comprueba.md`
  (comprueba citas y pone nombres canónicos, con Haiku).
- Son autosuficientes: llevan dentro la postura sin juez, la regla de no inventar, las fuentes y el formato de
  fila. No dependen del `CLAUDE.md` de NEW-ERA.

## NACHO · Reglas
Nadie hace de juez · la cifra tal cual con la dirección de la propia fuente · seguir el dinero · no inventar,
cada dato con enlace · buscar lo enterrado · no aconsejar · no repetir lo ya investigado · nada personal en las
búsquedas. El detalle está en el propio agente.

## NACHO · Cómo se activa
- Solo: cuando alguien menciona un tratamiento, una sustancia, una terapia o algo que ha oído.
- Por su nombre: "Sabiondo, busca lo de…".
- En NEW-ERA es obligatorio por la regla de `CLAUDE.md`: no se pregunta, se lanza.

## NACHO · Cómo se usa
1. Se cuenta la idea tal cual.
2. Sabiondo busca en segundo plano (Europe PMC, PubMed, ClinicalTrials.gov, registro de negativos, índices,
   foros) y escribe una fila por estudio.
3. El comprobador abre cada enlace y anota si la cita existe y si la cifra aparece.
4. Llega un informe corto: estudios con su cifra, quién lo pagó, lo enterrado y lo que no se pudo consultar.
5. En NEW-ERA las filas entran en el catálogo y salen en Ideas y tablas en la siguiente versión de la app.
6. Si vuelve con menos de tres estudios, segunda pasada con Opus solo para esa idea.

## NACHO · Cómo llevarlo a otro sitio
- **Otro proyecto**: copiar los dos archivos a la carpeta `.claude/agents/` de ese repositorio.
- **Todos tus proyectos**: copiarlos a tu carpeta personal `~/.claude/agents/` en tu ordenador.
- Funciona en Claude Code (terminal, escritorio y web). En el chat normal de claude.ai su texto se puede pegar
  como instrucciones de un proyecto.
- Sin indicación del proyecto, deja sus filas en `sabiondo/<idea>.json`. Para que escriba en otro sitio, se le
  dice en el `CLAUDE.md` de ese proyecto, como en NEW-ERA.
