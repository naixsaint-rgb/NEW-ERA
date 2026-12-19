// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitulo => 'NEW-ERA';

  @override
  String get avisoDemo => 'Demo con datos de ejemplo, sin cifrar.';

  @override
  String get cambiarPerfil => 'Cambiar perfil';

  @override
  String get cambiarPerfilAyuda => 'Vuelve a elegir de quién es este móvil.';

  @override
  String get perfilTitulo => '¿De quién es este móvil?';

  @override
  String get perfilAyuda => 'Se puede cambiar más tarde desde Ajustes.';

  @override
  String get perfilPersona => 'De la persona';

  @override
  String get perfilFamilia => 'De un familiar o cuidador';

  @override
  String get errorGenerico => 'Algo ha ido mal. Inténtalo otra vez.';

  @override
  String get alguien => 'alguien';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get noConsta => 'No consta';

  @override
  String get campoObligatorio => 'Este campo es obligatorio';

  @override
  String get pestanaHoy => 'Hoy';

  @override
  String get pestanaMedicacion => 'Medicación';

  @override
  String get pestanaCalendario => 'Calendario';

  @override
  String get pestanaConsultas => 'Consultas';

  @override
  String get pestanaAlarmas => 'Alarmas';

  @override
  String get pestanaVoces => 'Voces';

  @override
  String get pestanaAlimentacion => 'Alimentación';

  @override
  String get pestanaIdeas => 'Ideas y tablas';

  @override
  String get pestanaCirculo => 'Círculo';

  @override
  String get pestanaAjustes => 'Ajustes';

  @override
  String get pestanaMas => 'Más';

  @override
  String get pestanaResumen => 'Resumen';

  @override
  String get botonMasAyuda =>
      'Ideas y tablas, consultas, alarmas, voces, círculo y ajustes';

  @override
  String get volver => 'Volver';

  @override
  String get aspecto => 'Aspecto';

  @override
  String get aspectoAutomatico => 'Automático';

  @override
  String get aspectoClaro => 'Claro';

  @override
  String get aspectoOscuro => 'Oscuro';

  @override
  String get aspectoHoras => 'Noche (22–⁠08)';

  @override
  String get aspectoAyuda =>
      'Automático sigue al móvil. Noche: oscuro de 22:00 a 08:00.';

  @override
  String get misPastillas => 'Mis pastillas';

  @override
  String get preguntaModoPrueba => 'Modo prueba: no se guarda nada.';

  @override
  String llegaEnSemana(int n) {
    return 'Llega en la semana $n';
  }

  @override
  String get controlHorasTitulo => 'Control por horas';

  @override
  String get verControlHoras => 'Ver el control por horas';

  @override
  String alarmasAvisoToma(int minutos) {
    return 'Toma sin confirmar a los $minutos min';
  }

  @override
  String alarmasAvisoRonda(int minutos) {
    return 'Ronda sin respuesta a los $minutos min';
  }

  @override
  String get alarmasPieOrden =>
      'El orden de aviso es el de Círculo: el puesto 1 recibe el primer aviso de una toma y el puesto 2, el segundo. El resto de avisos van a todos.';

  @override
  String get alarmasCambiarOrden => 'Cambiar el orden en Círculo';

  @override
  String get alarmasUltimosAvisos => 'Últimos avisos enviados';

  @override
  String get alarmasUltimosPie =>
      'De los últimos 7 días, del más reciente al más antiguo.';

  @override
  String get alarmasSinAvisos =>
      'No se ha enviado ningún aviso en los últimos 7 días.';

  @override
  String get parteManana => 'Por la mañana';

  @override
  String get parteTarde => 'Por la tarde';

  @override
  String get parteNoche => 'Por la noche';

  @override
  String get loSiguiente => 'Lo siguiente';

  @override
  String get noHayMasPastillas => 'Ahora no hay más pastillas.';

  @override
  String aLasHoraPastilla(String hora, String nombre) {
    return 'A las $hora, $nombre';
  }

  @override
  String esLaHora(String nombre) {
    return 'Es la hora: $nombre';
  }

  @override
  String get miGente => 'Mi gente';

  @override
  String llamarA(String nombre) {
    return 'Llamar a $nombre';
  }

  @override
  String get necesitoAyuda => 'Necesito ayuda';

  @override
  String ayudaLlamando(String nombre) {
    return 'Estoy llamando a $nombre.';
  }

  @override
  String get ayudaAvisada => 'He anotado que necesitas ayuda.';

  @override
  String get mensajeDeLaFamilia => 'Mensaje de la familia';

  @override
  String get yaMeLaHeTomado => 'YA ME LA HE TOMADO';

  @override
  String compartimentoEs(String compartimento) {
    return 'Compartimento: $compartimento';
  }

  @override
  String get ensenaLaPastilla =>
      'Enséñame la pastilla y tómatela delante del móvil';

  @override
  String cuentaAtras(int n) {
    return 'Quedan $n segundos';
  }

  @override
  String get muyBien => 'Muy bien';

  @override
  String get yaEstaTomada => 'Ya está tomada';

  @override
  String get volverAlInicio => 'Volver al inicio';

  @override
  String get tomaNoEncontrada => 'No encuentro esta toma.';

  @override
  String semanticaFotoPastilla(String nombre) {
    return 'Foto de la pastilla: $nombre';
  }

  @override
  String get camaraDemo => 'Demo: aquí se vería la cámara frontal';

  @override
  String get estadoPrevista => 'Prevista';

  @override
  String get estadoConfirmada => 'Confirmada';

  @override
  String get estadoConfirmadaSinVideo => 'Confirmada sin vídeo';

  @override
  String get estadoNoConfirmada => 'No confirmada';

  @override
  String get estadoCerradaPorFamiliar => 'Cerrada por un familiar';

  @override
  String semanticaEstadoToma(String estado) {
    return 'Estado de la toma: $estado';
  }

  @override
  String get semaforoRojo => 'Hoy hay una toma sin confirmar';

  @override
  String get semaforoNaranja => 'Hay una toma confirmada sin vídeo';

  @override
  String get semaforoVerde => 'Todo en orden por ahora';

  @override
  String semanticaSemaforo(String texto) {
    return 'Semáforo del día: $texto';
  }

  @override
  String get ultimaToma => 'Última toma';

  @override
  String get tomasDeHoy => 'Tomas de hoy';

  @override
  String get sinTomasHoy => 'Hoy no hay tomas previstas.';

  @override
  String confirmadaPorDesde(String quien, String como) {
    return 'Confirmada por $quien, $como';
  }

  @override
  String get origenMovil => 'desde el móvil';

  @override
  String get origenReloj => 'desde el reloj';

  @override
  String get origenFamiliar => 'por un familiar';

  @override
  String cerradaPor(String nombre) {
    return 'Cerrada por $nombre';
  }

  @override
  String get sinConfirmarAun => 'Sin confirmar';

  @override
  String get reservadaUbicacion => 'Ubicación';

  @override
  String get anadirMedicamento => 'Añadir medicamento';

  @override
  String get probarPantallaToma => 'Probar pantalla de toma';

  @override
  String get medicamentos => 'Medicamentos';

  @override
  String get sinMedicamentos => 'Todavía no hay medicamentos.';

  @override
  String resumenPauta(String horas, String dosis) {
    return '$horas · $dosis';
  }

  @override
  String get pautaSuspendida => 'Pauta suspendida';

  @override
  String get altaTitulo => 'Nuevo medicamento';

  @override
  String get nombreMedicamento => 'Nombre del medicamento';

  @override
  String get nombreParaPersona => 'Nombre para la persona';

  @override
  String get nombreParaPersonaAyuda =>
      'Como lo va a leer ella o él, por ejemplo: pastilla blanca pequeña';

  @override
  String get formaTitulo => 'Forma';

  @override
  String get formaRedonda => 'Redonda';

  @override
  String get formaOvalada => 'Ovalada';

  @override
  String get formaCapsula => 'Cápsula';

  @override
  String get formaOtra => 'Otra';

  @override
  String get colorTitulo => 'Color';

  @override
  String get colorBlanco => 'Blanco';

  @override
  String get colorAmarillo => 'Amarillo';

  @override
  String get colorRojo => 'Rojo';

  @override
  String get colorRosa => 'Rosa';

  @override
  String get colorNaranja => 'Naranja';

  @override
  String get colorVerde => 'Verde';

  @override
  String get colorAzul => 'Azul';

  @override
  String get colorMarron => 'Marrón';

  @override
  String get fotoCaja => 'Foto de la caja';

  @override
  String get fotoPastilla => 'Foto de la pastilla';

  @override
  String get hacerFoto => 'Hacer foto';

  @override
  String get elegirDeLaGaleria => 'Elegir de la galería';

  @override
  String get pautaTitulo => 'Pauta';

  @override
  String get horasDeToma => 'Horas de la toma (24 h)';

  @override
  String get anadirHora => 'Añadir hora';

  @override
  String quitarHora(String hora) {
    return 'Quitar la hora $hora';
  }

  @override
  String get diasDeToma => 'Días';

  @override
  String get diaLunes => 'Lunes';

  @override
  String get diaMartes => 'Martes';

  @override
  String get diaMiercoles => 'Miércoles';

  @override
  String get diaJueves => 'Jueves';

  @override
  String get diaViernes => 'Viernes';

  @override
  String get diaSabado => 'Sábado';

  @override
  String get diaDomingo => 'Domingo';

  @override
  String get dosis => 'Dosis';

  @override
  String get compartimentoEtiqueta => 'Compartimento del pastillero (opcional)';

  @override
  String get comprobacionTitulo => 'Cómo se comprueba';

  @override
  String get comprobacionVideo => 'Vídeo de 10 s';

  @override
  String get comprobacionFoto => 'Foto';

  @override
  String get comprobacionNinguna => 'Ninguna';

  @override
  String get guardarMedicamento => 'Guardar medicamento';

  @override
  String get todosLosDias => 'Todos los días';

  @override
  String get medicamentoNoEncontrado => 'No encuentro este medicamento.';

  @override
  String formaYColor(String forma, String color) {
    return 'Forma $forma · color $color';
  }

  @override
  String get sinColor => 'sin indicar';

  @override
  String get pautaActual => 'Pauta actual';

  @override
  String lineaHoras(String valor) {
    return 'Horas: $valor';
  }

  @override
  String lineaDias(String valor) {
    return 'Días: $valor';
  }

  @override
  String lineaDosis(String valor) {
    return 'Dosis: $valor';
  }

  @override
  String lineaCompartimento(String valor) {
    return 'Compartimento: $valor';
  }

  @override
  String lineaComprobacion(String valor) {
    return 'Comprobación: $valor';
  }

  @override
  String get cambiarPauta => 'Cambiar la pauta';

  @override
  String get reanudarPauta => 'Reanudar la pauta';

  @override
  String get suspenderPauta => 'Suspender la pauta';

  @override
  String get suspender => 'Suspender';

  @override
  String get motivo => 'Motivo';

  @override
  String get historialPauta => 'Historial de la pauta';

  @override
  String versionDesde(int version, String desde) {
    return 'Versión $version desde $desde';
  }

  @override
  String motivoDe(String motivo) {
    return 'Motivo: $motivo';
  }

  @override
  String get motivoDelCambio => 'Motivo del cambio';

  @override
  String get guardarCambio => 'Guardar el cambio';

  @override
  String get sinFamiliares => 'Todavía no hay familiares.';

  @override
  String get rolResponsable => 'Responsable';

  @override
  String get rolCuidador => 'Cuidador o cuidadora';

  @override
  String get rolApoyo => 'Apoyo';

  @override
  String get rolLectura => 'Solo lectura';

  @override
  String ordenDeAviso(int orden) {
    return 'Se le avisa en el puesto $orden';
  }

  @override
  String get cargarEjemplo => 'Cargar datos de ejemplo';

  @override
  String get cargarEjemploAyuda =>
      'Añade una persona de ejemplo, familiares y medicamentos ficticios.';

  @override
  String get ejemploCargado => 'Datos de ejemplo cargados.';

  @override
  String get ejemploYaCargado =>
      'Ya hay medicamentos: no se han cargado datos de ejemplo.';

  @override
  String ajustesPlataforma(String plataforma) {
    return 'Plataforma de este dispositivo: $plataforma';
  }

  @override
  String get ajustesMas => 'El resto de los ajustes llega en la semana 16.';

  @override
  String get catalogoCabecera =>
      'Cada fila dice lo que reporta su fuente, con su cifra tal cual y quién lo pagó. Nadie hace de juez.';

  @override
  String get catalogoNoCargado => 'No se ha podido cargar el catálogo.';

  @override
  String get resumenPorGrupo => 'Resumen por grupo';

  @override
  String get dosieresPorTema => 'Dosieres por tema';

  @override
  String nFilas(int n) {
    return '$n filas';
  }

  @override
  String get buscar => 'Buscar';

  @override
  String get filtrarPorTema => 'Filtrar por tema';

  @override
  String get filtrarPorDireccion => 'Dirección según la fuente';

  @override
  String get filtrarPorTipoFuente => 'Filtrar por tipo de fuente';

  @override
  String grupoFiltrado(String grupo) {
    return 'Grupo: $grupo';
  }

  @override
  String nDeTotal(int n, int total) {
    return '$n de $total';
  }

  @override
  String get quitarFiltros => 'Quitar filtros';

  @override
  String abrirFicha(String nombre) {
    return 'Abrir la ficha de $nombre';
  }

  @override
  String get direccionMejora => 'Mejora';

  @override
  String get direccionSinCambio => 'Sin cambio';

  @override
  String get direccionEmpeora => 'Empeora';

  @override
  String get direccionMixto => 'Mixto';

  @override
  String get direccionNoAplica => 'No aplica';

  @override
  String semanticaDireccion(String texto) {
    return 'Dirección según la fuente: $texto';
  }

  @override
  String get fichaTitulo => 'Ficha';

  @override
  String get filaNoEncontrada => 'No encuentro esta fila.';

  @override
  String get abrirLaFuente => 'Abrir la fuente';

  @override
  String get campoTema => 'Tema';

  @override
  String get campoGrupo => 'Intervención (grupo)';

  @override
  String get campoIntervencion => 'Intervención (tal como la nombra la fuente)';

  @override
  String get campoTradicion => 'Tradición o ángulo';

  @override
  String get campoEstudio => 'Estudio / fuente';

  @override
  String get campoTipoFuente => 'Tipo de fuente';

  @override
  String get campoDiseno => 'Diseño';

  @override
  String get campoN => 'n';

  @override
  String get campoPoblacion => 'Población';

  @override
  String get campoDuracion => 'Duración';

  @override
  String get campoDosis => 'Dosis o protocolo';

  @override
  String get campoQueMidio => 'Qué midió';

  @override
  String get campoResultado => 'Resultado reportado (cifra tal cual)';

  @override
  String get campoDireccion => 'Dirección según la fuente';

  @override
  String get campoEfectosAdversos => 'Efectos adversos reportados';

  @override
  String get campoFinanciacion => 'Financiación y conflictos';

  @override
  String get campoComoProbarlo => 'Cómo probarlo en casa (según la fuente)';

  @override
  String get campoCoste => 'Coste aprox.';

  @override
  String get campoVerificacion => 'Verificación documental';

  @override
  String get campoIdentificador => 'Identificador';

  @override
  String get campoEnlace => 'Enlace';

  @override
  String get dosierTitulo => 'Dosier';

  @override
  String get temaNoEncontrado => 'No encuentro este tema.';

  @override
  String get verFilasDelTema => 'Ver las filas de este tema';

  @override
  String get dosierTesis => 'Tesis';

  @override
  String get dosierDefensores => 'Defensores';

  @override
  String get dosierMecanismos => 'Mecanismos';

  @override
  String get dosierConsenso => 'Consenso y quién lo paga';

  @override
  String get dosierEnterrado => 'Lo enterrado';

  @override
  String get dosierProtocolos => 'Protocolos reportados';

  @override
  String get dosierRiesgos => 'Riesgos reconocidos por los defensores';

  @override
  String get dosierFuentes => 'Fuentes heterodoxas';

  @override
  String get dosierIdeas => 'Ideas para la app';

  @override
  String relacionYRol(String relacion, String rol) {
    return '$relacion · $rol';
  }

  @override
  String etiquetaConConteo(String texto, int n) {
    return '$texto · $n';
  }

  @override
  String get todosLosTemas => 'Todos los temas';

  @override
  String get personaAhoraNoTocaNada => 'Ahora no toca nada';

  @override
  String get personaTomarlaAhora => 'Tomarla ahora';

  @override
  String personaHoyDia(String dia) {
    return 'Hoy, $dia';
  }

  @override
  String personaHoraCompartimento(String hora, String compartimento) {
    return '$hora · $compartimento';
  }

  @override
  String personaAhoraCon(String texto) {
    return 'Ahora · $texto';
  }

  @override
  String get personaYaTomada => 'Ya tomada';

  @override
  String get personaLuego => 'Luego';

  @override
  String get personaSinTomar => 'Sin tomar';

  @override
  String get personaYaMeLaHeTomado => 'Ya me la he tomado';

  @override
  String get personaHoyNoHayPastillas => 'Hoy no hay pastillas';

  @override
  String personaHola(String nombre) {
    return 'Hola, $nombre';
  }

  @override
  String personaDiaYHora(String dia, String hora) {
    return '$dia · $hora';
  }

  @override
  String get personaAhoraToca => 'Ahora toca';

  @override
  String get personaLlamar => 'Llamar';

  @override
  String get personaAyuda => 'Ayuda';

  @override
  String get hoySegmentoAyer => 'Ayer';

  @override
  String get hoySegmentoHoy => 'Hoy';

  @override
  String get hoySegmentoManana => 'Mañana';

  @override
  String get hoySegmentoSemana => 'Semana';

  @override
  String get hoyCasillaTomas => 'Tomas';

  @override
  String get hoyCasillaVideos => 'Vídeos';

  @override
  String get hoyCasillaAvisos => 'Avisos';

  @override
  String hoyDeTotal(int total) {
    return 'de $total';
  }

  @override
  String get hoyProximaToma => 'Próxima toma';

  @override
  String hoyHoraYCompartimento(String hora, String compartimento) {
    return '$hora · $compartimento';
  }

  @override
  String hoySiNoLaToma(String hora) {
    return 'Si no la toma: aviso a las $hora';
  }

  @override
  String get hoyComprobaciones => 'Comprobaciones';

  @override
  String hoyVideoDeLaToma(String hora, int segundos) {
    return 'Vídeo de la toma de las $hora · $segundos s';
  }

  @override
  String hoyVideoDeLaTomaSinDuracion(String hora) {
    return 'Vídeo de la toma de las $hora';
  }

  @override
  String hoyFotoDeLaToma(String hora) {
    return 'Foto de la toma de las $hora';
  }

  @override
  String get hoyVerVideo => 'Ver vídeo';

  @override
  String get hoyVerFoto => 'Ver foto';

  @override
  String hoyClipBajando(int porcentaje) {
    return '$porcentaje %';
  }

  @override
  String hoyClipBajandoSemantica(int porcentaje) {
    return 'Bajando: $porcentaje %';
  }

  @override
  String get hoyVideoNoDisponible => 'Este vídeo ya no está disponible';

  @override
  String get hoyFotoNoDisponible => 'Esta foto ya no está disponible';

  @override
  String get hoyClipNoSeBaja =>
      'No se ha podido bajar. Toca para intentarlo otra vez.';

  @override
  String get hoyClipOmitido => 'No se envió: ocupaba demasiado';

  @override
  String get visorClipNoSeAbre => 'No se ha podido abrir.';

  @override
  String get visorClipDemo => 'Demo: aquí se vería el vídeo de la toma';

  @override
  String get visorReproducir => 'Reproducir';

  @override
  String get visorPausar => 'Pausar';

  @override
  String get visorCerrar => 'Cerrar';

  @override
  String get hoySinComprobacionesHoy => 'Sin comprobaciones hoy';

  @override
  String get hoySinComprobacionesAyer => 'Sin comprobaciones ayer';

  @override
  String get hoyLlegaPronto => 'Llega pronto';

  @override
  String get hoyTomasDeAyer => 'Tomas de ayer';

  @override
  String get hoySinTomasAyer => 'Ayer no había tomas previstas.';

  @override
  String get hoyControlDeAyer => 'Control por horas de ayer';

  @override
  String hoyRondaDeLas(String hora) {
    return 'Ronda de las $hora';
  }

  @override
  String get hoySinRondasAyer => 'Ayer no había rondas de preguntas.';

  @override
  String hoyControlCuenta(int contestadas, int sin) {
    String _temp0 = intl.Intl.pluralLogic(
      contestadas,
      locale: localeName,
      other: '$contestadas contestadas',
      one: '1 contestada',
    );
    return '$_temp0 · $sin sin respuesta';
  }

  @override
  String get hoyTomasDeManana => 'Tomas de mañana';

  @override
  String get hoySinTomasManana => 'Mañana no hay tomas previstas.';

  @override
  String get hoyQuienRecibeAvisos => 'Quién recibe los avisos';

  @override
  String hoyAvisoAMinutos(String nombre, int minutos) {
    return '$nombre a los $minutos min';
  }

  @override
  String get hoyQuienRecibeAyuda =>
      'Si no confirma una toma, el aviso llega en este orden.';

  @override
  String get hoySinFamiliares => 'Todavía no hay familiares en el círculo.';

  @override
  String hoyUltimos7Dias(String desde, String hasta) {
    return 'Últimos 7 días · $desde a $hasta';
  }

  @override
  String hoyTomasHechasQuedan(int k) {
    return 'tomas hechas · hoy quedan $k';
  }

  @override
  String hoySemanticaTotales(int hechas, int previstas, int k) {
    return '$hechas de $previstas tomas hechas · hoy quedan $k';
  }

  @override
  String get hoyFilaTomas => 'Tomas';

  @override
  String get hoyFilaRespondio => 'Respondió';

  @override
  String get hoyFilaEstuvo => 'Estuvo';

  @override
  String hoySemanticaRondasDia(String dia, int contestadas, int sin) {
    String _temp0 = intl.Intl.pluralLogic(
      contestadas,
      locale: localeName,
      other: '$contestadas rondas contestadas',
      one: '1 ronda contestada',
    );
    return '$dia: $_temp0, $sin sin respuesta';
  }

  @override
  String hoySemanticaDiaSinRondas(String dia) {
    return '$dia: sin rondas';
  }

  @override
  String hoySemanticaEstuvo(String dia, String estado) {
    return '$dia: $estado';
  }

  @override
  String get hoyDiaADia => 'Día a día';

  @override
  String get hoySinRondasSemana => 'Esta semana aún no hay rondas contestadas.';

  @override
  String hoySemanticaCeldaDia(String dia, int hechas, int previstas) {
    return '$dia: $hechas de $previstas tomas hechas';
  }

  @override
  String hoySemanticaCeldaSinTomas(String dia) {
    return '$dia: sin tomas';
  }

  @override
  String get hoyLoQueDijo => 'Lo que dijo esta semana';

  @override
  String get hoySinLoQueDijo =>
      'Todavía no ha contestado a «¿Qué harás?» esta semana.';

  @override
  String hoyLoQueDijoVeces(String texto, int n) {
    return '$texto ($n)';
  }

  @override
  String get hoyInicialLunes => 'L';

  @override
  String get hoyInicialMartes => 'M';

  @override
  String get hoyInicialMiercoles => 'X';

  @override
  String get hoyInicialJueves => 'J';

  @override
  String get hoyInicialViernes => 'V';

  @override
  String get hoyInicialSabado => 'S';

  @override
  String get hoyInicialDomingo => 'D';

  @override
  String get medicVispera => 'Pastillero y pastillas';

  @override
  String get medicPastilleroTitulo => 'Pastillero de la semana';

  @override
  String get medicPastilleroVacio =>
      'El pastillero aparecerá cuando haya una pauta activa.';

  @override
  String get medicInicialesDias => 'L M X J V S D';

  @override
  String medicDiaHoy(String dia) {
    return '$dia, hoy';
  }

  @override
  String medicCeldaEtiqueta(String dia, String hora, String estado) {
    return '$dia $hora: $estado';
  }

  @override
  String get medicEstadoTomada => 'tomada';

  @override
  String get medicEstadoNoConfirmada => 'no confirmada';

  @override
  String get medicEstadoAhora => 'ahora';

  @override
  String get medicEstadoPrevista => 'prevista';

  @override
  String medicEstadoParcial(int hechas, int total) {
    return '$hechas de $total tomadas';
  }

  @override
  String get medicProbarTitulo => 'Probar';

  @override
  String get medicProbarPregunta => 'Probar pregunta';

  @override
  String get medicProbarPreguntaAyuda => 'Modo prueba: no se guarda nada.';

  @override
  String get medicPastillasTitulo => 'Pastillas · con su foto';

  @override
  String get medicPastillasPie =>
      'La foto la hace la familia una vez. Ella la ve en la alarma y en Mis pastillas; aquí, en la lista.';

  @override
  String medicFotoDe(String autor, String fecha) {
    return 'Foto de $autor · $fecha';
  }

  @override
  String medicHorasUnidas(String resto, String ultima) {
    return '$resto y $ultima';
  }

  @override
  String resumenUltimaToma(
    String hora,
    String medicamento,
    String quien,
    String como,
  ) {
    return 'Toma confirmada a las $hora: $medicamento · $quien, $como';
  }

  @override
  String get resumenSinTomasAun => 'Sin tomas aún';

  @override
  String resumenUltimaSenal(String hora) {
    return 'Última señal $hora';
  }

  @override
  String get resumenOrigenMovil => 'móvil';

  @override
  String get resumenOrigenReloj => 'reloj';

  @override
  String get resumenOrigenFamiliar => 'familiar';

  @override
  String get resumenTarjetaTomas => 'Tomas';

  @override
  String get resumenTarjetaVideos => 'Vídeos';

  @override
  String get resumenTarjetaAvisos => 'Avisos';

  @override
  String get resumenTarjetaMensaje => 'Mensaje';

  @override
  String resumenDeTotal(int total) {
    return ' de $total';
  }

  @override
  String resumenSemanticaTomas(int hechas, int total) {
    return '$hechas de $total tomas hechas';
  }

  @override
  String resumenSiguiente(String hora) {
    return 'siguiente $hora';
  }

  @override
  String get resumenSinMasTomas => 'sin más tomas';

  @override
  String get resumenSinTomasHoy => 'Sin tomas hoy';

  @override
  String get resumenHoy => 'hoy';

  @override
  String get resumenVer => 'Ver';

  @override
  String get resumenAyudaYLlamadas => 'ayuda, llamadas y preguntas, hoy';

  @override
  String resumenMensajeDe(String nombre, String hora) {
    return 'De $nombre · $hora';
  }

  @override
  String get resumenSinMensajes => 'Sin mensajes';

  @override
  String get resumenRelojLlega => 'Pulso, pasos y sueño llegan con el reloj';

  @override
  String get resumenProximaToma => 'Próxima toma';

  @override
  String resumenHoraCompartimento(String hora, String compartimento) {
    return '$hora · $compartimento';
  }

  @override
  String resumenAvisoA(String nombre, String hora) {
    return 'Si no la toma, aviso a $nombre a las $hora';
  }

  @override
  String get resumenControlHoras => 'Control por horas';

  @override
  String preguntaProgreso(String hora, int n) {
    return '$hora · pregunta $n de 3';
  }

  @override
  String preguntaPuntos(int n) {
    return 'Pregunta $n de 3';
  }

  @override
  String preguntaTeLoPregunta(String nombre) {
    return 'Te lo pregunta $nombre';
  }

  @override
  String get preguntaVolverAOir => 'Toca para volver a oírla';

  @override
  String get preguntaComoEstas => '¿Cómo estás?';

  @override
  String get preguntaTeDuele => '¿Te duele algo?';

  @override
  String get preguntaQueHaras => '¿Qué vas a hacer luego?';

  @override
  String get preguntaRespBien => 'Bien';

  @override
  String get preguntaRespRegular => 'Regular';

  @override
  String get preguntaRespMal => 'Mal';

  @override
  String get preguntaRespNada => 'Nada';

  @override
  String get preguntaRespUnPoco => 'Un poco';

  @override
  String get preguntaRespMucho => 'Mucho';

  @override
  String get preguntaRespPasear => 'Pasear';

  @override
  String get preguntaRespDescansar => 'Descansar';

  @override
  String get preguntaRespVerLaTele => 'Ver la tele';

  @override
  String get preguntaRespOtraCosa => 'Otra cosa';

  @override
  String get preguntaPrefieroDecirlo => 'Prefiero decirlo';

  @override
  String get preguntaGracias => 'Gracias';

  @override
  String get preguntaHasContestado => 'Esto has contestado';

  @override
  String get fixSemaforoRetraso => 'Una toma se retrasa';

  @override
  String get fixSinTomasAunHoy => 'Sin tomas aún hoy';

  @override
  String fixPendienteDesde(String hora) {
    return 'Pendiente desde las $hora';
  }

  @override
  String fixMananaALas(String hora) {
    return 'Mañana a las $hora';
  }

  @override
  String fixMananaALasHoraPastilla(String hora, String nombre) {
    return 'Mañana a las $hora, $nombre';
  }

  @override
  String fixResumenAlDia(String alias) {
    return 'Tomas de $alias al día';
  }

  @override
  String fixResumenSeRetrasa(String alias) {
    return '$alias: una toma se retrasa';
  }

  @override
  String fixResumenSinVideo(String alias) {
    return '$alias: una toma sin vídeo';
  }

  @override
  String fixResumenSinConfirmar(String alias) {
    return '$alias: una toma sin confirmar';
  }

  @override
  String fixResumenSiguienteManana(String hora) {
    return 'siguiente mañana $hora';
  }

  @override
  String fixAyerHora(String hora) {
    return 'ayer $hora';
  }

  @override
  String fixFechaHora(String fecha, String hora) {
    return '$fecha, $hora';
  }

  @override
  String get fixComprobacionVideoCorto => 'Vídeo';

  @override
  String get calVispera => 'Tomas y hechos';

  @override
  String get calMesAnterior => 'Mes anterior';

  @override
  String get calMesSiguiente => 'Mes siguiente';

  @override
  String calDiaHoy(String dia) {
    return '$dia, hoy';
  }

  @override
  String calSemanticaPrevistas(String dia, int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n tomas previstas',
      one: '1 toma prevista',
    );
    return '$dia: $_temp0';
  }

  @override
  String get calLeyendaHechas => 'Todas hechas';

  @override
  String get calLeyendaAlgunas => 'Algunas hechas';

  @override
  String get calLeyendaNinguna => 'Ninguna hecha';

  @override
  String get calLeyendaPrevistas => 'Previstas';

  @override
  String get calHechos => 'Hechos del día';

  @override
  String get calSinNada => 'Sin tomas ni hechos ese día';

  @override
  String get calLaPersona => 'la persona';

  @override
  String calHechoMensaje(String nombre) {
    return 'Mensaje a $nombre';
  }

  @override
  String get calHechoAyuda => 'Ayuda pedida';

  @override
  String get calHechoLlamada => 'Llamada iniciada';

  @override
  String get calHechoMedicamento => 'Medicamento creado';

  @override
  String get unirTarjeta => 'Este móvil se une a una familia que ya usa la app';

  @override
  String get unirTitulo => 'Unirse a una familia';

  @override
  String get unirAyuda =>
      'En el móvil de la familia, abre Círculo y toca «Invitar otro móvil». Lee su código QR o escribe el código que aparece debajo.';

  @override
  String get unirLeerQr => 'Leer el código QR';

  @override
  String get unirLeerQrDetalle => 'Con la cámara de este móvil';

  @override
  String get unirEscribirTitulo => 'O escribe el código';

  @override
  String get unirCodigoEtiqueta => 'Código de la invitación';

  @override
  String get unirCodigoPista => 'NEWERA1-…';

  @override
  String get unirPegar => 'Pegar';

  @override
  String get unirAceptar => 'Unir este móvil';

  @override
  String get unirCodigoNoValido =>
      'El código no es válido. Revisa que esté completo o vuelve a leer el QR.';

  @override
  String get unirYaEsta => 'Este móvil ya está en esa familia.';

  @override
  String get unirConfirmarTitulo => '¿Usar los datos de la familia?';

  @override
  String get unirConfirmarTexto =>
      'Se borrarán los datos de este móvil y se usarán los de la familia.';

  @override
  String get unirConfirmarBorrar => 'Borrar y unirme';

  @override
  String get unirUniendo => 'Uniendo este móvil…';

  @override
  String get unirLectorAyuda => 'Apunta al código QR que enseña el otro móvil.';

  @override
  String get unirLectorSinCamara =>
      'No se puede usar la cámara. Vuelve atrás y escribe el código.';

  @override
  String get circInvitar => 'Invitar otro móvil';

  @override
  String get circInvitarDetalle => 'El de la persona o el de otro familiar';

  @override
  String get circInvitarAyuda =>
      'Enséñale este código al otro móvil. Solo en persona: lleva la clave de vuestros datos.';

  @override
  String get circInvitarQr => 'Código QR de la invitación';

  @override
  String get circInvitarCodigoTitulo => 'Código para escribir';

  @override
  String get circInvitarCopiar => 'Copiar el código';

  @override
  String get circInvitarCopiado => 'Código copiado';

  @override
  String get circInvitarPie =>
      'En el otro móvil, elige «Este móvil se une a una familia que ya usa la app».';

  @override
  String get circInvitarPreparando => 'Preparando el código…';

  @override
  String get circInvitarSinClave =>
      'Este móvil no tiene la clave de la familia: no puede invitar a otros.';

  @override
  String get vozVispera => 'Frases con la voz de la familia';

  @override
  String vozIntro(String alias) {
    return 'Cada familiar graba unas frases cortas con su voz. Las que apruebe suenan en el móvil de $alias.';
  }

  @override
  String get vozFamiliares => 'Familiares';

  @override
  String get vozSinGrabar => 'Sin grabar';

  @override
  String vozAprobadas(int aprobadas, int total) {
    return '$aprobadas de $total frases aprobadas';
  }

  @override
  String get vozRetirada => 'Voz retirada';

  @override
  String get vozClonada => 'Voz clonada para las frases que nadie ha grabado';

  @override
  String get vozDe => 'Voz de';

  @override
  String get vozPermisoTitulo => 'Antes de grabar';

  @override
  String vozPermisoFalta(String nombre) {
    return '$nombre tiene que leer y aceptar para qué se usa su voz.';
  }

  @override
  String get vozLeerYAceptar => 'Leer y aceptar';

  @override
  String vozRetiradaEl(String fecha) {
    return 'Voz retirada el $fecha. Sus frases ya no suenan.';
  }

  @override
  String get vozVolverAGrabar => 'Volver a grabar';

  @override
  String get vozFrases => 'Frases';

  @override
  String get vozFrasesPie =>
      'Di la frase al empezar la cuenta atrás: 8 segundos como mucho. Solo suenan las aprobadas.';

  @override
  String vozFraseToma(String alias) {
    return '$alias, es la hora de tu pastilla';
  }

  @override
  String get vozFraseMuyBien => 'Muy bien';

  @override
  String get vozFraseComoEstas => '¿Cómo estás?';

  @override
  String get vozFraseTeDuele => '¿Te duele algo?';

  @override
  String get vozFraseQueHaras => '¿Qué vas a hacer luego?';

  @override
  String get vozUsoToma => 'Suena al llegar la hora de la pastilla';

  @override
  String get vozUsoMuyBien => 'Suena al confirmar la pastilla';

  @override
  String get vozUsoPregunta => 'Suena en la pregunta de control';

  @override
  String get vozEstadoPendiente => 'Grabada, sin aprobar';

  @override
  String get vozEstadoAprobada => 'Aprobada';

  @override
  String get vozGrabar => 'Grabar';

  @override
  String get vozParar => 'Parar';

  @override
  String get vozEscuchar => 'Escuchar';

  @override
  String get vozRepetir => 'Repetir';

  @override
  String get vozAprobar => 'Aprobar';

  @override
  String vozGrabando(int segundos) {
    return 'Grabando · quedan $segundos s';
  }

  @override
  String get vozSinMicrofono =>
      'No se puede usar el micrófono. Revisa el permiso en los ajustes del móvil.';

  @override
  String get vozErrorGrabar => 'No se ha podido grabar. Prueba otra vez.';

  @override
  String get vozNoCabe =>
      'Esta grabación ocupa demasiado para enviarla. Repítela más corta.';

  @override
  String get vozRetirar => 'Retirar la voz';

  @override
  String vozRetirarTitulo(String nombre) {
    return '¿Retirar la voz de $nombre?';
  }

  @override
  String get vozRetirarTexto =>
      'Sus frases dejan de sonar y sus audios se borran de este móvil. Los demás móviles de la familia los borran al recibir el aviso.';

  @override
  String get vozRetirarConfirmar => 'Retirar';

  @override
  String vozConsVispera(String nombre) {
    return 'Voz de $nombre';
  }

  @override
  String vozConsEncabezado(String nombre) {
    return 'Permiso de $nombre para grabar su voz';
  }

  @override
  String vozConsQue(String nombre, String alias) {
    return 'Qué se graba: la voz de $nombre diciendo frases cortas, como «$alias, es la hora de tu pastilla». Cada frase dura 8 segundos como mucho y se puede escuchar y repetir antes de aprobarla.';
  }

  @override
  String vozConsPara(String alias) {
    return 'Para qué: las frases aprobadas suenan en el móvil de $alias cuando llega la hora de una pastilla o de una pregunta y, más adelante, también en su reloj.';
  }

  @override
  String vozConsDonde(String alias) {
    return 'Dónde se guarda: en los móviles de la familia, dentro del espacio privado de la app, que el móvil guarda cifrado cuando tiene código de bloqueo. Para llegar al móvil de $alias, las frases pasan por el servidor cartero solo como sobres cifrados que el servidor no puede abrir.';
  }

  @override
  String vozConsQuien(String alias) {
    return 'Quién la oye: $alias y los familiares que usan la app en este círculo.';
  }

  @override
  String vozConsRetirar(String nombre) {
    return 'Cómo se retira: $nombre puede retirar su voz cuando quiera desde Voces. Al retirarla, sus frases dejan de sonar y cada móvil de la familia borra sus audios al recibir el aviso. Los sobres cifrados que ya pasaron por el servidor se quedan allí.';
  }

  @override
  String get vozConsClon =>
      'Con estas grabaciones no se crea ninguna voz artificial. Si algún día se quiere hacer, se pedirá otro permiso.';

  @override
  String vozConsGuardar(String nombre) {
    return 'Al tocar «Acepto, soy $nombre», este permiso se guarda con este texto y la fecha.';
  }

  @override
  String vozConsAcepto(String nombre) {
    return 'Acepto, soy $nombre';
  }

  @override
  String get vozConsAhoraNo => 'Ahora no';

  @override
  String vozTeLoRecuerda(String nombre) {
    return 'Te lo recuerda la voz de $nombre';
  }

  @override
  String get controlHorasVispera => 'Alarmas';

  @override
  String get controlInterruptor => 'Hacer las preguntas';

  @override
  String get controlInterruptorAyuda =>
      'Cómo está, si le duele algo y qué va a hacer luego';

  @override
  String get controlFranja => 'Franja';

  @override
  String get controlDesde => 'Desde';

  @override
  String get controlHasta => 'Hasta';

  @override
  String controlHoraAntes(String campo) {
    return '$campo: una hora antes';
  }

  @override
  String controlHoraDespues(String campo) {
    return '$campo: una hora después';
  }

  @override
  String controlHoraValor(String campo, String hora) {
    return '$campo: $hora';
  }

  @override
  String get controlRitmo => 'Ritmo';

  @override
  String get controlSegCada1 => 'Cada hora';

  @override
  String get controlSegCada2 => 'Cada 2 h';

  @override
  String get controlSegCada3 => 'Cada 3 h';

  @override
  String get controlRitmoCada1 => 'cada hora';

  @override
  String get controlRitmoCada2 => 'cada 2 horas';

  @override
  String get controlRitmoCada3 => 'cada 3 horas';

  @override
  String controlExplicaRondas(int n, String desde, String hasta, String ritmo) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n rondas al día',
      one: 'Una ronda al día',
    );
    return '$_temp0: de $desde a $hasta, $ritmo.';
  }

  @override
  String controlExplicaQue(String alias) {
    return 'En cada ronda, el móvil de $alias le pregunta cómo está, si le duele algo y qué va a hacer luego, con la voz grabada de la familia si la hay. Nunca pregunta fuera de esta franja. Si coincide con una pastilla, la ronda espera 15 minutos.';
  }

  @override
  String get controlExplicaFamilia =>
      'Si a los 10 minutos no hay respuesta, Hoy marca la ronda como «sin respuesta», aunque su móvil esté apagado. Los cambios llegan a su móvil por el cartero.';

  @override
  String controlExplicaApagado(String alias) {
    return 'Desactivado: el móvil de $alias no hace preguntas y Hoy no espera respuestas.';
  }

  @override
  String get controlEstadoBien => 'Bien';

  @override
  String get controlEstadoRegular => 'Regular';

  @override
  String get controlEstadoMal => 'Mal';

  @override
  String get controlDolorNada => 'Sin dolor';

  @override
  String get controlDolorPoco => 'Le duele un poco';

  @override
  String get controlDolorMucho => 'Le duele mucho';

  @override
  String get controlPlanPasear => 'Va a pasear';

  @override
  String get controlPlanDescansar => 'Va a descansar';

  @override
  String get controlPlanTele => 'Va a ver la tele';

  @override
  String get controlPlanOtra => 'Otra cosa';

  @override
  String get controlDecirlo => 'Prefirió decirlo';

  @override
  String get controlCuantoPoco => 'un poco';

  @override
  String get controlCuantoMucho => 'mucho';

  @override
  String get controlUltimaRespuesta => 'Última respuesta';

  @override
  String get controlSinRespuestasHoy => 'Aún no hay respuestas hoy';

  @override
  String controlSinMovil(String alias) {
    return 'Las rondas empiezan cuando el móvil de $alias esté listo';
  }

  @override
  String get controlDesactivado => 'Desactivado';

  @override
  String get controlSinRespuesta => 'Sin respuesta';

  @override
  String get controlFranjaYRitmo => 'Franja y ritmo';

  @override
  String controlFranjaResumen(String desde, String hasta, String ritmo) {
    return 'De $desde a $hasta, $ritmo';
  }

  @override
  String get avisosDeHoy => 'Avisos de hoy';

  @override
  String get avisosPie =>
      'Los avisos salen del móvil de la persona por ntfy. Cada familiar los activa en Círculo, tocando su nombre.';

  @override
  String get avisoAyuda => 'Pidió ayuda';

  @override
  String get avisoLlamada => 'Llamó a la familia';

  @override
  String get avisoEstadoMal => 'Dijo «Mal»';

  @override
  String avisoDolorNuevo(String cuanto) {
    return 'Dolor nuevo: $cuanto';
  }

  @override
  String avisoDolorRepetido(String cuanto) {
    return 'Le duele $cuanto por tercera vez hoy';
  }

  @override
  String avisoDosSinRespuesta(String a, String b) {
    return 'Dos rondas seguidas sin respuesta ($a y $b)';
  }

  @override
  String get semaforoDijoMal => 'En la última pregunta dijo «Mal»';

  @override
  String get semaforoDosSinRespuesta => 'Dos rondas seguidas sin respuesta';

  @override
  String get semaforoSinRespuesta => 'Una ronda de preguntas sin respuesta';

  @override
  String fixResumenDijoMal(String alias) {
    return '$alias: dijo «Mal»';
  }

  @override
  String fixResumenDosSinRespuesta(String alias) {
    return '$alias: dos rondas sin respuesta';
  }

  @override
  String fixResumenSinRespuesta(String alias) {
    return '$alias: una ronda sin respuesta';
  }

  @override
  String resumenControlRangoDe(int desde, int hasta) {
    return '$desde a $hasta h';
  }

  @override
  String resumenControlHoy(int contestadas, int sin) {
    String _temp0 = intl.Intl.pluralLogic(
      contestadas,
      locale: localeName,
      other: '$contestadas contestadas',
      one: '1 contestada',
    );
    return 'Hoy: $_temp0 · $sin sin respuesta';
  }

  @override
  String resumenControlSemana(int contestadas, int sin) {
    String _temp0 = intl.Intl.pluralLogic(
      contestadas,
      locale: localeName,
      other: '$contestadas contestadas',
      one: '1 contestada',
    );
    return 'Semana: $_temp0 · $sin sin respuesta';
  }

  @override
  String get resumenControlDesactivado =>
      'Desactivado. Se activa en Alarmas › Control por horas.';

  @override
  String controlCeldaContestada(String hora) {
    return '$hora: contestada';
  }

  @override
  String controlCeldaSinRespuesta(String hora) {
    return '$hora: sin respuesta';
  }

  @override
  String controlCeldaEnEspera(String hora) {
    return '$hora: esperando respuesta';
  }

  @override
  String controlCeldaPorLlegar(String hora) {
    return '$hora: aún no ha llegado';
  }

  @override
  String controlCeldaNoEsperada(String hora) {
    return '$hora: sin ronda';
  }

  @override
  String envioA(String nombres) {
    return 'Aviso enviado a $nombres';
  }

  @override
  String envioFallidoA(String nombres) {
    return 'No se pudo avisar a $nombres';
  }

  @override
  String envioMotivoToma(String hora) {
    return 'Toma de las $hora sin confirmar';
  }

  @override
  String envioMotivoRonda(String hora) {
    return 'Ronda de las $hora sin respuesta';
  }

  @override
  String get envioMotivoDolor => 'Dolor nuevo';

  @override
  String get envioUnFamiliar => 'un familiar';

  @override
  String envioYUltimo(String todos, String ultimo) {
    return '$todos y $ultimo';
  }

  @override
  String get circOrdenTitulo => 'Orden de aviso';

  @override
  String get circSinPuesto => 'Ninguno';

  @override
  String get circOrdenPie =>
      'Si una toma sigue sin confirmar, a los 5 minutos se avisa al puesto 1 y a los 10, al puesto 2; si solo hay uno, recibe los dos avisos. Si nadie tiene puesto, se avisa a todos. La ayuda pedida, «Mal», un dolor nuevo y las rondas sin respuesta llegan a todos.';

  @override
  String get circAvisosTitulo => 'Avisos en este móvil';

  @override
  String get circAvisosAbrir => 'Abrir en ntfy';

  @override
  String get circAvisosAbrirDetalle => 'Se suscribe a tu tema (Android)';

  @override
  String get circAvisosNoAbre =>
      'No se pudo abrir ntfy. Copia el tema y añádelo en ntfy a mano.';

  @override
  String get circAvisosTema => 'Tu tema en ntfy.sh';

  @override
  String get circAvisosCopiar => 'Copiar el tema';

  @override
  String get circAvisosCopiado => 'Tema copiado';

  @override
  String get circAvisosPrueba => 'Enviar aviso de prueba';

  @override
  String get circAvisosPruebaDetalle =>
      'Debe llegar a este móvil en unos segundos';

  @override
  String get circAvisosPruebaOk =>
      'Aviso de prueba enviado. Si no llega, repasa los pasos.';

  @override
  String get circAvisosPruebaFallo =>
      'No se pudo enviar. Comprueba la conexión y vuelve a probar.';

  @override
  String get circAvisosPaso1 =>
      '1. Instala la app ntfy (Google Play, F-Droid o App Store).';

  @override
  String get circAvisosPaso2 =>
      '2. Toca «Abrir en ntfy». En iPhone, o si no se abre, copia el tema y añádelo en ntfy con el botón + (servidor ntfy.sh).';

  @override
  String get circAvisosPaso3 =>
      '3. Toca «Enviar aviso de prueba» y comprueba que llega.';

  @override
  String get circAvisosPrivacidad =>
      'Qué ve ntfy.sh: un código al azar (tu tema) y la frase fija «NEW-ERA: hay un aviso. Abre la app.». Nunca nombres, horas, medicamentos ni respuestas. ntfy.sh guarda cada aviso 12 horas y lo entrega a través de Google o de Apple. Quien conozca el tema puede ver esos avisos: no lo compartas.';

  @override
  String get circAvisosComoSalen =>
      'Los avisos salen del móvil de la persona. En Android salen aunque la app esté cerrada; en iPhone, solo con la app abierta.';

  @override
  String circAvisosOtro(String nombre) {
    return '$nombre activa sus avisos desde su propio móvil, en Círculo.';
  }

  @override
  String get circAvisosSinClave =>
      'Este móvil no tiene la clave de la familia: aquí no hay avisos.';

  @override
  String get circSeleccionado => 'seleccionado';

  @override
  String get circAnadir => 'Añadir familiar';

  @override
  String get circAnadirDetalle => 'Nombre, papel y teléfono';

  @override
  String get circPonTuNombre => 'Pon tu nombre';

  @override
  String get circPonTuNombreDetalle => 'Este móvil aún se llama «Familiar»';

  @override
  String get circEsteMovil => 'Este móvil';

  @override
  String get circNuevoTitulo => 'Nuevo familiar';

  @override
  String get circEditarTitulo => 'Datos del familiar';

  @override
  String get circEditar => 'Editar nombre, papel y teléfono';

  @override
  String get circCampoNombre => 'Nombre';

  @override
  String get circCampoTelefono => 'Teléfono (opcional)';

  @override
  String get circTelefonoPie =>
      'Con el teléfono, el móvil de la persona puede llamarle desde un toque.';

  @override
  String get circPapelTitulo => 'Papel en la familia';

  @override
  String get circPapelHija => 'Hija';

  @override
  String get circPapelHijo => 'Hijo';

  @override
  String get circPapelMarido => 'Marido';

  @override
  String get circPapelMujer => 'Mujer';

  @override
  String get circPapelCuidadora => 'Cuidadora';

  @override
  String get circPapelCuidador => 'Cuidador';

  @override
  String get circPapelOtro => 'Otro familiar';

  @override
  String get circGuardar => 'Guardar';

  @override
  String get circErrorNombre => 'Escribe un nombre.';

  @override
  String get circErrorTelefono => 'El teléfono debe tener entre 6 y 15 cifras.';

  @override
  String get circErrorGuardar => 'No se pudo guardar. Vuelve a intentarlo.';

  @override
  String get circQuitar => 'Quitar del círculo';

  @override
  String circQuitarTitulo(String nombre) {
    return '¿Quitar a $nombre del círculo?';
  }

  @override
  String get circQuitarTexto =>
      'Dejará de salir en las listas, de recibir avisos y de aparecer para llamar. Quitarlo no le retira todavía la clave del círculo: si es necesario, empareja de nuevo a los móviles con una clave nueva (llegará más adelante).';

  @override
  String get circQuitarConfirmar => 'Quitar';

  @override
  String get circQuitarPropio => 'No puedes quitar el familiar de este móvil.';

  @override
  String get preguntaDecirloMasAdelante =>
      'Responder hablando llegará más adelante.';

  @override
  String get calCitasTitulo => 'Citas';

  @override
  String get calTurnosTitulo => 'Turnos de la familia';

  @override
  String get calAnadirCita => 'Añadir cita';

  @override
  String get calAnadirTurno => 'Añadir turno';

  @override
  String get calProximasCitas => 'Próximas citas';

  @override
  String get calSinProximasCitas => 'No hay citas próximas';

  @override
  String get calLeyendaCita => 'Cita';

  @override
  String get calLeyendaTurno => 'Turno';

  @override
  String calSemanticaCitas(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n citas',
      one: '1 cita',
    );
    return '$_temp0';
  }

  @override
  String calSemanticaTurnos(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n turnos',
      one: '1 turno',
    );
    return '$_temp0';
  }

  @override
  String get citaTipoMedico => 'Médico';

  @override
  String get citaTipoAnalisis => 'Análisis';

  @override
  String get citaTipoOtra => 'Otra';

  @override
  String citaAcompana(String nombre) {
    return 'Acompaña $nombre';
  }

  @override
  String turnoRango(String desde, String hasta) {
    return 'De $desde a $hasta';
  }

  @override
  String turnoRangoNoche(String desde, String hasta) {
    return 'De $desde a $hasta del día siguiente';
  }

  @override
  String get turnoCadaSemana => 'Cada semana';

  @override
  String turnoSigue(String hasta) {
    return 'Sigue del día anterior hasta las $hasta';
  }

  @override
  String get agendaCitasHoy => 'Citas de hoy';

  @override
  String get agendaCitasManana => 'Citas de mañana';

  @override
  String agendaEstaConElla(String nombre) {
    return 'Hoy está con ella: $nombre';
  }

  @override
  String agendaHasta(String hora) {
    return 'Hasta las $hora';
  }

  @override
  String get citaFormNueva => 'Nueva cita';

  @override
  String get citaFormEditar => 'Editar cita';

  @override
  String get turnoFormNuevo => 'Nuevo turno';

  @override
  String get turnoFormEditar => 'Editar turno';

  @override
  String get agVispera => 'Calendario';

  @override
  String get citaCampoTitulo => 'Título';

  @override
  String get citaCampoLugar => 'Lugar (opcional)';

  @override
  String get citaCampoNotas => 'Notas (opcional)';

  @override
  String get citaTipoTitulo => 'Tipo de cita';

  @override
  String get agFecha => 'Fecha';

  @override
  String get agHora => 'Hora';

  @override
  String get citaAcompanaTitulo => 'Quién la acompaña (opcional)';

  @override
  String get citaNadie => 'Nadie';

  @override
  String get citaErrorTitulo => 'Escribe un título.';

  @override
  String get agErrorGuardar => 'No se pudo guardar. Vuelve a intentarlo.';

  @override
  String get agGuardar => 'Guardar';

  @override
  String get agBorrarConfirmar => 'Borrar';

  @override
  String get citaBorrar => 'Borrar cita';

  @override
  String get citaBorrarTitulo => '¿Borrar esta cita?';

  @override
  String get citaBorrarTexto =>
      'Dejará de verse en el calendario de todos los móviles de la familia.';

  @override
  String get turnoQuien => 'Quién está con ella';

  @override
  String get turnoDia => 'Día';

  @override
  String get turnoPrimerDia => 'Primer día';

  @override
  String get turnoDesde => 'Desde';

  @override
  String get turnoHasta => 'Hasta';

  @override
  String get turnoRepetir => 'Repetir cada semana';

  @override
  String get turnoRepetirPie =>
      'Se guarda como una sola regla: el mismo día de cada semana desde el día elegido.';

  @override
  String get turnoNochePie => 'Acaba al día siguiente.';

  @override
  String get turnoCampoNota => 'Nota (opcional)';

  @override
  String get turnoSinFamiliares => 'Añade antes a un familiar en Círculo.';

  @override
  String get turnoErrorHoras =>
      'Elige una hora de fin distinta de la de inicio.';

  @override
  String get turnoBorrar => 'Borrar turno';

  @override
  String get turnoBorrarTitulo => '¿Borrar este turno?';

  @override
  String get turnoBorrarTexto =>
      'Dejará de verse en el calendario de todos los móviles de la familia. Si se repite cada semana, se borran todas las semanas.';

  @override
  String get alimHoy => 'Hoy';

  @override
  String get alimSemana => 'Semana';

  @override
  String get alimMomentoDesayuno => 'Desayuno';

  @override
  String get alimMomentoComida => 'Comida';

  @override
  String get alimMomentoMerienda => 'Merienda';

  @override
  String get alimMomentoCena => 'Cena';

  @override
  String get alimMomentoOtro => 'Otra comida';

  @override
  String get alimCuantoTodo => 'Todo';

  @override
  String get alimCuantoMitad => 'La mitad';

  @override
  String get alimCuantoPoco => 'Poco';

  @override
  String get alimCuantoNada => 'Nada';

  @override
  String get alimSinAnotar => 'Sin anotar';

  @override
  String alimFilaDetalle(String hora, String cuanto) {
    return '$hora · $cuanto';
  }

  @override
  String alimFilaConNota(String hora, String cuanto, String nota) {
    return '$hora · $cuanto · $nota';
  }

  @override
  String get alimAnotarComida => 'Anotar comida';

  @override
  String get alimComidasTitulo => 'Comidas';

  @override
  String get alimAguaTitulo => 'Agua';

  @override
  String alimVasosDeObjetivo(int n, int objetivo) {
    return '$n de $objetivo vasos';
  }

  @override
  String get alimSumarVaso => 'Sumar un vaso';

  @override
  String get alimRestarVaso => 'Quitar un vaso';

  @override
  String get alimObjetivo => 'Objetivo diario';

  @override
  String alimObjetivoValor(int n) {
    return '$n vasos';
  }

  @override
  String get alimObjetivoSubir => 'Subir el objetivo';

  @override
  String get alimObjetivoBajar => 'Bajar el objetivo';

  @override
  String get alimAguaPie =>
      'Es un contador de la familia: cada vaso lo apunta quien lo da. No es un consejo de salud.';

  @override
  String alimResumenFila(int comidas, int vasos) {
    return 'Comidas de hoy: $comidas de 4 · Vasos: $vasos';
  }

  @override
  String alimSemanaDetalle(int comidas, int vasos) {
    return 'Comidas $comidas de 4 · Vasos $vasos';
  }

  @override
  String alimCeldaComidas(int n) {
    return 'Comidas: $n de 4';
  }

  @override
  String alimCeldaVasos(int n) {
    return 'Vasos: $n';
  }

  @override
  String get alimFormNueva => 'Anotar comida';

  @override
  String get alimFormEditar => 'Editar comida';

  @override
  String get alimFormMomento => 'Cuál';

  @override
  String get alimFormCuanto => 'Cuánto comió';

  @override
  String get alimFormDia => 'Día';

  @override
  String get alimFormHora => 'Hora';

  @override
  String get alimFormNota => 'Nota (opcional)';

  @override
  String get alimFormFoto => 'Foto (opcional)';

  @override
  String get alimFormQuitarFoto => 'Quitar la foto';

  @override
  String alimFormAnotadaPor(String nombre) {
    return 'Anotada por $nombre';
  }

  @override
  String get alimBorrar => 'Borrar esta comida';

  @override
  String get alimBorrarTitulo => '¿Borrar esta comida?';

  @override
  String get alimBorrarTexto =>
      'Dejará de verse en todos los móviles de la familia.';

  @override
  String get alimSemanticaFoto => 'Foto de la comida';

  @override
  String get consVispera => 'Con el médico';

  @override
  String get consNuevaCita => 'Nueva cita';

  @override
  String get consProximas => 'Próximas';

  @override
  String get consPasadas => 'Pasadas';

  @override
  String get consSinCitas =>
      'Aún no hay citas. Crea una para preparar la consulta.';

  @override
  String get consSinProximas => 'No hay citas próximas.';

  @override
  String consPreguntasN(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n preguntas',
      one: '1 pregunta',
    );
    return '$_temp0';
  }

  @override
  String get consHayGrabacion => 'Hay grabación';

  @override
  String get consEditarCita => 'Editar la cita';

  @override
  String get consCitaNoExiste => 'Esta cita ya no existe.';

  @override
  String consVisperaFicha(String fecha, String hora) {
    return '$fecha · $hora';
  }

  @override
  String get consErrorGuardar => 'No se pudo guardar. Vuelve a intentarlo.';

  @override
  String get consPreguntasTitulo => 'Preguntas para llevar';

  @override
  String get consPreguntaCampo => 'Escribe una pregunta';

  @override
  String get consPreguntaAnadir => 'Añadir pregunta';

  @override
  String consPreguntaPor(String nombre) {
    return 'Apuntada por $nombre';
  }

  @override
  String get consPreguntaMarcar => 'Marcar como preguntada';

  @override
  String get consPreguntaDesmarcar => 'Marcar como sin preguntar';

  @override
  String get consPreguntaPreguntada => 'Preguntada';

  @override
  String get consPreguntaEditar => 'Editar la pregunta';

  @override
  String get consPreguntaBorrar => 'Borrar la pregunta';

  @override
  String get consPreguntaBorrarTitulo => '¿Borrar esta pregunta?';

  @override
  String get consPreguntaBorrarTexto =>
      'Dejará de verse en todos los móviles de la familia.';

  @override
  String get consSinPreguntas => 'Todavía no hay preguntas.';

  @override
  String get consGuardar => 'Guardar';

  @override
  String get consBorrarConfirmar => 'Borrar';

  @override
  String get consDesdeTitulo => 'Qué ha pasado desde la última consulta';

  @override
  String consDesdeRangoCita(String desde, String hasta) {
    return 'Desde la cita anterior ($desde) hasta $hasta';
  }

  @override
  String consDesdeRangoDias(int dias, String desde, String hasta) {
    return 'Los últimos $dias días, del $desde al $hasta';
  }

  @override
  String get consDesdeCargando => 'Calculando…';

  @override
  String get consTomasConfirmadas => 'Tomas confirmadas';

  @override
  String consTomasDe(int n, int total) {
    return '$n de $total';
  }

  @override
  String get consTomasSinConfirmar => 'Tomas sin confirmar';

  @override
  String get consRondasContestadas => 'Rondas contestadas';

  @override
  String get consRondasSinRespuesta => 'Rondas sin respuesta';

  @override
  String get consVecesMal => 'Veces que dijo «mal»';

  @override
  String get consVecesDolor => 'Veces con dolor («poco» o «mucho»)';

  @override
  String get consComidasAnotadas => 'Comidas anotadas';

  @override
  String get consDesdePie =>
      'Cifras tal cual de lo que ya está anotado en la app. Sin interpretar.';

  @override
  String get consNotasTitulo => 'Notas de la consulta';

  @override
  String get consNotaCampo => 'Lo que ha dicho el médico';

  @override
  String get consNotaAnadir => 'Añadir nota';

  @override
  String consNotaDe(String nombre, String cuando) {
    return '$nombre · $cuando';
  }

  @override
  String get consNotaEditar => 'Editar la nota';

  @override
  String get consNotaBorrar => 'Borrar la nota';

  @override
  String get consNotaBorrarTitulo => '¿Borrar esta nota?';

  @override
  String get consNotaBorrarTexto =>
      'Dejará de verse en todos los móviles de la familia.';

  @override
  String get consSinNotas => 'Todavía no hay notas.';

  @override
  String get consGrabTitulo => 'Grabación';

  @override
  String get consGrabar => 'Grabar la consulta';

  @override
  String get consGrabAvisoTitulo => 'Pide permiso al médico antes de grabar';

  @override
  String get consGrabAvisoTexto =>
      'Antes de grabar, pídele permiso al médico y a quien esté en la consulta. Si no te lo dan, no grabes y apunta las notas a mano.';

  @override
  String get consGrabPermiso => 'Tengo su permiso';

  @override
  String get consGrabEmpezar => 'Empezar a grabar';

  @override
  String consGrabando(String tiempo) {
    return 'Grabando · $tiempo';
  }

  @override
  String get consGrabParar => 'Parar y guardar';

  @override
  String get consGrabLimite => 'Se para sola a los 60 minutos.';

  @override
  String get consGrabLocal =>
      'El audio se queda solo en este móvil, en la carpeta de consultas. No viaja a los demás móviles porque no cabe en el cartero: los demás solo ven que hay una grabación y en qué móvil está.';

  @override
  String consGrabHay(String duracion) {
    return 'Hay una grabación de $duracion';
  }

  @override
  String get consGrabEscuchar => 'Escuchar';

  @override
  String get consGrabParaEscucha => 'Parar';

  @override
  String get consGrabBorrar => 'Borrar la grabación';

  @override
  String get consGrabBorrarTitulo => '¿Borrar la grabación?';

  @override
  String get consGrabBorrarTexto =>
      'Se borra el audio de este móvil y la marca de los demás. No se puede recuperar.';

  @override
  String consGrabEnMovil(String nombre) {
    return 'Hay una grabación en el móvil de $nombre';
  }

  @override
  String get consGrabSinMic =>
      'No se puede usar el micrófono. Revisa el permiso del móvil.';

  @override
  String get consGrabError => 'No se pudo guardar la grabación.';

  @override
  String get consGrabNoEsta => 'La grabación ya no está en este móvil.';

  @override
  String get consGrabSalir => 'Para la grabación antes de salir.';

  @override
  String get consAlguien => 'alguien de la familia';

  @override
  String get consCompartir => 'Compartir resumen';

  @override
  String get consResumenDialogo => 'Resumen para la familia';

  @override
  String get consResumenPie =>
      'Se queda en este móvil: lo copias y lo pegas donde quieras.';

  @override
  String get consCopiar => 'Copiar';

  @override
  String get consCopiado => 'Resumen copiado';

  @override
  String get consCerrar => 'Cerrar';

  @override
  String consResumenTitulo(String titulo) {
    return 'Consulta: $titulo';
  }

  @override
  String consResumenFecha(String fecha, String hora) {
    return '$fecha a las $hora';
  }

  @override
  String get consResumenPreguntas => 'Preguntas para llevar:';

  @override
  String get consResumenSinPreguntas => 'Sin preguntas apuntadas.';

  @override
  String consResumenPreguntada(String texto) {
    return '• $texto (preguntada)';
  }

  @override
  String consResumenPendiente(String texto) {
    return '• $texto';
  }

  @override
  String get consResumenNotas => 'Notas de la consulta:';

  @override
  String get consResumenSinNotas => 'Sin notas.';

  @override
  String consResumenNota(String texto, String nombre) {
    return '• $texto ($nombre)';
  }

  @override
  String get semaforoFueraZona => 'Fuera de la zona segura';

  @override
  String get envioMotivoFueraZona => 'Salió de la zona segura';

  @override
  String get envioMotivoBateriaReloj => 'Al reloj le queda poca batería';

  @override
  String get ubicHoyApagada => 'Ubicación apagada';

  @override
  String get ubicHoyApagadaSub => 'Toca para ver cómo encenderla';

  @override
  String get ubicHoyEnCasa => 'En casa';

  @override
  String ubicHoyFuera(String hora) {
    return 'Fuera de casa desde las $hora';
  }

  @override
  String ubicHoySinPosicion(String hora) {
    return 'Sin posición desde las $hora';
  }

  @override
  String ubicHoySinPosicionDia(String fecha, String hora) {
    return 'Sin posición desde el $fecha, $hora';
  }

  @override
  String get ubicHoySinNinguna => 'Sin posición todavía';

  @override
  String get ubicHoySinZona => 'Sin zona segura';

  @override
  String get ubicHoySinZonaSub => 'Elige su casa en Ubicación';

  @override
  String get ubicHoyComprobando => 'Comprobando su posición';

  @override
  String ubicHoyUltima(String hora) {
    return 'Última posición a las $hora';
  }

  @override
  String get ubicTitulo => 'Ubicación';

  @override
  String ubicVispera(String alias) {
    return 'El móvil de $alias';
  }

  @override
  String get ubicAhora => 'Ahora';

  @override
  String get ubicUltimaPosicion => 'Última posición';

  @override
  String ubicPrecision(String hora, int metros) {
    return 'A las $hora · ± $metros m';
  }

  @override
  String ubicBateria(int n) {
    return 'Batería del móvil: $n %';
  }

  @override
  String get ubicAbrirMapas => 'Abrir en mapas';

  @override
  String get ubicMapasPie =>
      'Se abre la app de mapas de este móvil con la posición. NEW-ERA no carga mapas de ningún servidor.';

  @override
  String get ubicLecturasHoy => 'Posiciones de hoy';

  @override
  String get ubicSinLecturasHoy => 'Hoy aún no hay posiciones.';

  @override
  String ubicLecturaDetalle(int metros, String origen) {
    return '± $metros m · $origen';
  }

  @override
  String get ubicLecturaDentro => 'En casa';

  @override
  String ubicLecturaFuera(int metros) {
    return 'A $metros m';
  }

  @override
  String get ubicOrigenApp => 'con la app abierta';

  @override
  String get ubicOrigenFondo => 'con la app cerrada';

  @override
  String get ubicOrigenAlarma => 'al sonar una alarma';

  @override
  String get ubicOrigenAyuda => 'al pedir ayuda';

  @override
  String get ubicOrigenBusqueda => 'búsqueda';

  @override
  String get ubicZonaTitulo => 'Zona segura';

  @override
  String get ubicZonaCasa => 'Casa';

  @override
  String ubicZonaRadio(int metros) {
    return 'Radio de $metros m';
  }

  @override
  String get ubicZonaSinElegir => 'Sin elegir';

  @override
  String get ubicUsarComoCasa =>
      'Usar la posición actual de su móvil como casa';

  @override
  String get ubicUsarSinPosicion => 'Aún no hay ninguna posición de su móvil.';

  @override
  String get ubicRadioTitulo => 'Radio';

  @override
  String ubicRadioMetros(int metros) {
    return '$metros m';
  }

  @override
  String get ubicZonaPie =>
      'Si sale de la zona, se avisa a todo el círculo. Para no avisar por una lectura mala hacen falta dos posiciones seguidas fuera, o una muy precisa claramente fuera.';

  @override
  String get ubicPermisoSiempre =>
      'Su móvil la manda también con la app cerrada.';

  @override
  String get ubicPermisoAbierta => 'Su móvil solo la manda con la app abierta.';

  @override
  String get ubicPerdidaTitulo => 'Si no la encontráis';

  @override
  String get ubicBuscar => 'Buscarla ahora';

  @override
  String get ubicBuscarSub =>
      'Su móvil manda su posición cada minuto durante 30 minutos.';

  @override
  String ubicBuscando(String hora) {
    return 'Buscando hasta las $hora';
  }

  @override
  String get ubicPararBusqueda => 'Parar la búsqueda';

  @override
  String get ubicBuscarPie =>
      'Su móvil recibe la petición al sincronizar: al momento si tiene la app abierta; con la app cerrada (Android), en su siguiente revisión.';

  @override
  String get ubicVerFicha => 'Ver la ficha para emergencias';

  @override
  String get ubicFichaTitulo => 'Ficha para emergencias';

  @override
  String get ubicFichaNombre => 'Nombre';

  @override
  String get ubicFichaMedicacion => 'Medicación';

  @override
  String get ubicFichaSinMedicacion => 'Sin medicación anotada';

  @override
  String get ubicFichaPosicion => 'Última posición';

  @override
  String ubicFichaPosicionValor(
    String hora,
    String lat,
    String lon,
    int metros,
  ) {
    return '$hora · $lat, $lon (± $metros m)';
  }

  @override
  String get ubicFichaSinPosicion => 'Sin posición';

  @override
  String get ubicLlamar112 => 'Llamar al 112';

  @override
  String get ubicLlamar112Titulo => '¿Llamar al 112?';

  @override
  String get ubicLlamar112Texto =>
      'Se abrirá el teléfono de este móvil para llamar a emergencias. Ten a mano la ficha.';

  @override
  String get ubicLlamar112Si => 'Llamar';

  @override
  String get ubicApagar => 'Apagar la ubicación';

  @override
  String get ubicApagarTitulo => '¿Apagar la ubicación?';

  @override
  String ubicApagarTexto(String alias) {
    return 'El móvil de $alias dejará de mandar su posición y cada móvil del círculo borrará las que tenga guardadas.';
  }

  @override
  String get ubicApagarSi => 'Apagar';

  @override
  String ubicApagadaExplica(String alias) {
    return 'La ubicación está apagada. Al encenderla, el móvil de $alias manda su posición al círculo, cifrada, para saber si está en casa y avisar si sale.';
  }

  @override
  String get ubicEncender => 'Encender la ubicación';

  @override
  String get ubicConsTitulo => 'Permiso de ubicación';

  @override
  String get ubicConsVispera => 'Antes de encenderla';

  @override
  String ubicConsEncabezado(String alias) {
    return 'Ubicación del móvil de $alias';
  }

  @override
  String get ubicConsQue =>
      'Qué se recoge: la posición de su móvil (latitud, longitud y precisión) y su batería. Con la app abierta, cada 5 minutos; en Android con la app cerrada, en las revisiones de las tomas y las rondas; al sonar una alarma; al pedir ayuda; y, si la buscáis, cada minuto durante 30 minutos. Sin GPS continuo.';

  @override
  String ubicConsPara(String alias) {
    return 'Para qué: saber si $alias está en casa, avisar a todo el círculo si sale de la zona segura y ayudar a encontrarla.';
  }

  @override
  String get ubicConsQuien =>
      'Quién lo ve: solo los móviles de este círculo. Viaja cifrado por el cartero; el servidor no puede leerlo y los avisos de ntfy no llevan la posición.';

  @override
  String get ubicConsCuanto =>
      'Cuánto se guarda: 7 días en cada móvil. Después se borra.';

  @override
  String get ubicConsMapa =>
      'Mapas: la app no carga mapas. «Abrir en mapas» pasa la posición a la app de mapas de tu móvil, solo cuando la tocas.';

  @override
  String get ubicConsApagar =>
      'Cómo se apaga: en Ubicación, «Apagar la ubicación». Su móvil deja de mandarla y cada móvil borra las que tenga.';

  @override
  String ubicConsPermiso(String alias) {
    return 'Permiso del móvil: la próxima vez que se abra la app en el móvil de $alias, pedirá el permiso de ubicación. En Android, para mandarla con la app cerrada hay que elegir «Permitir todo el tiempo».';
  }

  @override
  String ubicConsGuardar(String nombre) {
    return 'Se guarda este texto con el nombre de $nombre y la fecha.';
  }

  @override
  String ubicConsAcepto(String nombre) {
    return 'Acepto, soy $nombre';
  }

  @override
  String get ubicConsAhoraNo => 'Ahora no';

  @override
  String ubicApagadaPor(String nombre) {
    return '$nombre apagó la ubicación.';
  }

  @override
  String fixResumenFueraZona(String alias) {
    return '$alias: fuera de la zona segura';
  }

  @override
  String get mapaDescargarFila => 'Descargar el mapa de tu zona';

  @override
  String get mapaDescargarSub =>
      'Una vez, y queda en este móvil. Al usarlo no se pide nada a ningún servidor.';

  @override
  String get mapaTitulo => 'Mapa de tu zona';

  @override
  String get mapaVispera => 'Ubicación';

  @override
  String get mapaExplica =>
      'Elige tu comunidad. El mapa se descarga una sola vez y se guarda en este móvil; al moverlo o ampliarlo no se conecta a nada, así ningún servidor ve por dónde se mueve. La lista es la de todas las comunidades: no dice dónde vivís.';

  @override
  String get mapaWeb =>
      'En la web no se guarda el mapa. Descárgalo desde la app del móvil.';

  @override
  String get mapaEnEsteMovil => 'En este móvil';

  @override
  String mapaInstaladoSub(String tamano) {
    return '$tamano · guardado en este móvil';
  }

  @override
  String get mapaBorrar => 'Borrar el mapa';

  @override
  String get mapaBorrarTitulo => '¿Borrar el mapa?';

  @override
  String get mapaBorrarTexto =>
      'Se borra el mapa de este móvil. Podéis volver a descargarlo cuando queráis.';

  @override
  String get mapaBorrarSi => 'Borrar';

  @override
  String get mapaComunidades => 'Comunidades';

  @override
  String get mapaComunidadesPie =>
      'Mapas con datos de OpenStreetMap. Al elegir otra comunidad se sustituye la que haya.';

  @override
  String get mapaCargando => 'Cargando la lista…';

  @override
  String get mapaReintentar => 'Volver a intentarlo';

  @override
  String get mapaErrorRed =>
      'No se ha podido descargar. Comprueba la conexión y vuelve a intentarlo: seguirá donde se quedó.';

  @override
  String get mapaErrorHuella =>
      'El archivo descargado no coincide con el publicado y se ha borrado. Vuelve a intentarlo.';

  @override
  String get mapaErrorIndice => 'La lista de mapas no se ha podido leer.';

  @override
  String mapaAMedias(String tamano, int porcentaje) {
    return '$tamano · descargado $porcentaje %, toca para seguir';
  }

  @override
  String mapaDescargando(int porcentaje) {
    return 'Descargando… $porcentaje %';
  }

  @override
  String get mapaComprobando => 'Comprobando el archivo…';

  @override
  String get mapaPausar => 'Pausar';

  @override
  String get mapaActual => 'Este es el mapa guardado';

  @override
  String mapaMegas(String n) {
    return '$n MB';
  }

  @override
  String mapaFilaInstalado(String nombre) {
    return 'Mapa: $nombre';
  }

  @override
  String get mapaFilaInstaladoSub => 'Cambiar o borrar el mapa';

  @override
  String get mapaRastroTitulo => 'Recorrido en el mapa';

  @override
  String get mapaRastro6h => 'Últimas 6 h';

  @override
  String get mapaRastroHoy => 'Todo hoy';

  @override
  String get mapaCentrarElla => 'Centrar en su última posición';

  @override
  String get mapaCentrarCasa => 'Centrar en casa';

  @override
  String get mapaAtribucion => '© OpenStreetMap';

  @override
  String get mapaAtribucionSemantica =>
      'Datos del mapa © colaboradores de OpenStreetMap. Abre la licencia.';

  @override
  String get mapaEtiqueta =>
      'Mapa con su última posición, la zona de casa y el recorrido';

  @override
  String get mapaPie => 'Mantén pulsado en el mapa para poner ahí la casa.';

  @override
  String get mapaFijarCasaTitulo => '¿Poner aquí la casa?';

  @override
  String get mapaFijarCasaTexto =>
      'El centro de la zona segura pasa a este punto del mapa, con el mismo radio.';

  @override
  String get mapaFijarCasaSi => 'Poner aquí';

  @override
  String get mapaNoAbre =>
      'No se ha podido abrir el mapa guardado. Bórralo y vuelve a descargarlo.';

  @override
  String get mapaFuera => 'Su última posición está fuera del mapa guardado.';
}
