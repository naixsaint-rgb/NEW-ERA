import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('es')];

  /// No description provided for @appTitulo.
  ///
  /// In es, this message translates to:
  /// **'NEW-ERA'**
  String get appTitulo;

  /// No description provided for @avisoDemo.
  ///
  /// In es, this message translates to:
  /// **'Demo con datos de ejemplo, sin cifrar.'**
  String get avisoDemo;

  /// No description provided for @cambiarPerfil.
  ///
  /// In es, this message translates to:
  /// **'Cambiar perfil'**
  String get cambiarPerfil;

  /// No description provided for @cambiarPerfilAyuda.
  ///
  /// In es, this message translates to:
  /// **'Vuelve a elegir de quién es este móvil.'**
  String get cambiarPerfilAyuda;

  /// No description provided for @perfilTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿De quién es este móvil?'**
  String get perfilTitulo;

  /// No description provided for @perfilAyuda.
  ///
  /// In es, this message translates to:
  /// **'Se puede cambiar más tarde desde Ajustes.'**
  String get perfilAyuda;

  /// No description provided for @perfilPersona.
  ///
  /// In es, this message translates to:
  /// **'De la persona'**
  String get perfilPersona;

  /// No description provided for @perfilFamilia.
  ///
  /// In es, this message translates to:
  /// **'De un familiar o cuidador'**
  String get perfilFamilia;

  /// No description provided for @errorGenerico.
  ///
  /// In es, this message translates to:
  /// **'Algo ha ido mal. Inténtalo otra vez.'**
  String get errorGenerico;

  /// No description provided for @alguien.
  ///
  /// In es, this message translates to:
  /// **'alguien'**
  String get alguien;

  /// No description provided for @cancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @noConsta.
  ///
  /// In es, this message translates to:
  /// **'No consta'**
  String get noConsta;

  /// No description provided for @campoObligatorio.
  ///
  /// In es, this message translates to:
  /// **'Este campo es obligatorio'**
  String get campoObligatorio;

  /// No description provided for @pestanaHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get pestanaHoy;

  /// No description provided for @pestanaMedicacion.
  ///
  /// In es, this message translates to:
  /// **'Medicación'**
  String get pestanaMedicacion;

  /// No description provided for @pestanaCalendario.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get pestanaCalendario;

  /// No description provided for @pestanaConsultas.
  ///
  /// In es, this message translates to:
  /// **'Consultas'**
  String get pestanaConsultas;

  /// No description provided for @pestanaAlarmas.
  ///
  /// In es, this message translates to:
  /// **'Alarmas'**
  String get pestanaAlarmas;

  /// No description provided for @pestanaVoces.
  ///
  /// In es, this message translates to:
  /// **'Voces'**
  String get pestanaVoces;

  /// No description provided for @pestanaAlimentacion.
  ///
  /// In es, this message translates to:
  /// **'Alimentación'**
  String get pestanaAlimentacion;

  /// No description provided for @pestanaIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas y tablas'**
  String get pestanaIdeas;

  /// No description provided for @pestanaCirculo.
  ///
  /// In es, this message translates to:
  /// **'Círculo'**
  String get pestanaCirculo;

  /// No description provided for @pestanaAjustes.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get pestanaAjustes;

  /// No description provided for @pestanaMas.
  ///
  /// In es, this message translates to:
  /// **'Más'**
  String get pestanaMas;

  /// No description provided for @pestanaResumen.
  ///
  /// In es, this message translates to:
  /// **'Resumen'**
  String get pestanaResumen;

  /// No description provided for @botonMasAyuda.
  ///
  /// In es, this message translates to:
  /// **'Ideas y tablas, consultas, alarmas, voces, círculo y ajustes'**
  String get botonMasAyuda;

  /// No description provided for @volver.
  ///
  /// In es, this message translates to:
  /// **'Volver'**
  String get volver;

  /// No description provided for @aspecto.
  ///
  /// In es, this message translates to:
  /// **'Aspecto'**
  String get aspecto;

  /// No description provided for @aspectoAutomatico.
  ///
  /// In es, this message translates to:
  /// **'Automático'**
  String get aspectoAutomatico;

  /// No description provided for @aspectoClaro.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get aspectoClaro;

  /// No description provided for @aspectoOscuro.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get aspectoOscuro;

  /// No description provided for @aspectoHoras.
  ///
  /// In es, this message translates to:
  /// **'Noche (22–⁠08)'**
  String get aspectoHoras;

  /// No description provided for @aspectoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Automático sigue al móvil. Noche: oscuro de 22:00 a 08:00.'**
  String get aspectoAyuda;

  /// No description provided for @misPastillas.
  ///
  /// In es, this message translates to:
  /// **'Mis pastillas'**
  String get misPastillas;

  /// No description provided for @preguntaModoPrueba.
  ///
  /// In es, this message translates to:
  /// **'Modo prueba: no se guarda nada.'**
  String get preguntaModoPrueba;

  /// No description provided for @llegaEnSemana.
  ///
  /// In es, this message translates to:
  /// **'Llega en la semana {n}'**
  String llegaEnSemana(int n);

  /// No description provided for @controlHorasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Control por horas'**
  String get controlHorasTitulo;

  /// No description provided for @verControlHoras.
  ///
  /// In es, this message translates to:
  /// **'Ver el control por horas'**
  String get verControlHoras;

  /// No description provided for @alarmasAvisoToma.
  ///
  /// In es, this message translates to:
  /// **'Toma sin confirmar a los {minutos} min'**
  String alarmasAvisoToma(int minutos);

  /// No description provided for @alarmasAvisoRonda.
  ///
  /// In es, this message translates to:
  /// **'Ronda sin respuesta a los {minutos} min'**
  String alarmasAvisoRonda(int minutos);

  /// No description provided for @alarmasPieOrden.
  ///
  /// In es, this message translates to:
  /// **'El orden de aviso es el de Círculo: el puesto 1 recibe el primer aviso de una toma y el puesto 2, el segundo. El resto de avisos van a todos.'**
  String get alarmasPieOrden;

  /// No description provided for @alarmasCambiarOrden.
  ///
  /// In es, this message translates to:
  /// **'Cambiar el orden en Círculo'**
  String get alarmasCambiarOrden;

  /// No description provided for @alarmasUltimosAvisos.
  ///
  /// In es, this message translates to:
  /// **'Últimos avisos enviados'**
  String get alarmasUltimosAvisos;

  /// No description provided for @alarmasUltimosPie.
  ///
  /// In es, this message translates to:
  /// **'De los últimos 7 días, del más reciente al más antiguo.'**
  String get alarmasUltimosPie;

  /// No description provided for @alarmasSinAvisos.
  ///
  /// In es, this message translates to:
  /// **'No se ha enviado ningún aviso en los últimos 7 días.'**
  String get alarmasSinAvisos;

  /// No description provided for @parteManana.
  ///
  /// In es, this message translates to:
  /// **'Por la mañana'**
  String get parteManana;

  /// No description provided for @parteTarde.
  ///
  /// In es, this message translates to:
  /// **'Por la tarde'**
  String get parteTarde;

  /// No description provided for @parteNoche.
  ///
  /// In es, this message translates to:
  /// **'Por la noche'**
  String get parteNoche;

  /// No description provided for @loSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Lo siguiente'**
  String get loSiguiente;

  /// No description provided for @noHayMasPastillas.
  ///
  /// In es, this message translates to:
  /// **'Ahora no hay más pastillas.'**
  String get noHayMasPastillas;

  /// No description provided for @aLasHoraPastilla.
  ///
  /// In es, this message translates to:
  /// **'A las {hora}, {nombre}'**
  String aLasHoraPastilla(String hora, String nombre);

  /// No description provided for @esLaHora.
  ///
  /// In es, this message translates to:
  /// **'Es la hora: {nombre}'**
  String esLaHora(String nombre);

  /// No description provided for @miGente.
  ///
  /// In es, this message translates to:
  /// **'Mi gente'**
  String get miGente;

  /// No description provided for @llamarA.
  ///
  /// In es, this message translates to:
  /// **'Llamar a {nombre}'**
  String llamarA(String nombre);

  /// No description provided for @necesitoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Necesito ayuda'**
  String get necesitoAyuda;

  /// No description provided for @ayudaLlamando.
  ///
  /// In es, this message translates to:
  /// **'Estoy llamando a {nombre}.'**
  String ayudaLlamando(String nombre);

  /// No description provided for @ayudaAvisada.
  ///
  /// In es, this message translates to:
  /// **'He anotado que necesitas ayuda.'**
  String get ayudaAvisada;

  /// No description provided for @mensajeDeLaFamilia.
  ///
  /// In es, this message translates to:
  /// **'Mensaje de la familia'**
  String get mensajeDeLaFamilia;

  /// No description provided for @yaMeLaHeTomado.
  ///
  /// In es, this message translates to:
  /// **'YA ME LA HE TOMADO'**
  String get yaMeLaHeTomado;

  /// No description provided for @compartimentoEs.
  ///
  /// In es, this message translates to:
  /// **'Compartimento: {compartimento}'**
  String compartimentoEs(String compartimento);

  /// No description provided for @ensenaLaPastilla.
  ///
  /// In es, this message translates to:
  /// **'Enséñame la pastilla y tómatela delante del móvil'**
  String get ensenaLaPastilla;

  /// No description provided for @cuentaAtras.
  ///
  /// In es, this message translates to:
  /// **'Quedan {n} segundos'**
  String cuentaAtras(int n);

  /// No description provided for @muyBien.
  ///
  /// In es, this message translates to:
  /// **'Muy bien'**
  String get muyBien;

  /// No description provided for @yaEstaTomada.
  ///
  /// In es, this message translates to:
  /// **'Ya está tomada'**
  String get yaEstaTomada;

  /// No description provided for @volverAlInicio.
  ///
  /// In es, this message translates to:
  /// **'Volver al inicio'**
  String get volverAlInicio;

  /// No description provided for @tomaNoEncontrada.
  ///
  /// In es, this message translates to:
  /// **'No encuentro esta toma.'**
  String get tomaNoEncontrada;

  /// No description provided for @semanticaFotoPastilla.
  ///
  /// In es, this message translates to:
  /// **'Foto de la pastilla: {nombre}'**
  String semanticaFotoPastilla(String nombre);

  /// No description provided for @camaraDemo.
  ///
  /// In es, this message translates to:
  /// **'Demo: aquí se vería la cámara frontal'**
  String get camaraDemo;

  /// No description provided for @estadoPrevista.
  ///
  /// In es, this message translates to:
  /// **'Prevista'**
  String get estadoPrevista;

  /// No description provided for @estadoConfirmada.
  ///
  /// In es, this message translates to:
  /// **'Confirmada'**
  String get estadoConfirmada;

  /// No description provided for @estadoConfirmadaSinVideo.
  ///
  /// In es, this message translates to:
  /// **'Confirmada sin vídeo'**
  String get estadoConfirmadaSinVideo;

  /// No description provided for @estadoNoConfirmada.
  ///
  /// In es, this message translates to:
  /// **'No confirmada'**
  String get estadoNoConfirmada;

  /// No description provided for @estadoCerradaPorFamiliar.
  ///
  /// In es, this message translates to:
  /// **'Cerrada por un familiar'**
  String get estadoCerradaPorFamiliar;

  /// No description provided for @semanticaEstadoToma.
  ///
  /// In es, this message translates to:
  /// **'Estado de la toma: {estado}'**
  String semanticaEstadoToma(String estado);

  /// No description provided for @semaforoRojo.
  ///
  /// In es, this message translates to:
  /// **'Hoy hay una toma sin confirmar'**
  String get semaforoRojo;

  /// No description provided for @semaforoNaranja.
  ///
  /// In es, this message translates to:
  /// **'Hay una toma confirmada sin vídeo'**
  String get semaforoNaranja;

  /// No description provided for @semaforoVerde.
  ///
  /// In es, this message translates to:
  /// **'Todo en orden por ahora'**
  String get semaforoVerde;

  /// No description provided for @semanticaSemaforo.
  ///
  /// In es, this message translates to:
  /// **'Semáforo del día: {texto}'**
  String semanticaSemaforo(String texto);

  /// No description provided for @ultimaToma.
  ///
  /// In es, this message translates to:
  /// **'Última toma'**
  String get ultimaToma;

  /// No description provided for @tomasDeHoy.
  ///
  /// In es, this message translates to:
  /// **'Tomas de hoy'**
  String get tomasDeHoy;

  /// No description provided for @sinTomasHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy no hay tomas previstas.'**
  String get sinTomasHoy;

  /// No description provided for @confirmadaPorDesde.
  ///
  /// In es, this message translates to:
  /// **'Confirmada por {quien}, {como}'**
  String confirmadaPorDesde(String quien, String como);

  /// No description provided for @origenMovil.
  ///
  /// In es, this message translates to:
  /// **'desde el móvil'**
  String get origenMovil;

  /// No description provided for @origenReloj.
  ///
  /// In es, this message translates to:
  /// **'desde el reloj'**
  String get origenReloj;

  /// No description provided for @origenFamiliar.
  ///
  /// In es, this message translates to:
  /// **'por un familiar'**
  String get origenFamiliar;

  /// No description provided for @cerradaPor.
  ///
  /// In es, this message translates to:
  /// **'Cerrada por {nombre}'**
  String cerradaPor(String nombre);

  /// No description provided for @sinConfirmarAun.
  ///
  /// In es, this message translates to:
  /// **'Sin confirmar'**
  String get sinConfirmarAun;

  /// No description provided for @reservadaUbicacion.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get reservadaUbicacion;

  /// No description provided for @anadirMedicamento.
  ///
  /// In es, this message translates to:
  /// **'Añadir medicamento'**
  String get anadirMedicamento;

  /// No description provided for @probarPantallaToma.
  ///
  /// In es, this message translates to:
  /// **'Probar pantalla de toma'**
  String get probarPantallaToma;

  /// No description provided for @medicamentos.
  ///
  /// In es, this message translates to:
  /// **'Medicamentos'**
  String get medicamentos;

  /// No description provided for @sinMedicamentos.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay medicamentos.'**
  String get sinMedicamentos;

  /// No description provided for @resumenPauta.
  ///
  /// In es, this message translates to:
  /// **'{horas} · {dosis}'**
  String resumenPauta(String horas, String dosis);

  /// No description provided for @pautaSuspendida.
  ///
  /// In es, this message translates to:
  /// **'Pauta suspendida'**
  String get pautaSuspendida;

  /// No description provided for @altaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo medicamento'**
  String get altaTitulo;

  /// No description provided for @nombreMedicamento.
  ///
  /// In es, this message translates to:
  /// **'Nombre del medicamento'**
  String get nombreMedicamento;

  /// No description provided for @nombreParaPersona.
  ///
  /// In es, this message translates to:
  /// **'Nombre para la persona'**
  String get nombreParaPersona;

  /// No description provided for @nombreParaPersonaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Como lo va a leer ella o él, por ejemplo: pastilla blanca pequeña'**
  String get nombreParaPersonaAyuda;

  /// No description provided for @formaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Forma'**
  String get formaTitulo;

  /// No description provided for @formaRedonda.
  ///
  /// In es, this message translates to:
  /// **'Redonda'**
  String get formaRedonda;

  /// No description provided for @formaOvalada.
  ///
  /// In es, this message translates to:
  /// **'Ovalada'**
  String get formaOvalada;

  /// No description provided for @formaCapsula.
  ///
  /// In es, this message translates to:
  /// **'Cápsula'**
  String get formaCapsula;

  /// No description provided for @formaOtra.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get formaOtra;

  /// No description provided for @colorTitulo.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get colorTitulo;

  /// No description provided for @colorBlanco.
  ///
  /// In es, this message translates to:
  /// **'Blanco'**
  String get colorBlanco;

  /// No description provided for @colorAmarillo.
  ///
  /// In es, this message translates to:
  /// **'Amarillo'**
  String get colorAmarillo;

  /// No description provided for @colorRojo.
  ///
  /// In es, this message translates to:
  /// **'Rojo'**
  String get colorRojo;

  /// No description provided for @colorRosa.
  ///
  /// In es, this message translates to:
  /// **'Rosa'**
  String get colorRosa;

  /// No description provided for @colorNaranja.
  ///
  /// In es, this message translates to:
  /// **'Naranja'**
  String get colorNaranja;

  /// No description provided for @colorVerde.
  ///
  /// In es, this message translates to:
  /// **'Verde'**
  String get colorVerde;

  /// No description provided for @colorAzul.
  ///
  /// In es, this message translates to:
  /// **'Azul'**
  String get colorAzul;

  /// No description provided for @colorMarron.
  ///
  /// In es, this message translates to:
  /// **'Marrón'**
  String get colorMarron;

  /// No description provided for @fotoCaja.
  ///
  /// In es, this message translates to:
  /// **'Foto de la caja'**
  String get fotoCaja;

  /// No description provided for @fotoPastilla.
  ///
  /// In es, this message translates to:
  /// **'Foto de la pastilla'**
  String get fotoPastilla;

  /// No description provided for @hacerFoto.
  ///
  /// In es, this message translates to:
  /// **'Hacer foto'**
  String get hacerFoto;

  /// No description provided for @elegirDeLaGaleria.
  ///
  /// In es, this message translates to:
  /// **'Elegir de la galería'**
  String get elegirDeLaGaleria;

  /// No description provided for @pautaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Pauta'**
  String get pautaTitulo;

  /// No description provided for @horasDeToma.
  ///
  /// In es, this message translates to:
  /// **'Horas de la toma (24 h)'**
  String get horasDeToma;

  /// No description provided for @anadirHora.
  ///
  /// In es, this message translates to:
  /// **'Añadir hora'**
  String get anadirHora;

  /// No description provided for @quitarHora.
  ///
  /// In es, this message translates to:
  /// **'Quitar la hora {hora}'**
  String quitarHora(String hora);

  /// No description provided for @diasDeToma.
  ///
  /// In es, this message translates to:
  /// **'Días'**
  String get diasDeToma;

  /// No description provided for @diaLunes.
  ///
  /// In es, this message translates to:
  /// **'Lunes'**
  String get diaLunes;

  /// No description provided for @diaMartes.
  ///
  /// In es, this message translates to:
  /// **'Martes'**
  String get diaMartes;

  /// No description provided for @diaMiercoles.
  ///
  /// In es, this message translates to:
  /// **'Miércoles'**
  String get diaMiercoles;

  /// No description provided for @diaJueves.
  ///
  /// In es, this message translates to:
  /// **'Jueves'**
  String get diaJueves;

  /// No description provided for @diaViernes.
  ///
  /// In es, this message translates to:
  /// **'Viernes'**
  String get diaViernes;

  /// No description provided for @diaSabado.
  ///
  /// In es, this message translates to:
  /// **'Sábado'**
  String get diaSabado;

  /// No description provided for @diaDomingo.
  ///
  /// In es, this message translates to:
  /// **'Domingo'**
  String get diaDomingo;

  /// No description provided for @dosis.
  ///
  /// In es, this message translates to:
  /// **'Dosis'**
  String get dosis;

  /// No description provided for @compartimentoEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'Compartimento del pastillero (opcional)'**
  String get compartimentoEtiqueta;

  /// No description provided for @comprobacionTitulo.
  ///
  /// In es, this message translates to:
  /// **'Cómo se comprueba'**
  String get comprobacionTitulo;

  /// No description provided for @comprobacionVideo.
  ///
  /// In es, this message translates to:
  /// **'Vídeo de 10 s'**
  String get comprobacionVideo;

  /// No description provided for @comprobacionFoto.
  ///
  /// In es, this message translates to:
  /// **'Foto'**
  String get comprobacionFoto;

  /// No description provided for @comprobacionNinguna.
  ///
  /// In es, this message translates to:
  /// **'Ninguna'**
  String get comprobacionNinguna;

  /// No description provided for @guardarMedicamento.
  ///
  /// In es, this message translates to:
  /// **'Guardar medicamento'**
  String get guardarMedicamento;

  /// No description provided for @todosLosDias.
  ///
  /// In es, this message translates to:
  /// **'Todos los días'**
  String get todosLosDias;

  /// No description provided for @medicamentoNoEncontrado.
  ///
  /// In es, this message translates to:
  /// **'No encuentro este medicamento.'**
  String get medicamentoNoEncontrado;

  /// No description provided for @formaYColor.
  ///
  /// In es, this message translates to:
  /// **'Forma {forma} · color {color}'**
  String formaYColor(String forma, String color);

  /// No description provided for @sinColor.
  ///
  /// In es, this message translates to:
  /// **'sin indicar'**
  String get sinColor;

  /// No description provided for @pautaActual.
  ///
  /// In es, this message translates to:
  /// **'Pauta actual'**
  String get pautaActual;

  /// No description provided for @lineaHoras.
  ///
  /// In es, this message translates to:
  /// **'Horas: {valor}'**
  String lineaHoras(String valor);

  /// No description provided for @lineaDias.
  ///
  /// In es, this message translates to:
  /// **'Días: {valor}'**
  String lineaDias(String valor);

  /// No description provided for @lineaDosis.
  ///
  /// In es, this message translates to:
  /// **'Dosis: {valor}'**
  String lineaDosis(String valor);

  /// No description provided for @lineaCompartimento.
  ///
  /// In es, this message translates to:
  /// **'Compartimento: {valor}'**
  String lineaCompartimento(String valor);

  /// No description provided for @lineaComprobacion.
  ///
  /// In es, this message translates to:
  /// **'Comprobación: {valor}'**
  String lineaComprobacion(String valor);

  /// No description provided for @cambiarPauta.
  ///
  /// In es, this message translates to:
  /// **'Cambiar la pauta'**
  String get cambiarPauta;

  /// No description provided for @reanudarPauta.
  ///
  /// In es, this message translates to:
  /// **'Reanudar la pauta'**
  String get reanudarPauta;

  /// No description provided for @suspenderPauta.
  ///
  /// In es, this message translates to:
  /// **'Suspender la pauta'**
  String get suspenderPauta;

  /// No description provided for @suspender.
  ///
  /// In es, this message translates to:
  /// **'Suspender'**
  String get suspender;

  /// No description provided for @motivo.
  ///
  /// In es, this message translates to:
  /// **'Motivo'**
  String get motivo;

  /// No description provided for @historialPauta.
  ///
  /// In es, this message translates to:
  /// **'Historial de la pauta'**
  String get historialPauta;

  /// No description provided for @versionDesde.
  ///
  /// In es, this message translates to:
  /// **'Versión {version} desde {desde}'**
  String versionDesde(int version, String desde);

  /// No description provided for @motivoDe.
  ///
  /// In es, this message translates to:
  /// **'Motivo: {motivo}'**
  String motivoDe(String motivo);

  /// No description provided for @motivoDelCambio.
  ///
  /// In es, this message translates to:
  /// **'Motivo del cambio'**
  String get motivoDelCambio;

  /// No description provided for @guardarCambio.
  ///
  /// In es, this message translates to:
  /// **'Guardar el cambio'**
  String get guardarCambio;

  /// No description provided for @sinFamiliares.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay familiares.'**
  String get sinFamiliares;

  /// No description provided for @rolResponsable.
  ///
  /// In es, this message translates to:
  /// **'Responsable'**
  String get rolResponsable;

  /// No description provided for @rolCuidador.
  ///
  /// In es, this message translates to:
  /// **'Cuidador o cuidadora'**
  String get rolCuidador;

  /// No description provided for @rolApoyo.
  ///
  /// In es, this message translates to:
  /// **'Apoyo'**
  String get rolApoyo;

  /// No description provided for @rolLectura.
  ///
  /// In es, this message translates to:
  /// **'Solo lectura'**
  String get rolLectura;

  /// No description provided for @ordenDeAviso.
  ///
  /// In es, this message translates to:
  /// **'Se le avisa en el puesto {orden}'**
  String ordenDeAviso(int orden);

  /// No description provided for @cargarEjemplo.
  ///
  /// In es, this message translates to:
  /// **'Cargar datos de ejemplo'**
  String get cargarEjemplo;

  /// No description provided for @cargarEjemploAyuda.
  ///
  /// In es, this message translates to:
  /// **'Añade una persona de ejemplo, familiares y medicamentos ficticios.'**
  String get cargarEjemploAyuda;

  /// No description provided for @ejemploCargado.
  ///
  /// In es, this message translates to:
  /// **'Datos de ejemplo cargados.'**
  String get ejemploCargado;

  /// No description provided for @ejemploYaCargado.
  ///
  /// In es, this message translates to:
  /// **'Ya hay medicamentos: no se han cargado datos de ejemplo.'**
  String get ejemploYaCargado;

  /// No description provided for @ajustesPlataforma.
  ///
  /// In es, this message translates to:
  /// **'Plataforma de este dispositivo: {plataforma}'**
  String ajustesPlataforma(String plataforma);

  /// No description provided for @ajustesMas.
  ///
  /// In es, this message translates to:
  /// **'El resto de los ajustes llega en la semana 16.'**
  String get ajustesMas;

  /// No description provided for @catalogoCabecera.
  ///
  /// In es, this message translates to:
  /// **'Cada fila dice lo que reporta su fuente, con su cifra tal cual y quién lo pagó. Nadie hace de juez.'**
  String get catalogoCabecera;

  /// No description provided for @catalogoNoCargado.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido cargar el catálogo.'**
  String get catalogoNoCargado;

  /// No description provided for @resumenPorGrupo.
  ///
  /// In es, this message translates to:
  /// **'Resumen por grupo'**
  String get resumenPorGrupo;

  /// No description provided for @dosieresPorTema.
  ///
  /// In es, this message translates to:
  /// **'Dosieres por tema'**
  String get dosieresPorTema;

  /// No description provided for @nFilas.
  ///
  /// In es, this message translates to:
  /// **'{n} filas'**
  String nFilas(int n);

  /// No description provided for @buscar.
  ///
  /// In es, this message translates to:
  /// **'Buscar'**
  String get buscar;

  /// No description provided for @filtrarPorTema.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por tema'**
  String get filtrarPorTema;

  /// No description provided for @filtrarPorDireccion.
  ///
  /// In es, this message translates to:
  /// **'Dirección según la fuente'**
  String get filtrarPorDireccion;

  /// No description provided for @filtrarPorTipoFuente.
  ///
  /// In es, this message translates to:
  /// **'Filtrar por tipo de fuente'**
  String get filtrarPorTipoFuente;

  /// No description provided for @grupoFiltrado.
  ///
  /// In es, this message translates to:
  /// **'Grupo: {grupo}'**
  String grupoFiltrado(String grupo);

  /// No description provided for @nDeTotal.
  ///
  /// In es, this message translates to:
  /// **'{n} de {total}'**
  String nDeTotal(int n, int total);

  /// No description provided for @quitarFiltros.
  ///
  /// In es, this message translates to:
  /// **'Quitar filtros'**
  String get quitarFiltros;

  /// No description provided for @abrirFicha.
  ///
  /// In es, this message translates to:
  /// **'Abrir la ficha de {nombre}'**
  String abrirFicha(String nombre);

  /// No description provided for @direccionMejora.
  ///
  /// In es, this message translates to:
  /// **'Mejora'**
  String get direccionMejora;

  /// No description provided for @direccionSinCambio.
  ///
  /// In es, this message translates to:
  /// **'Sin cambio'**
  String get direccionSinCambio;

  /// No description provided for @direccionEmpeora.
  ///
  /// In es, this message translates to:
  /// **'Empeora'**
  String get direccionEmpeora;

  /// No description provided for @direccionMixto.
  ///
  /// In es, this message translates to:
  /// **'Mixto'**
  String get direccionMixto;

  /// No description provided for @direccionNoAplica.
  ///
  /// In es, this message translates to:
  /// **'No aplica'**
  String get direccionNoAplica;

  /// No description provided for @semanticaDireccion.
  ///
  /// In es, this message translates to:
  /// **'Dirección según la fuente: {texto}'**
  String semanticaDireccion(String texto);

  /// No description provided for @fichaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Ficha'**
  String get fichaTitulo;

  /// No description provided for @filaNoEncontrada.
  ///
  /// In es, this message translates to:
  /// **'No encuentro esta fila.'**
  String get filaNoEncontrada;

  /// No description provided for @abrirLaFuente.
  ///
  /// In es, this message translates to:
  /// **'Abrir la fuente'**
  String get abrirLaFuente;

  /// No description provided for @campoTema.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get campoTema;

  /// No description provided for @campoGrupo.
  ///
  /// In es, this message translates to:
  /// **'Intervención (grupo)'**
  String get campoGrupo;

  /// No description provided for @campoIntervencion.
  ///
  /// In es, this message translates to:
  /// **'Intervención (tal como la nombra la fuente)'**
  String get campoIntervencion;

  /// No description provided for @campoTradicion.
  ///
  /// In es, this message translates to:
  /// **'Tradición o ángulo'**
  String get campoTradicion;

  /// No description provided for @campoEstudio.
  ///
  /// In es, this message translates to:
  /// **'Estudio / fuente'**
  String get campoEstudio;

  /// No description provided for @campoTipoFuente.
  ///
  /// In es, this message translates to:
  /// **'Tipo de fuente'**
  String get campoTipoFuente;

  /// No description provided for @campoDiseno.
  ///
  /// In es, this message translates to:
  /// **'Diseño'**
  String get campoDiseno;

  /// No description provided for @campoN.
  ///
  /// In es, this message translates to:
  /// **'n'**
  String get campoN;

  /// No description provided for @campoPoblacion.
  ///
  /// In es, this message translates to:
  /// **'Población'**
  String get campoPoblacion;

  /// No description provided for @campoDuracion.
  ///
  /// In es, this message translates to:
  /// **'Duración'**
  String get campoDuracion;

  /// No description provided for @campoDosis.
  ///
  /// In es, this message translates to:
  /// **'Dosis o protocolo'**
  String get campoDosis;

  /// No description provided for @campoQueMidio.
  ///
  /// In es, this message translates to:
  /// **'Qué midió'**
  String get campoQueMidio;

  /// No description provided for @campoResultado.
  ///
  /// In es, this message translates to:
  /// **'Resultado reportado (cifra tal cual)'**
  String get campoResultado;

  /// No description provided for @campoDireccion.
  ///
  /// In es, this message translates to:
  /// **'Dirección según la fuente'**
  String get campoDireccion;

  /// No description provided for @campoEfectosAdversos.
  ///
  /// In es, this message translates to:
  /// **'Efectos adversos reportados'**
  String get campoEfectosAdversos;

  /// No description provided for @campoFinanciacion.
  ///
  /// In es, this message translates to:
  /// **'Financiación y conflictos'**
  String get campoFinanciacion;

  /// No description provided for @campoComoProbarlo.
  ///
  /// In es, this message translates to:
  /// **'Cómo probarlo en casa (según la fuente)'**
  String get campoComoProbarlo;

  /// No description provided for @campoCoste.
  ///
  /// In es, this message translates to:
  /// **'Coste aprox.'**
  String get campoCoste;

  /// No description provided for @campoVerificacion.
  ///
  /// In es, this message translates to:
  /// **'Verificación documental'**
  String get campoVerificacion;

  /// No description provided for @campoIdentificador.
  ///
  /// In es, this message translates to:
  /// **'Identificador'**
  String get campoIdentificador;

  /// No description provided for @campoEnlace.
  ///
  /// In es, this message translates to:
  /// **'Enlace'**
  String get campoEnlace;

  /// No description provided for @dosierTitulo.
  ///
  /// In es, this message translates to:
  /// **'Dosier'**
  String get dosierTitulo;

  /// No description provided for @temaNoEncontrado.
  ///
  /// In es, this message translates to:
  /// **'No encuentro este tema.'**
  String get temaNoEncontrado;

  /// No description provided for @verFilasDelTema.
  ///
  /// In es, this message translates to:
  /// **'Ver las filas de este tema'**
  String get verFilasDelTema;

  /// No description provided for @dosierTesis.
  ///
  /// In es, this message translates to:
  /// **'Tesis'**
  String get dosierTesis;

  /// No description provided for @dosierDefensores.
  ///
  /// In es, this message translates to:
  /// **'Defensores'**
  String get dosierDefensores;

  /// No description provided for @dosierMecanismos.
  ///
  /// In es, this message translates to:
  /// **'Mecanismos'**
  String get dosierMecanismos;

  /// No description provided for @dosierConsenso.
  ///
  /// In es, this message translates to:
  /// **'Consenso y quién lo paga'**
  String get dosierConsenso;

  /// No description provided for @dosierEnterrado.
  ///
  /// In es, this message translates to:
  /// **'Lo enterrado'**
  String get dosierEnterrado;

  /// No description provided for @dosierProtocolos.
  ///
  /// In es, this message translates to:
  /// **'Protocolos reportados'**
  String get dosierProtocolos;

  /// No description provided for @dosierRiesgos.
  ///
  /// In es, this message translates to:
  /// **'Riesgos reconocidos por los defensores'**
  String get dosierRiesgos;

  /// No description provided for @dosierFuentes.
  ///
  /// In es, this message translates to:
  /// **'Fuentes heterodoxas'**
  String get dosierFuentes;

  /// No description provided for @dosierIdeas.
  ///
  /// In es, this message translates to:
  /// **'Ideas para la app'**
  String get dosierIdeas;

  /// No description provided for @relacionYRol.
  ///
  /// In es, this message translates to:
  /// **'{relacion} · {rol}'**
  String relacionYRol(String relacion, String rol);

  /// No description provided for @etiquetaConConteo.
  ///
  /// In es, this message translates to:
  /// **'{texto} · {n}'**
  String etiquetaConConteo(String texto, int n);

  /// No description provided for @todosLosTemas.
  ///
  /// In es, this message translates to:
  /// **'Todos los temas'**
  String get todosLosTemas;

  /// No description provided for @personaAhoraNoTocaNada.
  ///
  /// In es, this message translates to:
  /// **'Ahora no toca nada'**
  String get personaAhoraNoTocaNada;

  /// No description provided for @personaTomarlaAhora.
  ///
  /// In es, this message translates to:
  /// **'Tomarla ahora'**
  String get personaTomarlaAhora;

  /// No description provided for @personaHoyDia.
  ///
  /// In es, this message translates to:
  /// **'Hoy, {dia}'**
  String personaHoyDia(String dia);

  /// No description provided for @personaHoraCompartimento.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {compartimento}'**
  String personaHoraCompartimento(String hora, String compartimento);

  /// No description provided for @personaAhoraCon.
  ///
  /// In es, this message translates to:
  /// **'Ahora · {texto}'**
  String personaAhoraCon(String texto);

  /// No description provided for @personaYaTomada.
  ///
  /// In es, this message translates to:
  /// **'Ya tomada'**
  String get personaYaTomada;

  /// No description provided for @personaLuego.
  ///
  /// In es, this message translates to:
  /// **'Luego'**
  String get personaLuego;

  /// No description provided for @personaSinTomar.
  ///
  /// In es, this message translates to:
  /// **'Sin tomar'**
  String get personaSinTomar;

  /// No description provided for @personaYaMeLaHeTomado.
  ///
  /// In es, this message translates to:
  /// **'Ya me la he tomado'**
  String get personaYaMeLaHeTomado;

  /// No description provided for @personaHoyNoHayPastillas.
  ///
  /// In es, this message translates to:
  /// **'Hoy no hay pastillas'**
  String get personaHoyNoHayPastillas;

  /// No description provided for @personaHola.
  ///
  /// In es, this message translates to:
  /// **'Hola, {nombre}'**
  String personaHola(String nombre);

  /// No description provided for @personaDiaYHora.
  ///
  /// In es, this message translates to:
  /// **'{dia} · {hora}'**
  String personaDiaYHora(String dia, String hora);

  /// No description provided for @personaAhoraToca.
  ///
  /// In es, this message translates to:
  /// **'Ahora toca'**
  String get personaAhoraToca;

  /// No description provided for @personaLlamar.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get personaLlamar;

  /// No description provided for @personaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get personaAyuda;

  /// No description provided for @hoySegmentoAyer.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get hoySegmentoAyer;

  /// No description provided for @hoySegmentoHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get hoySegmentoHoy;

  /// No description provided for @hoySegmentoManana.
  ///
  /// In es, this message translates to:
  /// **'Mañana'**
  String get hoySegmentoManana;

  /// No description provided for @hoySegmentoSemana.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get hoySegmentoSemana;

  /// No description provided for @hoyCasillaTomas.
  ///
  /// In es, this message translates to:
  /// **'Tomas'**
  String get hoyCasillaTomas;

  /// No description provided for @hoyCasillaVideos.
  ///
  /// In es, this message translates to:
  /// **'Vídeos'**
  String get hoyCasillaVideos;

  /// No description provided for @hoyCasillaAvisos.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get hoyCasillaAvisos;

  /// No description provided for @hoyDeTotal.
  ///
  /// In es, this message translates to:
  /// **'de {total}'**
  String hoyDeTotal(int total);

  /// No description provided for @hoyProximaToma.
  ///
  /// In es, this message translates to:
  /// **'Próxima toma'**
  String get hoyProximaToma;

  /// No description provided for @hoyHoraYCompartimento.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {compartimento}'**
  String hoyHoraYCompartimento(String hora, String compartimento);

  /// No description provided for @hoySiNoLaToma.
  ///
  /// In es, this message translates to:
  /// **'Si no la toma: aviso a las {hora}'**
  String hoySiNoLaToma(String hora);

  /// No description provided for @hoyComprobaciones.
  ///
  /// In es, this message translates to:
  /// **'Comprobaciones'**
  String get hoyComprobaciones;

  /// No description provided for @hoyVideoDeLaToma.
  ///
  /// In es, this message translates to:
  /// **'Vídeo de la toma de las {hora} · {segundos} s'**
  String hoyVideoDeLaToma(String hora, int segundos);

  /// No description provided for @hoyVideoDeLaTomaSinDuracion.
  ///
  /// In es, this message translates to:
  /// **'Vídeo de la toma de las {hora}'**
  String hoyVideoDeLaTomaSinDuracion(String hora);

  /// No description provided for @hoyFotoDeLaToma.
  ///
  /// In es, this message translates to:
  /// **'Foto de la toma de las {hora}'**
  String hoyFotoDeLaToma(String hora);

  /// No description provided for @hoyVerVideo.
  ///
  /// In es, this message translates to:
  /// **'Ver vídeo'**
  String get hoyVerVideo;

  /// No description provided for @hoyVerFoto.
  ///
  /// In es, this message translates to:
  /// **'Ver foto'**
  String get hoyVerFoto;

  /// No description provided for @hoyClipBajando.
  ///
  /// In es, this message translates to:
  /// **'{porcentaje} %'**
  String hoyClipBajando(int porcentaje);

  /// No description provided for @hoyClipBajandoSemantica.
  ///
  /// In es, this message translates to:
  /// **'Bajando: {porcentaje} %'**
  String hoyClipBajandoSemantica(int porcentaje);

  /// No description provided for @hoyVideoNoDisponible.
  ///
  /// In es, this message translates to:
  /// **'Este vídeo ya no está disponible'**
  String get hoyVideoNoDisponible;

  /// No description provided for @hoyFotoNoDisponible.
  ///
  /// In es, this message translates to:
  /// **'Esta foto ya no está disponible'**
  String get hoyFotoNoDisponible;

  /// No description provided for @hoyClipNoSeBaja.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido bajar. Toca para intentarlo otra vez.'**
  String get hoyClipNoSeBaja;

  /// No description provided for @hoyClipOmitido.
  ///
  /// In es, this message translates to:
  /// **'No se envió: ocupaba demasiado'**
  String get hoyClipOmitido;

  /// No description provided for @visorClipNoSeAbre.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido abrir.'**
  String get visorClipNoSeAbre;

  /// No description provided for @visorClipDemo.
  ///
  /// In es, this message translates to:
  /// **'Demo: aquí se vería el vídeo de la toma'**
  String get visorClipDemo;

  /// No description provided for @visorReproducir.
  ///
  /// In es, this message translates to:
  /// **'Reproducir'**
  String get visorReproducir;

  /// No description provided for @visorPausar.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get visorPausar;

  /// No description provided for @visorCerrar.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get visorCerrar;

  /// No description provided for @hoySinComprobacionesHoy.
  ///
  /// In es, this message translates to:
  /// **'Sin comprobaciones hoy'**
  String get hoySinComprobacionesHoy;

  /// No description provided for @hoySinComprobacionesAyer.
  ///
  /// In es, this message translates to:
  /// **'Sin comprobaciones ayer'**
  String get hoySinComprobacionesAyer;

  /// No description provided for @hoyLlegaPronto.
  ///
  /// In es, this message translates to:
  /// **'Llega pronto'**
  String get hoyLlegaPronto;

  /// No description provided for @hoyTomasDeAyer.
  ///
  /// In es, this message translates to:
  /// **'Tomas de ayer'**
  String get hoyTomasDeAyer;

  /// No description provided for @hoySinTomasAyer.
  ///
  /// In es, this message translates to:
  /// **'Ayer no había tomas previstas.'**
  String get hoySinTomasAyer;

  /// No description provided for @hoyControlDeAyer.
  ///
  /// In es, this message translates to:
  /// **'Control por horas de ayer'**
  String get hoyControlDeAyer;

  /// No description provided for @hoyRondaDeLas.
  ///
  /// In es, this message translates to:
  /// **'Ronda de las {hora}'**
  String hoyRondaDeLas(String hora);

  /// No description provided for @hoySinRondasAyer.
  ///
  /// In es, this message translates to:
  /// **'Ayer no había rondas de preguntas.'**
  String get hoySinRondasAyer;

  /// No description provided for @hoyControlCuenta.
  ///
  /// In es, this message translates to:
  /// **'{contestadas, plural, =1{1 contestada} other{{contestadas} contestadas}} · {sin} sin respuesta'**
  String hoyControlCuenta(int contestadas, int sin);

  /// No description provided for @hoyTomasDeManana.
  ///
  /// In es, this message translates to:
  /// **'Tomas de mañana'**
  String get hoyTomasDeManana;

  /// No description provided for @hoySinTomasManana.
  ///
  /// In es, this message translates to:
  /// **'Mañana no hay tomas previstas.'**
  String get hoySinTomasManana;

  /// No description provided for @hoyQuienRecibeAvisos.
  ///
  /// In es, this message translates to:
  /// **'Quién recibe los avisos'**
  String get hoyQuienRecibeAvisos;

  /// No description provided for @hoyAvisoAMinutos.
  ///
  /// In es, this message translates to:
  /// **'{nombre} a los {minutos} min'**
  String hoyAvisoAMinutos(String nombre, int minutos);

  /// No description provided for @hoyQuienRecibeAyuda.
  ///
  /// In es, this message translates to:
  /// **'Si no confirma una toma, el aviso llega en este orden.'**
  String get hoyQuienRecibeAyuda;

  /// No description provided for @hoySinFamiliares.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay familiares en el círculo.'**
  String get hoySinFamiliares;

  /// No description provided for @hoyUltimos7Dias.
  ///
  /// In es, this message translates to:
  /// **'Últimos 7 días · {desde} a {hasta}'**
  String hoyUltimos7Dias(String desde, String hasta);

  /// No description provided for @hoyTomasHechasQuedan.
  ///
  /// In es, this message translates to:
  /// **'tomas hechas · hoy quedan {k}'**
  String hoyTomasHechasQuedan(int k);

  /// No description provided for @hoySemanticaTotales.
  ///
  /// In es, this message translates to:
  /// **'{hechas} de {previstas} tomas hechas · hoy quedan {k}'**
  String hoySemanticaTotales(int hechas, int previstas, int k);

  /// No description provided for @hoyFilaTomas.
  ///
  /// In es, this message translates to:
  /// **'Tomas'**
  String get hoyFilaTomas;

  /// No description provided for @hoyFilaRespondio.
  ///
  /// In es, this message translates to:
  /// **'Respondió'**
  String get hoyFilaRespondio;

  /// No description provided for @hoyFilaEstuvo.
  ///
  /// In es, this message translates to:
  /// **'Estuvo'**
  String get hoyFilaEstuvo;

  /// No description provided for @hoySemanticaRondasDia.
  ///
  /// In es, this message translates to:
  /// **'{dia}: {contestadas, plural, =1{1 ronda contestada} other{{contestadas} rondas contestadas}}, {sin} sin respuesta'**
  String hoySemanticaRondasDia(String dia, int contestadas, int sin);

  /// No description provided for @hoySemanticaDiaSinRondas.
  ///
  /// In es, this message translates to:
  /// **'{dia}: sin rondas'**
  String hoySemanticaDiaSinRondas(String dia);

  /// No description provided for @hoySemanticaEstuvo.
  ///
  /// In es, this message translates to:
  /// **'{dia}: {estado}'**
  String hoySemanticaEstuvo(String dia, String estado);

  /// No description provided for @hoyDiaADia.
  ///
  /// In es, this message translates to:
  /// **'Día a día'**
  String get hoyDiaADia;

  /// No description provided for @hoySinRondasSemana.
  ///
  /// In es, this message translates to:
  /// **'Esta semana aún no hay rondas contestadas.'**
  String get hoySinRondasSemana;

  /// No description provided for @hoySemanticaCeldaDia.
  ///
  /// In es, this message translates to:
  /// **'{dia}: {hechas} de {previstas} tomas hechas'**
  String hoySemanticaCeldaDia(String dia, int hechas, int previstas);

  /// No description provided for @hoySemanticaCeldaSinTomas.
  ///
  /// In es, this message translates to:
  /// **'{dia}: sin tomas'**
  String hoySemanticaCeldaSinTomas(String dia);

  /// No description provided for @hoyLoQueDijo.
  ///
  /// In es, this message translates to:
  /// **'Lo que dijo esta semana'**
  String get hoyLoQueDijo;

  /// No description provided for @hoySinLoQueDijo.
  ///
  /// In es, this message translates to:
  /// **'Todavía no ha contestado a «¿Qué harás?» esta semana.'**
  String get hoySinLoQueDijo;

  /// No description provided for @hoyLoQueDijoVeces.
  ///
  /// In es, this message translates to:
  /// **'{texto} ({n})'**
  String hoyLoQueDijoVeces(String texto, int n);

  /// No description provided for @hoyInicialLunes.
  ///
  /// In es, this message translates to:
  /// **'L'**
  String get hoyInicialLunes;

  /// No description provided for @hoyInicialMartes.
  ///
  /// In es, this message translates to:
  /// **'M'**
  String get hoyInicialMartes;

  /// No description provided for @hoyInicialMiercoles.
  ///
  /// In es, this message translates to:
  /// **'X'**
  String get hoyInicialMiercoles;

  /// No description provided for @hoyInicialJueves.
  ///
  /// In es, this message translates to:
  /// **'J'**
  String get hoyInicialJueves;

  /// No description provided for @hoyInicialViernes.
  ///
  /// In es, this message translates to:
  /// **'V'**
  String get hoyInicialViernes;

  /// No description provided for @hoyInicialSabado.
  ///
  /// In es, this message translates to:
  /// **'S'**
  String get hoyInicialSabado;

  /// No description provided for @hoyInicialDomingo.
  ///
  /// In es, this message translates to:
  /// **'D'**
  String get hoyInicialDomingo;

  /// No description provided for @medicVispera.
  ///
  /// In es, this message translates to:
  /// **'Pastillero y pastillas'**
  String get medicVispera;

  /// No description provided for @medicPastilleroTitulo.
  ///
  /// In es, this message translates to:
  /// **'Pastillero de la semana'**
  String get medicPastilleroTitulo;

  /// No description provided for @medicPastilleroVacio.
  ///
  /// In es, this message translates to:
  /// **'El pastillero aparecerá cuando haya una pauta activa.'**
  String get medicPastilleroVacio;

  /// No description provided for @medicInicialesDias.
  ///
  /// In es, this message translates to:
  /// **'L M X J V S D'**
  String get medicInicialesDias;

  /// No description provided for @medicDiaHoy.
  ///
  /// In es, this message translates to:
  /// **'{dia}, hoy'**
  String medicDiaHoy(String dia);

  /// No description provided for @medicCeldaEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'{dia} {hora}: {estado}'**
  String medicCeldaEtiqueta(String dia, String hora, String estado);

  /// No description provided for @medicEstadoTomada.
  ///
  /// In es, this message translates to:
  /// **'tomada'**
  String get medicEstadoTomada;

  /// No description provided for @medicEstadoNoConfirmada.
  ///
  /// In es, this message translates to:
  /// **'no confirmada'**
  String get medicEstadoNoConfirmada;

  /// No description provided for @medicEstadoAhora.
  ///
  /// In es, this message translates to:
  /// **'ahora'**
  String get medicEstadoAhora;

  /// No description provided for @medicEstadoPrevista.
  ///
  /// In es, this message translates to:
  /// **'prevista'**
  String get medicEstadoPrevista;

  /// No description provided for @medicEstadoParcial.
  ///
  /// In es, this message translates to:
  /// **'{hechas} de {total} tomadas'**
  String medicEstadoParcial(int hechas, int total);

  /// No description provided for @medicProbarTitulo.
  ///
  /// In es, this message translates to:
  /// **'Probar'**
  String get medicProbarTitulo;

  /// No description provided for @medicProbarPregunta.
  ///
  /// In es, this message translates to:
  /// **'Probar pregunta'**
  String get medicProbarPregunta;

  /// No description provided for @medicProbarPreguntaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Modo prueba: no se guarda nada.'**
  String get medicProbarPreguntaAyuda;

  /// No description provided for @medicPastillasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Pastillas · con su foto'**
  String get medicPastillasTitulo;

  /// No description provided for @medicPastillasPie.
  ///
  /// In es, this message translates to:
  /// **'La foto la hace la familia una vez. Ella la ve en la alarma y en Mis pastillas; aquí, en la lista.'**
  String get medicPastillasPie;

  /// No description provided for @medicFotoDe.
  ///
  /// In es, this message translates to:
  /// **'Foto de {autor} · {fecha}'**
  String medicFotoDe(String autor, String fecha);

  /// No description provided for @medicHorasUnidas.
  ///
  /// In es, this message translates to:
  /// **'{resto} y {ultima}'**
  String medicHorasUnidas(String resto, String ultima);

  /// No description provided for @resumenUltimaToma.
  ///
  /// In es, this message translates to:
  /// **'Toma confirmada a las {hora}: {medicamento} · {quien}, {como}'**
  String resumenUltimaToma(
    String hora,
    String medicamento,
    String quien,
    String como,
  );

  /// No description provided for @resumenSinTomasAun.
  ///
  /// In es, this message translates to:
  /// **'Sin tomas aún'**
  String get resumenSinTomasAun;

  /// No description provided for @resumenUltimaSenal.
  ///
  /// In es, this message translates to:
  /// **'Última señal {hora}'**
  String resumenUltimaSenal(String hora);

  /// No description provided for @resumenOrigenMovil.
  ///
  /// In es, this message translates to:
  /// **'móvil'**
  String get resumenOrigenMovil;

  /// No description provided for @resumenOrigenReloj.
  ///
  /// In es, this message translates to:
  /// **'reloj'**
  String get resumenOrigenReloj;

  /// No description provided for @resumenOrigenFamiliar.
  ///
  /// In es, this message translates to:
  /// **'familiar'**
  String get resumenOrigenFamiliar;

  /// No description provided for @resumenTarjetaTomas.
  ///
  /// In es, this message translates to:
  /// **'Tomas'**
  String get resumenTarjetaTomas;

  /// No description provided for @resumenTarjetaVideos.
  ///
  /// In es, this message translates to:
  /// **'Vídeos'**
  String get resumenTarjetaVideos;

  /// No description provided for @resumenTarjetaAvisos.
  ///
  /// In es, this message translates to:
  /// **'Avisos'**
  String get resumenTarjetaAvisos;

  /// No description provided for @resumenTarjetaMensaje.
  ///
  /// In es, this message translates to:
  /// **'Mensaje'**
  String get resumenTarjetaMensaje;

  /// No description provided for @resumenDeTotal.
  ///
  /// In es, this message translates to:
  /// **' de {total}'**
  String resumenDeTotal(int total);

  /// No description provided for @resumenSemanticaTomas.
  ///
  /// In es, this message translates to:
  /// **'{hechas} de {total} tomas hechas'**
  String resumenSemanticaTomas(int hechas, int total);

  /// No description provided for @resumenSiguiente.
  ///
  /// In es, this message translates to:
  /// **'siguiente {hora}'**
  String resumenSiguiente(String hora);

  /// No description provided for @resumenSinMasTomas.
  ///
  /// In es, this message translates to:
  /// **'sin más tomas'**
  String get resumenSinMasTomas;

  /// No description provided for @resumenSinTomasHoy.
  ///
  /// In es, this message translates to:
  /// **'Sin tomas hoy'**
  String get resumenSinTomasHoy;

  /// No description provided for @resumenHoy.
  ///
  /// In es, this message translates to:
  /// **'hoy'**
  String get resumenHoy;

  /// No description provided for @resumenVer.
  ///
  /// In es, this message translates to:
  /// **'Ver'**
  String get resumenVer;

  /// No description provided for @resumenAyudaYLlamadas.
  ///
  /// In es, this message translates to:
  /// **'ayuda, llamadas y preguntas, hoy'**
  String get resumenAyudaYLlamadas;

  /// No description provided for @resumenMensajeDe.
  ///
  /// In es, this message translates to:
  /// **'De {nombre} · {hora}'**
  String resumenMensajeDe(String nombre, String hora);

  /// No description provided for @resumenSinMensajes.
  ///
  /// In es, this message translates to:
  /// **'Sin mensajes'**
  String get resumenSinMensajes;

  /// No description provided for @resumenRelojLlega.
  ///
  /// In es, this message translates to:
  /// **'Pulso, pasos y sueño llegan con el reloj'**
  String get resumenRelojLlega;

  /// No description provided for @resumenProximaToma.
  ///
  /// In es, this message translates to:
  /// **'Próxima toma'**
  String get resumenProximaToma;

  /// No description provided for @resumenHoraCompartimento.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {compartimento}'**
  String resumenHoraCompartimento(String hora, String compartimento);

  /// No description provided for @resumenAvisoA.
  ///
  /// In es, this message translates to:
  /// **'Si no la toma, aviso a {nombre} a las {hora}'**
  String resumenAvisoA(String nombre, String hora);

  /// No description provided for @resumenControlHoras.
  ///
  /// In es, this message translates to:
  /// **'Control por horas'**
  String get resumenControlHoras;

  /// No description provided for @preguntaProgreso.
  ///
  /// In es, this message translates to:
  /// **'{hora} · pregunta {n} de 3'**
  String preguntaProgreso(String hora, int n);

  /// No description provided for @preguntaPuntos.
  ///
  /// In es, this message translates to:
  /// **'Pregunta {n} de 3'**
  String preguntaPuntos(int n);

  /// No description provided for @preguntaTeLoPregunta.
  ///
  /// In es, this message translates to:
  /// **'Te lo pregunta {nombre}'**
  String preguntaTeLoPregunta(String nombre);

  /// No description provided for @preguntaVolverAOir.
  ///
  /// In es, this message translates to:
  /// **'Toca para volver a oírla'**
  String get preguntaVolverAOir;

  /// No description provided for @preguntaComoEstas.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo estás?'**
  String get preguntaComoEstas;

  /// No description provided for @preguntaTeDuele.
  ///
  /// In es, this message translates to:
  /// **'¿Te duele algo?'**
  String get preguntaTeDuele;

  /// No description provided for @preguntaQueHaras.
  ///
  /// In es, this message translates to:
  /// **'¿Qué vas a hacer luego?'**
  String get preguntaQueHaras;

  /// No description provided for @preguntaRespBien.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get preguntaRespBien;

  /// No description provided for @preguntaRespRegular.
  ///
  /// In es, this message translates to:
  /// **'Regular'**
  String get preguntaRespRegular;

  /// No description provided for @preguntaRespMal.
  ///
  /// In es, this message translates to:
  /// **'Mal'**
  String get preguntaRespMal;

  /// No description provided for @preguntaRespNada.
  ///
  /// In es, this message translates to:
  /// **'Nada'**
  String get preguntaRespNada;

  /// No description provided for @preguntaRespUnPoco.
  ///
  /// In es, this message translates to:
  /// **'Un poco'**
  String get preguntaRespUnPoco;

  /// No description provided for @preguntaRespMucho.
  ///
  /// In es, this message translates to:
  /// **'Mucho'**
  String get preguntaRespMucho;

  /// No description provided for @preguntaRespPasear.
  ///
  /// In es, this message translates to:
  /// **'Pasear'**
  String get preguntaRespPasear;

  /// No description provided for @preguntaRespDescansar.
  ///
  /// In es, this message translates to:
  /// **'Descansar'**
  String get preguntaRespDescansar;

  /// No description provided for @preguntaRespVerLaTele.
  ///
  /// In es, this message translates to:
  /// **'Ver la tele'**
  String get preguntaRespVerLaTele;

  /// No description provided for @preguntaRespOtraCosa.
  ///
  /// In es, this message translates to:
  /// **'Otra cosa'**
  String get preguntaRespOtraCosa;

  /// No description provided for @preguntaPrefieroDecirlo.
  ///
  /// In es, this message translates to:
  /// **'Prefiero decirlo'**
  String get preguntaPrefieroDecirlo;

  /// No description provided for @preguntaGracias.
  ///
  /// In es, this message translates to:
  /// **'Gracias'**
  String get preguntaGracias;

  /// No description provided for @preguntaHasContestado.
  ///
  /// In es, this message translates to:
  /// **'Esto has contestado'**
  String get preguntaHasContestado;

  /// No description provided for @fixSemaforoRetraso.
  ///
  /// In es, this message translates to:
  /// **'Una toma se retrasa'**
  String get fixSemaforoRetraso;

  /// No description provided for @fixSinTomasAunHoy.
  ///
  /// In es, this message translates to:
  /// **'Sin tomas aún hoy'**
  String get fixSinTomasAunHoy;

  /// No description provided for @fixPendienteDesde.
  ///
  /// In es, this message translates to:
  /// **'Pendiente desde las {hora}'**
  String fixPendienteDesde(String hora);

  /// No description provided for @fixMananaALas.
  ///
  /// In es, this message translates to:
  /// **'Mañana a las {hora}'**
  String fixMananaALas(String hora);

  /// No description provided for @fixMananaALasHoraPastilla.
  ///
  /// In es, this message translates to:
  /// **'Mañana a las {hora}, {nombre}'**
  String fixMananaALasHoraPastilla(String hora, String nombre);

  /// No description provided for @fixResumenAlDia.
  ///
  /// In es, this message translates to:
  /// **'Tomas de {alias} al día'**
  String fixResumenAlDia(String alias);

  /// No description provided for @fixResumenSeRetrasa.
  ///
  /// In es, this message translates to:
  /// **'{alias}: una toma se retrasa'**
  String fixResumenSeRetrasa(String alias);

  /// No description provided for @fixResumenSinVideo.
  ///
  /// In es, this message translates to:
  /// **'{alias}: una toma sin vídeo'**
  String fixResumenSinVideo(String alias);

  /// No description provided for @fixResumenSinConfirmar.
  ///
  /// In es, this message translates to:
  /// **'{alias}: una toma sin confirmar'**
  String fixResumenSinConfirmar(String alias);

  /// No description provided for @fixResumenSiguienteManana.
  ///
  /// In es, this message translates to:
  /// **'siguiente mañana {hora}'**
  String fixResumenSiguienteManana(String hora);

  /// No description provided for @fixAyerHora.
  ///
  /// In es, this message translates to:
  /// **'ayer {hora}'**
  String fixAyerHora(String hora);

  /// No description provided for @fixFechaHora.
  ///
  /// In es, this message translates to:
  /// **'{fecha}, {hora}'**
  String fixFechaHora(String fecha, String hora);

  /// No description provided for @fixComprobacionVideoCorto.
  ///
  /// In es, this message translates to:
  /// **'Vídeo'**
  String get fixComprobacionVideoCorto;

  /// No description provided for @calVispera.
  ///
  /// In es, this message translates to:
  /// **'Tomas y hechos'**
  String get calVispera;

  /// No description provided for @calMesAnterior.
  ///
  /// In es, this message translates to:
  /// **'Mes anterior'**
  String get calMesAnterior;

  /// No description provided for @calMesSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Mes siguiente'**
  String get calMesSiguiente;

  /// No description provided for @calDiaHoy.
  ///
  /// In es, this message translates to:
  /// **'{dia}, hoy'**
  String calDiaHoy(String dia);

  /// No description provided for @calSemanticaPrevistas.
  ///
  /// In es, this message translates to:
  /// **'{dia}: {n, plural, one{1 toma prevista} other{{n} tomas previstas}}'**
  String calSemanticaPrevistas(String dia, int n);

  /// No description provided for @calLeyendaHechas.
  ///
  /// In es, this message translates to:
  /// **'Todas hechas'**
  String get calLeyendaHechas;

  /// No description provided for @calLeyendaAlgunas.
  ///
  /// In es, this message translates to:
  /// **'Algunas hechas'**
  String get calLeyendaAlgunas;

  /// No description provided for @calLeyendaNinguna.
  ///
  /// In es, this message translates to:
  /// **'Ninguna hecha'**
  String get calLeyendaNinguna;

  /// No description provided for @calLeyendaPrevistas.
  ///
  /// In es, this message translates to:
  /// **'Previstas'**
  String get calLeyendaPrevistas;

  /// No description provided for @calHechos.
  ///
  /// In es, this message translates to:
  /// **'Hechos del día'**
  String get calHechos;

  /// No description provided for @calSinNada.
  ///
  /// In es, this message translates to:
  /// **'Sin tomas ni hechos ese día'**
  String get calSinNada;

  /// No description provided for @calLaPersona.
  ///
  /// In es, this message translates to:
  /// **'la persona'**
  String get calLaPersona;

  /// No description provided for @calHechoMensaje.
  ///
  /// In es, this message translates to:
  /// **'Mensaje a {nombre}'**
  String calHechoMensaje(String nombre);

  /// No description provided for @calHechoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Ayuda pedida'**
  String get calHechoAyuda;

  /// No description provided for @calHechoLlamada.
  ///
  /// In es, this message translates to:
  /// **'Llamada iniciada'**
  String get calHechoLlamada;

  /// No description provided for @calHechoMedicamento.
  ///
  /// In es, this message translates to:
  /// **'Medicamento creado'**
  String get calHechoMedicamento;

  /// No description provided for @unirTarjeta.
  ///
  /// In es, this message translates to:
  /// **'Este móvil se une a una familia que ya usa la app'**
  String get unirTarjeta;

  /// No description provided for @unirTitulo.
  ///
  /// In es, this message translates to:
  /// **'Unirse a una familia'**
  String get unirTitulo;

  /// No description provided for @unirAyuda.
  ///
  /// In es, this message translates to:
  /// **'En el móvil de la familia, abre Círculo y toca «Invitar otro móvil». Lee su código QR o escribe el código que aparece debajo.'**
  String get unirAyuda;

  /// No description provided for @unirLeerQr.
  ///
  /// In es, this message translates to:
  /// **'Leer el código QR'**
  String get unirLeerQr;

  /// No description provided for @unirLeerQrDetalle.
  ///
  /// In es, this message translates to:
  /// **'Con la cámara de este móvil'**
  String get unirLeerQrDetalle;

  /// No description provided for @unirEscribirTitulo.
  ///
  /// In es, this message translates to:
  /// **'O escribe el código'**
  String get unirEscribirTitulo;

  /// No description provided for @unirCodigoEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'Código de la invitación'**
  String get unirCodigoEtiqueta;

  /// No description provided for @unirCodigoPista.
  ///
  /// In es, this message translates to:
  /// **'NEWERA1-…'**
  String get unirCodigoPista;

  /// No description provided for @unirPegar.
  ///
  /// In es, this message translates to:
  /// **'Pegar'**
  String get unirPegar;

  /// No description provided for @unirAceptar.
  ///
  /// In es, this message translates to:
  /// **'Unir este móvil'**
  String get unirAceptar;

  /// No description provided for @unirCodigoNoValido.
  ///
  /// In es, this message translates to:
  /// **'El código no es válido. Revisa que esté completo o vuelve a leer el QR.'**
  String get unirCodigoNoValido;

  /// No description provided for @unirYaEsta.
  ///
  /// In es, this message translates to:
  /// **'Este móvil ya está en esa familia.'**
  String get unirYaEsta;

  /// No description provided for @unirConfirmarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Usar los datos de la familia?'**
  String get unirConfirmarTitulo;

  /// No description provided for @unirConfirmarTexto.
  ///
  /// In es, this message translates to:
  /// **'Se borrarán los datos de este móvil y se usarán los de la familia.'**
  String get unirConfirmarTexto;

  /// No description provided for @unirConfirmarBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar y unirme'**
  String get unirConfirmarBorrar;

  /// No description provided for @unirUniendo.
  ///
  /// In es, this message translates to:
  /// **'Uniendo este móvil…'**
  String get unirUniendo;

  /// No description provided for @unirLectorAyuda.
  ///
  /// In es, this message translates to:
  /// **'Apunta al código QR que enseña el otro móvil.'**
  String get unirLectorAyuda;

  /// No description provided for @unirLectorSinCamara.
  ///
  /// In es, this message translates to:
  /// **'No se puede usar la cámara. Vuelve atrás y escribe el código.'**
  String get unirLectorSinCamara;

  /// No description provided for @circInvitar.
  ///
  /// In es, this message translates to:
  /// **'Invitar otro móvil'**
  String get circInvitar;

  /// No description provided for @circInvitarDetalle.
  ///
  /// In es, this message translates to:
  /// **'El de la persona o el de otro familiar'**
  String get circInvitarDetalle;

  /// No description provided for @circInvitarAyuda.
  ///
  /// In es, this message translates to:
  /// **'Enséñale este código al otro móvil. Solo en persona: lleva la clave de vuestros datos.'**
  String get circInvitarAyuda;

  /// No description provided for @circInvitarQr.
  ///
  /// In es, this message translates to:
  /// **'Código QR de la invitación'**
  String get circInvitarQr;

  /// No description provided for @circInvitarCodigoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Código para escribir'**
  String get circInvitarCodigoTitulo;

  /// No description provided for @circInvitarCopiar.
  ///
  /// In es, this message translates to:
  /// **'Copiar el código'**
  String get circInvitarCopiar;

  /// No description provided for @circInvitarCopiado.
  ///
  /// In es, this message translates to:
  /// **'Código copiado'**
  String get circInvitarCopiado;

  /// No description provided for @circInvitarPie.
  ///
  /// In es, this message translates to:
  /// **'En el otro móvil, elige «Este móvil se une a una familia que ya usa la app».'**
  String get circInvitarPie;

  /// No description provided for @circInvitarPreparando.
  ///
  /// In es, this message translates to:
  /// **'Preparando el código…'**
  String get circInvitarPreparando;

  /// No description provided for @circInvitarSinClave.
  ///
  /// In es, this message translates to:
  /// **'Este móvil no tiene la clave de la familia: no puede invitar a otros.'**
  String get circInvitarSinClave;

  /// No description provided for @vozVispera.
  ///
  /// In es, this message translates to:
  /// **'Frases con la voz de la familia'**
  String get vozVispera;

  /// No description provided for @vozIntro.
  ///
  /// In es, this message translates to:
  /// **'Cada familiar graba unas frases cortas con su voz. Las que apruebe suenan en el móvil de {alias}.'**
  String vozIntro(String alias);

  /// No description provided for @vozFamiliares.
  ///
  /// In es, this message translates to:
  /// **'Familiares'**
  String get vozFamiliares;

  /// No description provided for @vozSinGrabar.
  ///
  /// In es, this message translates to:
  /// **'Sin grabar'**
  String get vozSinGrabar;

  /// No description provided for @vozAprobadas.
  ///
  /// In es, this message translates to:
  /// **'{aprobadas} de {total} frases aprobadas'**
  String vozAprobadas(int aprobadas, int total);

  /// No description provided for @vozRetirada.
  ///
  /// In es, this message translates to:
  /// **'Voz retirada'**
  String get vozRetirada;

  /// No description provided for @vozClonada.
  ///
  /// In es, this message translates to:
  /// **'Voz clonada para las frases que nadie ha grabado'**
  String get vozClonada;

  /// No description provided for @vozDe.
  ///
  /// In es, this message translates to:
  /// **'Voz de'**
  String get vozDe;

  /// No description provided for @vozPermisoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Antes de grabar'**
  String get vozPermisoTitulo;

  /// No description provided for @vozPermisoFalta.
  ///
  /// In es, this message translates to:
  /// **'{nombre} tiene que leer y aceptar para qué se usa su voz.'**
  String vozPermisoFalta(String nombre);

  /// No description provided for @vozLeerYAceptar.
  ///
  /// In es, this message translates to:
  /// **'Leer y aceptar'**
  String get vozLeerYAceptar;

  /// No description provided for @vozRetiradaEl.
  ///
  /// In es, this message translates to:
  /// **'Voz retirada el {fecha}. Sus frases ya no suenan.'**
  String vozRetiradaEl(String fecha);

  /// No description provided for @vozVolverAGrabar.
  ///
  /// In es, this message translates to:
  /// **'Volver a grabar'**
  String get vozVolverAGrabar;

  /// No description provided for @vozFrases.
  ///
  /// In es, this message translates to:
  /// **'Frases'**
  String get vozFrases;

  /// No description provided for @vozFrasesPie.
  ///
  /// In es, this message translates to:
  /// **'Di la frase al empezar la cuenta atrás: 8 segundos como mucho. Solo suenan las aprobadas.'**
  String get vozFrasesPie;

  /// No description provided for @vozFraseToma.
  ///
  /// In es, this message translates to:
  /// **'{alias}, es la hora de tu pastilla'**
  String vozFraseToma(String alias);

  /// No description provided for @vozFraseMuyBien.
  ///
  /// In es, this message translates to:
  /// **'Muy bien'**
  String get vozFraseMuyBien;

  /// No description provided for @vozFraseComoEstas.
  ///
  /// In es, this message translates to:
  /// **'¿Cómo estás?'**
  String get vozFraseComoEstas;

  /// No description provided for @vozFraseTeDuele.
  ///
  /// In es, this message translates to:
  /// **'¿Te duele algo?'**
  String get vozFraseTeDuele;

  /// No description provided for @vozFraseQueHaras.
  ///
  /// In es, this message translates to:
  /// **'¿Qué vas a hacer luego?'**
  String get vozFraseQueHaras;

  /// No description provided for @vozUsoToma.
  ///
  /// In es, this message translates to:
  /// **'Suena al llegar la hora de la pastilla'**
  String get vozUsoToma;

  /// No description provided for @vozUsoMuyBien.
  ///
  /// In es, this message translates to:
  /// **'Suena al confirmar la pastilla'**
  String get vozUsoMuyBien;

  /// No description provided for @vozUsoPregunta.
  ///
  /// In es, this message translates to:
  /// **'Suena en la pregunta de control'**
  String get vozUsoPregunta;

  /// No description provided for @vozEstadoPendiente.
  ///
  /// In es, this message translates to:
  /// **'Grabada, sin aprobar'**
  String get vozEstadoPendiente;

  /// No description provided for @vozEstadoAprobada.
  ///
  /// In es, this message translates to:
  /// **'Aprobada'**
  String get vozEstadoAprobada;

  /// No description provided for @vozGrabar.
  ///
  /// In es, this message translates to:
  /// **'Grabar'**
  String get vozGrabar;

  /// No description provided for @vozParar.
  ///
  /// In es, this message translates to:
  /// **'Parar'**
  String get vozParar;

  /// No description provided for @vozEscuchar.
  ///
  /// In es, this message translates to:
  /// **'Escuchar'**
  String get vozEscuchar;

  /// No description provided for @vozRepetir.
  ///
  /// In es, this message translates to:
  /// **'Repetir'**
  String get vozRepetir;

  /// No description provided for @vozAprobar.
  ///
  /// In es, this message translates to:
  /// **'Aprobar'**
  String get vozAprobar;

  /// No description provided for @vozGrabando.
  ///
  /// In es, this message translates to:
  /// **'Grabando · quedan {segundos} s'**
  String vozGrabando(int segundos);

  /// No description provided for @vozSinMicrofono.
  ///
  /// In es, this message translates to:
  /// **'No se puede usar el micrófono. Revisa el permiso en los ajustes del móvil.'**
  String get vozSinMicrofono;

  /// No description provided for @vozErrorGrabar.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido grabar. Prueba otra vez.'**
  String get vozErrorGrabar;

  /// No description provided for @vozNoCabe.
  ///
  /// In es, this message translates to:
  /// **'Esta grabación ocupa demasiado para enviarla. Repítela más corta.'**
  String get vozNoCabe;

  /// No description provided for @vozRetirar.
  ///
  /// In es, this message translates to:
  /// **'Retirar la voz'**
  String get vozRetirar;

  /// No description provided for @vozRetirarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Retirar la voz de {nombre}?'**
  String vozRetirarTitulo(String nombre);

  /// No description provided for @vozRetirarTexto.
  ///
  /// In es, this message translates to:
  /// **'Sus frases dejan de sonar y sus audios se borran de este móvil. Los demás móviles de la familia los borran al recibir el aviso.'**
  String get vozRetirarTexto;

  /// No description provided for @vozRetirarConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Retirar'**
  String get vozRetirarConfirmar;

  /// No description provided for @vozConsVispera.
  ///
  /// In es, this message translates to:
  /// **'Voz de {nombre}'**
  String vozConsVispera(String nombre);

  /// No description provided for @vozConsEncabezado.
  ///
  /// In es, this message translates to:
  /// **'Permiso de {nombre} para grabar su voz'**
  String vozConsEncabezado(String nombre);

  /// No description provided for @vozConsQue.
  ///
  /// In es, this message translates to:
  /// **'Qué se graba: la voz de {nombre} diciendo frases cortas, como «{alias}, es la hora de tu pastilla». Cada frase dura 8 segundos como mucho y se puede escuchar y repetir antes de aprobarla.'**
  String vozConsQue(String nombre, String alias);

  /// No description provided for @vozConsPara.
  ///
  /// In es, this message translates to:
  /// **'Para qué: las frases aprobadas suenan en el móvil de {alias} cuando llega la hora de una pastilla o de una pregunta y, más adelante, también en su reloj.'**
  String vozConsPara(String alias);

  /// No description provided for @vozConsDonde.
  ///
  /// In es, this message translates to:
  /// **'Dónde se guarda: en los móviles de la familia, dentro del espacio privado de la app, que el móvil guarda cifrado cuando tiene código de bloqueo. Para llegar al móvil de {alias}, las frases pasan por el servidor cartero solo como sobres cifrados que el servidor no puede abrir.'**
  String vozConsDonde(String alias);

  /// No description provided for @vozConsQuien.
  ///
  /// In es, this message translates to:
  /// **'Quién la oye: {alias} y los familiares que usan la app en este círculo.'**
  String vozConsQuien(String alias);

  /// No description provided for @vozConsRetirar.
  ///
  /// In es, this message translates to:
  /// **'Cómo se retira: {nombre} puede retirar su voz cuando quiera desde Voces. Al retirarla, sus frases dejan de sonar y cada móvil de la familia borra sus audios al recibir el aviso. Los sobres cifrados que ya pasaron por el servidor se quedan allí.'**
  String vozConsRetirar(String nombre);

  /// No description provided for @vozConsClon.
  ///
  /// In es, this message translates to:
  /// **'Con estas grabaciones no se crea ninguna voz artificial. Si algún día se quiere hacer, se pedirá otro permiso.'**
  String get vozConsClon;

  /// No description provided for @vozConsGuardar.
  ///
  /// In es, this message translates to:
  /// **'Al tocar «Acepto, soy {nombre}», este permiso se guarda con este texto y la fecha.'**
  String vozConsGuardar(String nombre);

  /// No description provided for @vozConsAcepto.
  ///
  /// In es, this message translates to:
  /// **'Acepto, soy {nombre}'**
  String vozConsAcepto(String nombre);

  /// No description provided for @vozConsAhoraNo.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get vozConsAhoraNo;

  /// No description provided for @vozTeLoRecuerda.
  ///
  /// In es, this message translates to:
  /// **'Te lo recuerda la voz de {nombre}'**
  String vozTeLoRecuerda(String nombre);

  /// No description provided for @controlHorasVispera.
  ///
  /// In es, this message translates to:
  /// **'Alarmas'**
  String get controlHorasVispera;

  /// No description provided for @controlInterruptor.
  ///
  /// In es, this message translates to:
  /// **'Hacer las preguntas'**
  String get controlInterruptor;

  /// No description provided for @controlInterruptorAyuda.
  ///
  /// In es, this message translates to:
  /// **'Cómo está, si le duele algo y qué va a hacer luego'**
  String get controlInterruptorAyuda;

  /// No description provided for @controlFranja.
  ///
  /// In es, this message translates to:
  /// **'Franja'**
  String get controlFranja;

  /// No description provided for @controlDesde.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get controlDesde;

  /// No description provided for @controlHasta.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get controlHasta;

  /// No description provided for @controlHoraAntes.
  ///
  /// In es, this message translates to:
  /// **'{campo}: una hora antes'**
  String controlHoraAntes(String campo);

  /// No description provided for @controlHoraDespues.
  ///
  /// In es, this message translates to:
  /// **'{campo}: una hora después'**
  String controlHoraDespues(String campo);

  /// No description provided for @controlHoraValor.
  ///
  /// In es, this message translates to:
  /// **'{campo}: {hora}'**
  String controlHoraValor(String campo, String hora);

  /// No description provided for @controlRitmo.
  ///
  /// In es, this message translates to:
  /// **'Ritmo'**
  String get controlRitmo;

  /// No description provided for @controlSegCada1.
  ///
  /// In es, this message translates to:
  /// **'Cada hora'**
  String get controlSegCada1;

  /// No description provided for @controlSegCada2.
  ///
  /// In es, this message translates to:
  /// **'Cada 2 h'**
  String get controlSegCada2;

  /// No description provided for @controlSegCada3.
  ///
  /// In es, this message translates to:
  /// **'Cada 3 h'**
  String get controlSegCada3;

  /// No description provided for @controlRitmoCada1.
  ///
  /// In es, this message translates to:
  /// **'cada hora'**
  String get controlRitmoCada1;

  /// No description provided for @controlRitmoCada2.
  ///
  /// In es, this message translates to:
  /// **'cada 2 horas'**
  String get controlRitmoCada2;

  /// No description provided for @controlRitmoCada3.
  ///
  /// In es, this message translates to:
  /// **'cada 3 horas'**
  String get controlRitmoCada3;

  /// No description provided for @controlExplicaRondas.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{Una ronda al día} other{{n} rondas al día}}: de {desde} a {hasta}, {ritmo}.'**
  String controlExplicaRondas(int n, String desde, String hasta, String ritmo);

  /// No description provided for @controlExplicaQue.
  ///
  /// In es, this message translates to:
  /// **'En cada ronda, el móvil de {alias} le pregunta cómo está, si le duele algo y qué va a hacer luego, con la voz grabada de la familia si la hay. Nunca pregunta fuera de esta franja. Si coincide con una pastilla, la ronda espera 15 minutos.'**
  String controlExplicaQue(String alias);

  /// No description provided for @controlExplicaFamilia.
  ///
  /// In es, this message translates to:
  /// **'Si a los 10 minutos no hay respuesta, Hoy marca la ronda como «sin respuesta», aunque su móvil esté apagado. Los cambios llegan a su móvil por el cartero.'**
  String get controlExplicaFamilia;

  /// No description provided for @controlExplicaApagado.
  ///
  /// In es, this message translates to:
  /// **'Desactivado: el móvil de {alias} no hace preguntas y Hoy no espera respuestas.'**
  String controlExplicaApagado(String alias);

  /// No description provided for @controlEstadoBien.
  ///
  /// In es, this message translates to:
  /// **'Bien'**
  String get controlEstadoBien;

  /// No description provided for @controlEstadoRegular.
  ///
  /// In es, this message translates to:
  /// **'Regular'**
  String get controlEstadoRegular;

  /// No description provided for @controlEstadoMal.
  ///
  /// In es, this message translates to:
  /// **'Mal'**
  String get controlEstadoMal;

  /// No description provided for @controlDolorNada.
  ///
  /// In es, this message translates to:
  /// **'Sin dolor'**
  String get controlDolorNada;

  /// No description provided for @controlDolorPoco.
  ///
  /// In es, this message translates to:
  /// **'Le duele un poco'**
  String get controlDolorPoco;

  /// No description provided for @controlDolorMucho.
  ///
  /// In es, this message translates to:
  /// **'Le duele mucho'**
  String get controlDolorMucho;

  /// No description provided for @controlPlanPasear.
  ///
  /// In es, this message translates to:
  /// **'Va a pasear'**
  String get controlPlanPasear;

  /// No description provided for @controlPlanDescansar.
  ///
  /// In es, this message translates to:
  /// **'Va a descansar'**
  String get controlPlanDescansar;

  /// No description provided for @controlPlanTele.
  ///
  /// In es, this message translates to:
  /// **'Va a ver la tele'**
  String get controlPlanTele;

  /// No description provided for @controlPlanOtra.
  ///
  /// In es, this message translates to:
  /// **'Otra cosa'**
  String get controlPlanOtra;

  /// No description provided for @controlDecirlo.
  ///
  /// In es, this message translates to:
  /// **'Prefirió decirlo'**
  String get controlDecirlo;

  /// No description provided for @controlCuantoPoco.
  ///
  /// In es, this message translates to:
  /// **'un poco'**
  String get controlCuantoPoco;

  /// No description provided for @controlCuantoMucho.
  ///
  /// In es, this message translates to:
  /// **'mucho'**
  String get controlCuantoMucho;

  /// No description provided for @controlUltimaRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Última respuesta'**
  String get controlUltimaRespuesta;

  /// No description provided for @controlSinRespuestasHoy.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay respuestas hoy'**
  String get controlSinRespuestasHoy;

  /// No description provided for @controlSinMovil.
  ///
  /// In es, this message translates to:
  /// **'Las rondas empiezan cuando el móvil de {alias} esté listo'**
  String controlSinMovil(String alias);

  /// No description provided for @controlDesactivado.
  ///
  /// In es, this message translates to:
  /// **'Desactivado'**
  String get controlDesactivado;

  /// No description provided for @controlSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Sin respuesta'**
  String get controlSinRespuesta;

  /// No description provided for @controlFranjaYRitmo.
  ///
  /// In es, this message translates to:
  /// **'Franja y ritmo'**
  String get controlFranjaYRitmo;

  /// No description provided for @controlFranjaResumen.
  ///
  /// In es, this message translates to:
  /// **'De {desde} a {hasta}, {ritmo}'**
  String controlFranjaResumen(String desde, String hasta, String ritmo);

  /// No description provided for @avisosDeHoy.
  ///
  /// In es, this message translates to:
  /// **'Avisos de hoy'**
  String get avisosDeHoy;

  /// No description provided for @avisosPie.
  ///
  /// In es, this message translates to:
  /// **'Los avisos salen del móvil de la persona por ntfy. Cada familiar los activa en Círculo, tocando su nombre.'**
  String get avisosPie;

  /// No description provided for @avisoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Pidió ayuda'**
  String get avisoAyuda;

  /// No description provided for @avisoLlamada.
  ///
  /// In es, this message translates to:
  /// **'Llamó a la familia'**
  String get avisoLlamada;

  /// No description provided for @avisoEstadoMal.
  ///
  /// In es, this message translates to:
  /// **'Dijo «Mal»'**
  String get avisoEstadoMal;

  /// No description provided for @avisoDolorNuevo.
  ///
  /// In es, this message translates to:
  /// **'Dolor nuevo: {cuanto}'**
  String avisoDolorNuevo(String cuanto);

  /// No description provided for @avisoDolorRepetido.
  ///
  /// In es, this message translates to:
  /// **'Le duele {cuanto} por tercera vez hoy'**
  String avisoDolorRepetido(String cuanto);

  /// No description provided for @avisoDosSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Dos rondas seguidas sin respuesta ({a} y {b})'**
  String avisoDosSinRespuesta(String a, String b);

  /// No description provided for @semaforoDijoMal.
  ///
  /// In es, this message translates to:
  /// **'En la última pregunta dijo «Mal»'**
  String get semaforoDijoMal;

  /// No description provided for @semaforoDosSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Dos rondas seguidas sin respuesta'**
  String get semaforoDosSinRespuesta;

  /// No description provided for @semaforoSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Una ronda de preguntas sin respuesta'**
  String get semaforoSinRespuesta;

  /// No description provided for @fixResumenDijoMal.
  ///
  /// In es, this message translates to:
  /// **'{alias}: dijo «Mal»'**
  String fixResumenDijoMal(String alias);

  /// No description provided for @fixResumenDosSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'{alias}: dos rondas sin respuesta'**
  String fixResumenDosSinRespuesta(String alias);

  /// No description provided for @fixResumenSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'{alias}: una ronda sin respuesta'**
  String fixResumenSinRespuesta(String alias);

  /// No description provided for @resumenControlRangoDe.
  ///
  /// In es, this message translates to:
  /// **'{desde} a {hasta} h'**
  String resumenControlRangoDe(int desde, int hasta);

  /// No description provided for @resumenControlHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy: {contestadas, plural, =1{1 contestada} other{{contestadas} contestadas}} · {sin} sin respuesta'**
  String resumenControlHoy(int contestadas, int sin);

  /// No description provided for @resumenControlSemana.
  ///
  /// In es, this message translates to:
  /// **'Semana: {contestadas, plural, =1{1 contestada} other{{contestadas} contestadas}} · {sin} sin respuesta'**
  String resumenControlSemana(int contestadas, int sin);

  /// No description provided for @resumenControlDesactivado.
  ///
  /// In es, this message translates to:
  /// **'Desactivado. Se activa en Alarmas › Control por horas.'**
  String get resumenControlDesactivado;

  /// No description provided for @controlCeldaContestada.
  ///
  /// In es, this message translates to:
  /// **'{hora}: contestada'**
  String controlCeldaContestada(String hora);

  /// No description provided for @controlCeldaSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'{hora}: sin respuesta'**
  String controlCeldaSinRespuesta(String hora);

  /// No description provided for @controlCeldaEnEspera.
  ///
  /// In es, this message translates to:
  /// **'{hora}: esperando respuesta'**
  String controlCeldaEnEspera(String hora);

  /// No description provided for @controlCeldaPorLlegar.
  ///
  /// In es, this message translates to:
  /// **'{hora}: aún no ha llegado'**
  String controlCeldaPorLlegar(String hora);

  /// No description provided for @controlCeldaNoEsperada.
  ///
  /// In es, this message translates to:
  /// **'{hora}: sin ronda'**
  String controlCeldaNoEsperada(String hora);

  /// No description provided for @envioA.
  ///
  /// In es, this message translates to:
  /// **'Aviso enviado a {nombres}'**
  String envioA(String nombres);

  /// No description provided for @envioFallidoA.
  ///
  /// In es, this message translates to:
  /// **'No se pudo avisar a {nombres}'**
  String envioFallidoA(String nombres);

  /// No description provided for @envioMotivoToma.
  ///
  /// In es, this message translates to:
  /// **'Toma de las {hora} sin confirmar'**
  String envioMotivoToma(String hora);

  /// No description provided for @envioMotivoRonda.
  ///
  /// In es, this message translates to:
  /// **'Ronda de las {hora} sin respuesta'**
  String envioMotivoRonda(String hora);

  /// No description provided for @envioMotivoDolor.
  ///
  /// In es, this message translates to:
  /// **'Dolor nuevo'**
  String get envioMotivoDolor;

  /// No description provided for @envioUnFamiliar.
  ///
  /// In es, this message translates to:
  /// **'un familiar'**
  String get envioUnFamiliar;

  /// No description provided for @envioYUltimo.
  ///
  /// In es, this message translates to:
  /// **'{todos} y {ultimo}'**
  String envioYUltimo(String todos, String ultimo);

  /// No description provided for @circOrdenTitulo.
  ///
  /// In es, this message translates to:
  /// **'Orden de aviso'**
  String get circOrdenTitulo;

  /// No description provided for @circSinPuesto.
  ///
  /// In es, this message translates to:
  /// **'Ninguno'**
  String get circSinPuesto;

  /// No description provided for @circOrdenPie.
  ///
  /// In es, this message translates to:
  /// **'Si una toma sigue sin confirmar, a los 5 minutos se avisa al puesto 1 y a los 10, al puesto 2; si solo hay uno, recibe los dos avisos. Si nadie tiene puesto, se avisa a todos. La ayuda pedida, «Mal», un dolor nuevo y las rondas sin respuesta llegan a todos.'**
  String get circOrdenPie;

  /// No description provided for @circAvisosTitulo.
  ///
  /// In es, this message translates to:
  /// **'Avisos en este móvil'**
  String get circAvisosTitulo;

  /// No description provided for @circAvisosAbrir.
  ///
  /// In es, this message translates to:
  /// **'Abrir en ntfy'**
  String get circAvisosAbrir;

  /// No description provided for @circAvisosAbrirDetalle.
  ///
  /// In es, this message translates to:
  /// **'Se suscribe a tu tema (Android)'**
  String get circAvisosAbrirDetalle;

  /// No description provided for @circAvisosNoAbre.
  ///
  /// In es, this message translates to:
  /// **'No se pudo abrir ntfy. Copia el tema y añádelo en ntfy a mano.'**
  String get circAvisosNoAbre;

  /// No description provided for @circAvisosTema.
  ///
  /// In es, this message translates to:
  /// **'Tu tema en ntfy.sh'**
  String get circAvisosTema;

  /// No description provided for @circAvisosCopiar.
  ///
  /// In es, this message translates to:
  /// **'Copiar el tema'**
  String get circAvisosCopiar;

  /// No description provided for @circAvisosCopiado.
  ///
  /// In es, this message translates to:
  /// **'Tema copiado'**
  String get circAvisosCopiado;

  /// No description provided for @circAvisosPrueba.
  ///
  /// In es, this message translates to:
  /// **'Enviar aviso de prueba'**
  String get circAvisosPrueba;

  /// No description provided for @circAvisosPruebaDetalle.
  ///
  /// In es, this message translates to:
  /// **'Debe llegar a este móvil en unos segundos'**
  String get circAvisosPruebaDetalle;

  /// No description provided for @circAvisosPruebaOk.
  ///
  /// In es, this message translates to:
  /// **'Aviso de prueba enviado. Si no llega, repasa los pasos.'**
  String get circAvisosPruebaOk;

  /// No description provided for @circAvisosPruebaFallo.
  ///
  /// In es, this message translates to:
  /// **'No se pudo enviar. Comprueba la conexión y vuelve a probar.'**
  String get circAvisosPruebaFallo;

  /// No description provided for @circAvisosPaso1.
  ///
  /// In es, this message translates to:
  /// **'1. Instala la app ntfy (Google Play, F-Droid o App Store).'**
  String get circAvisosPaso1;

  /// No description provided for @circAvisosPaso2.
  ///
  /// In es, this message translates to:
  /// **'2. Toca «Abrir en ntfy». En iPhone, o si no se abre, copia el tema y añádelo en ntfy con el botón + (servidor ntfy.sh).'**
  String get circAvisosPaso2;

  /// No description provided for @circAvisosPaso3.
  ///
  /// In es, this message translates to:
  /// **'3. Toca «Enviar aviso de prueba» y comprueba que llega.'**
  String get circAvisosPaso3;

  /// No description provided for @circAvisosPrivacidad.
  ///
  /// In es, this message translates to:
  /// **'Qué ve ntfy.sh: un código al azar (tu tema) y la frase fija «NEW-ERA: hay un aviso. Abre la app.». Nunca nombres, horas, medicamentos ni respuestas. ntfy.sh guarda cada aviso 12 horas y lo entrega a través de Google o de Apple. Quien conozca el tema puede ver esos avisos: no lo compartas.'**
  String get circAvisosPrivacidad;

  /// No description provided for @circAvisosComoSalen.
  ///
  /// In es, this message translates to:
  /// **'Los avisos salen del móvil de la persona. En Android salen aunque la app esté cerrada; en iPhone, solo con la app abierta.'**
  String get circAvisosComoSalen;

  /// No description provided for @circAvisosOtro.
  ///
  /// In es, this message translates to:
  /// **'{nombre} activa sus avisos desde su propio móvil, en Círculo.'**
  String circAvisosOtro(String nombre);

  /// No description provided for @circAvisosSinClave.
  ///
  /// In es, this message translates to:
  /// **'Este móvil no tiene la clave de la familia: aquí no hay avisos.'**
  String get circAvisosSinClave;

  /// No description provided for @circSeleccionado.
  ///
  /// In es, this message translates to:
  /// **'seleccionado'**
  String get circSeleccionado;

  /// No description provided for @circAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir familiar'**
  String get circAnadir;

  /// No description provided for @circAnadirDetalle.
  ///
  /// In es, this message translates to:
  /// **'Nombre, papel y teléfono'**
  String get circAnadirDetalle;

  /// No description provided for @circPonTuNombre.
  ///
  /// In es, this message translates to:
  /// **'Pon tu nombre'**
  String get circPonTuNombre;

  /// No description provided for @circPonTuNombreDetalle.
  ///
  /// In es, this message translates to:
  /// **'Este móvil aún se llama «Familiar»'**
  String get circPonTuNombreDetalle;

  /// No description provided for @circEsteMovil.
  ///
  /// In es, this message translates to:
  /// **'Este móvil'**
  String get circEsteMovil;

  /// No description provided for @circNuevoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo familiar'**
  String get circNuevoTitulo;

  /// No description provided for @circEditarTitulo.
  ///
  /// In es, this message translates to:
  /// **'Datos del familiar'**
  String get circEditarTitulo;

  /// No description provided for @circEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar nombre, papel y teléfono'**
  String get circEditar;

  /// No description provided for @circCampoNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get circCampoNombre;

  /// No description provided for @circCampoTelefono.
  ///
  /// In es, this message translates to:
  /// **'Teléfono (opcional)'**
  String get circCampoTelefono;

  /// No description provided for @circTelefonoPie.
  ///
  /// In es, this message translates to:
  /// **'Con el teléfono, el móvil de la persona puede llamarle desde un toque.'**
  String get circTelefonoPie;

  /// No description provided for @circPapelTitulo.
  ///
  /// In es, this message translates to:
  /// **'Papel en la familia'**
  String get circPapelTitulo;

  /// No description provided for @circPapelHija.
  ///
  /// In es, this message translates to:
  /// **'Hija'**
  String get circPapelHija;

  /// No description provided for @circPapelHijo.
  ///
  /// In es, this message translates to:
  /// **'Hijo'**
  String get circPapelHijo;

  /// No description provided for @circPapelMarido.
  ///
  /// In es, this message translates to:
  /// **'Marido'**
  String get circPapelMarido;

  /// No description provided for @circPapelMujer.
  ///
  /// In es, this message translates to:
  /// **'Mujer'**
  String get circPapelMujer;

  /// No description provided for @circPapelCuidadora.
  ///
  /// In es, this message translates to:
  /// **'Cuidadora'**
  String get circPapelCuidadora;

  /// No description provided for @circPapelCuidador.
  ///
  /// In es, this message translates to:
  /// **'Cuidador'**
  String get circPapelCuidador;

  /// No description provided for @circPapelOtro.
  ///
  /// In es, this message translates to:
  /// **'Otro familiar'**
  String get circPapelOtro;

  /// No description provided for @circGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get circGuardar;

  /// No description provided for @circErrorNombre.
  ///
  /// In es, this message translates to:
  /// **'Escribe un nombre.'**
  String get circErrorNombre;

  /// No description provided for @circErrorTelefono.
  ///
  /// In es, this message translates to:
  /// **'El teléfono debe tener entre 6 y 15 cifras.'**
  String get circErrorTelefono;

  /// No description provided for @circErrorGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. Vuelve a intentarlo.'**
  String get circErrorGuardar;

  /// No description provided for @circQuitar.
  ///
  /// In es, this message translates to:
  /// **'Quitar del círculo'**
  String get circQuitar;

  /// No description provided for @circQuitarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Quitar a {nombre} del círculo?'**
  String circQuitarTitulo(String nombre);

  /// No description provided for @circQuitarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de salir en las listas, de recibir avisos y de aparecer para llamar. Quitarlo no le retira todavía la clave del círculo: si es necesario, empareja de nuevo a los móviles con una clave nueva (llegará más adelante).'**
  String get circQuitarTexto;

  /// No description provided for @circQuitarConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Quitar'**
  String get circQuitarConfirmar;

  /// No description provided for @circQuitarPropio.
  ///
  /// In es, this message translates to:
  /// **'No puedes quitar el familiar de este móvil.'**
  String get circQuitarPropio;

  /// No description provided for @preguntaDecirloMasAdelante.
  ///
  /// In es, this message translates to:
  /// **'Responder hablando llegará más adelante.'**
  String get preguntaDecirloMasAdelante;

  /// No description provided for @calCitasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Citas'**
  String get calCitasTitulo;

  /// No description provided for @calTurnosTitulo.
  ///
  /// In es, this message translates to:
  /// **'Turnos de la familia'**
  String get calTurnosTitulo;

  /// No description provided for @calAnadirCita.
  ///
  /// In es, this message translates to:
  /// **'Añadir cita'**
  String get calAnadirCita;

  /// No description provided for @calAnadirTurno.
  ///
  /// In es, this message translates to:
  /// **'Añadir turno'**
  String get calAnadirTurno;

  /// No description provided for @calProximasCitas.
  ///
  /// In es, this message translates to:
  /// **'Próximas citas'**
  String get calProximasCitas;

  /// No description provided for @calSinProximasCitas.
  ///
  /// In es, this message translates to:
  /// **'No hay citas próximas'**
  String get calSinProximasCitas;

  /// No description provided for @calLeyendaCita.
  ///
  /// In es, this message translates to:
  /// **'Cita'**
  String get calLeyendaCita;

  /// No description provided for @calLeyendaTurno.
  ///
  /// In es, this message translates to:
  /// **'Turno'**
  String get calLeyendaTurno;

  /// No description provided for @calSemanticaCitas.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, one{1 cita} other{{n} citas}}'**
  String calSemanticaCitas(int n);

  /// No description provided for @calSemanticaTurnos.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, one{1 turno} other{{n} turnos}}'**
  String calSemanticaTurnos(int n);

  /// No description provided for @citaTipoMedico.
  ///
  /// In es, this message translates to:
  /// **'Médico'**
  String get citaTipoMedico;

  /// No description provided for @citaTipoAnalisis.
  ///
  /// In es, this message translates to:
  /// **'Análisis'**
  String get citaTipoAnalisis;

  /// No description provided for @citaTipoOtra.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get citaTipoOtra;

  /// No description provided for @citaAcompana.
  ///
  /// In es, this message translates to:
  /// **'Acompaña {nombre}'**
  String citaAcompana(String nombre);

  /// No description provided for @turnoRango.
  ///
  /// In es, this message translates to:
  /// **'De {desde} a {hasta}'**
  String turnoRango(String desde, String hasta);

  /// No description provided for @turnoRangoNoche.
  ///
  /// In es, this message translates to:
  /// **'De {desde} a {hasta} del día siguiente'**
  String turnoRangoNoche(String desde, String hasta);

  /// No description provided for @turnoCadaSemana.
  ///
  /// In es, this message translates to:
  /// **'Cada semana'**
  String get turnoCadaSemana;

  /// No description provided for @turnoSigue.
  ///
  /// In es, this message translates to:
  /// **'Sigue del día anterior hasta las {hasta}'**
  String turnoSigue(String hasta);

  /// No description provided for @agendaCitasHoy.
  ///
  /// In es, this message translates to:
  /// **'Citas de hoy'**
  String get agendaCitasHoy;

  /// No description provided for @agendaCitasManana.
  ///
  /// In es, this message translates to:
  /// **'Citas de mañana'**
  String get agendaCitasManana;

  /// No description provided for @agendaEstaConElla.
  ///
  /// In es, this message translates to:
  /// **'Hoy está con ella: {nombre}'**
  String agendaEstaConElla(String nombre);

  /// No description provided for @agendaHasta.
  ///
  /// In es, this message translates to:
  /// **'Hasta las {hora}'**
  String agendaHasta(String hora);

  /// No description provided for @citaFormNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva cita'**
  String get citaFormNueva;

  /// No description provided for @citaFormEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar cita'**
  String get citaFormEditar;

  /// No description provided for @turnoFormNuevo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo turno'**
  String get turnoFormNuevo;

  /// No description provided for @turnoFormEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar turno'**
  String get turnoFormEditar;

  /// No description provided for @agVispera.
  ///
  /// In es, this message translates to:
  /// **'Calendario'**
  String get agVispera;

  /// No description provided for @citaCampoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Título'**
  String get citaCampoTitulo;

  /// No description provided for @citaCampoLugar.
  ///
  /// In es, this message translates to:
  /// **'Lugar (opcional)'**
  String get citaCampoLugar;

  /// No description provided for @citaCampoNotas.
  ///
  /// In es, this message translates to:
  /// **'Notas (opcional)'**
  String get citaCampoNotas;

  /// No description provided for @citaTipoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tipo de cita'**
  String get citaTipoTitulo;

  /// No description provided for @agFecha.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get agFecha;

  /// No description provided for @agHora.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get agHora;

  /// No description provided for @citaAcompanaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Quién la acompaña (opcional)'**
  String get citaAcompanaTitulo;

  /// No description provided for @citaNadie.
  ///
  /// In es, this message translates to:
  /// **'Nadie'**
  String get citaNadie;

  /// No description provided for @citaErrorTitulo.
  ///
  /// In es, this message translates to:
  /// **'Escribe un título.'**
  String get citaErrorTitulo;

  /// No description provided for @agErrorGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. Vuelve a intentarlo.'**
  String get agErrorGuardar;

  /// No description provided for @agGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get agGuardar;

  /// No description provided for @agBorrarConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get agBorrarConfirmar;

  /// No description provided for @citaBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar cita'**
  String get citaBorrar;

  /// No description provided for @citaBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta cita?'**
  String get citaBorrarTitulo;

  /// No description provided for @citaBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en el calendario de todos los móviles de la familia.'**
  String get citaBorrarTexto;

  /// No description provided for @turnoQuien.
  ///
  /// In es, this message translates to:
  /// **'Quién está con ella'**
  String get turnoQuien;

  /// No description provided for @turnoDia.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get turnoDia;

  /// No description provided for @turnoPrimerDia.
  ///
  /// In es, this message translates to:
  /// **'Primer día'**
  String get turnoPrimerDia;

  /// No description provided for @turnoDesde.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get turnoDesde;

  /// No description provided for @turnoHasta.
  ///
  /// In es, this message translates to:
  /// **'Hasta'**
  String get turnoHasta;

  /// No description provided for @turnoRepetir.
  ///
  /// In es, this message translates to:
  /// **'Repetir cada semana'**
  String get turnoRepetir;

  /// No description provided for @turnoRepetirPie.
  ///
  /// In es, this message translates to:
  /// **'Se guarda como una sola regla: el mismo día de cada semana desde el día elegido.'**
  String get turnoRepetirPie;

  /// No description provided for @turnoNochePie.
  ///
  /// In es, this message translates to:
  /// **'Acaba al día siguiente.'**
  String get turnoNochePie;

  /// No description provided for @turnoCampoNota.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get turnoCampoNota;

  /// No description provided for @turnoSinFamiliares.
  ///
  /// In es, this message translates to:
  /// **'Añade antes a un familiar en Círculo.'**
  String get turnoSinFamiliares;

  /// No description provided for @turnoErrorHoras.
  ///
  /// In es, this message translates to:
  /// **'Elige una hora de fin distinta de la de inicio.'**
  String get turnoErrorHoras;

  /// No description provided for @turnoBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar turno'**
  String get turnoBorrar;

  /// No description provided for @turnoBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar este turno?'**
  String get turnoBorrarTitulo;

  /// No description provided for @turnoBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en el calendario de todos los móviles de la familia. Si se repite cada semana, se borran todas las semanas.'**
  String get turnoBorrarTexto;

  /// No description provided for @alimHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get alimHoy;

  /// No description provided for @alimSemana.
  ///
  /// In es, this message translates to:
  /// **'Semana'**
  String get alimSemana;

  /// No description provided for @alimMomentoDesayuno.
  ///
  /// In es, this message translates to:
  /// **'Desayuno'**
  String get alimMomentoDesayuno;

  /// No description provided for @alimMomentoComida.
  ///
  /// In es, this message translates to:
  /// **'Comida'**
  String get alimMomentoComida;

  /// No description provided for @alimMomentoMerienda.
  ///
  /// In es, this message translates to:
  /// **'Merienda'**
  String get alimMomentoMerienda;

  /// No description provided for @alimMomentoCena.
  ///
  /// In es, this message translates to:
  /// **'Cena'**
  String get alimMomentoCena;

  /// No description provided for @alimMomentoOtro.
  ///
  /// In es, this message translates to:
  /// **'Otra comida'**
  String get alimMomentoOtro;

  /// No description provided for @alimCuantoTodo.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get alimCuantoTodo;

  /// No description provided for @alimCuantoMitad.
  ///
  /// In es, this message translates to:
  /// **'La mitad'**
  String get alimCuantoMitad;

  /// No description provided for @alimCuantoPoco.
  ///
  /// In es, this message translates to:
  /// **'Poco'**
  String get alimCuantoPoco;

  /// No description provided for @alimCuantoNada.
  ///
  /// In es, this message translates to:
  /// **'Nada'**
  String get alimCuantoNada;

  /// No description provided for @alimSinAnotar.
  ///
  /// In es, this message translates to:
  /// **'Sin anotar'**
  String get alimSinAnotar;

  /// No description provided for @alimFilaDetalle.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {cuanto}'**
  String alimFilaDetalle(String hora, String cuanto);

  /// No description provided for @alimFilaConNota.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {cuanto} · {nota}'**
  String alimFilaConNota(String hora, String cuanto, String nota);

  /// No description provided for @alimAnotarComida.
  ///
  /// In es, this message translates to:
  /// **'Anotar comida'**
  String get alimAnotarComida;

  /// No description provided for @alimComidasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Comidas'**
  String get alimComidasTitulo;

  /// No description provided for @alimAguaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Agua'**
  String get alimAguaTitulo;

  /// No description provided for @alimVasosDeObjetivo.
  ///
  /// In es, this message translates to:
  /// **'{n} de {objetivo} vasos'**
  String alimVasosDeObjetivo(int n, int objetivo);

  /// No description provided for @alimSumarVaso.
  ///
  /// In es, this message translates to:
  /// **'Sumar un vaso'**
  String get alimSumarVaso;

  /// No description provided for @alimRestarVaso.
  ///
  /// In es, this message translates to:
  /// **'Quitar un vaso'**
  String get alimRestarVaso;

  /// No description provided for @alimObjetivo.
  ///
  /// In es, this message translates to:
  /// **'Objetivo diario'**
  String get alimObjetivo;

  /// No description provided for @alimObjetivoValor.
  ///
  /// In es, this message translates to:
  /// **'{n} vasos'**
  String alimObjetivoValor(int n);

  /// No description provided for @alimObjetivoSubir.
  ///
  /// In es, this message translates to:
  /// **'Subir el objetivo'**
  String get alimObjetivoSubir;

  /// No description provided for @alimObjetivoBajar.
  ///
  /// In es, this message translates to:
  /// **'Bajar el objetivo'**
  String get alimObjetivoBajar;

  /// No description provided for @alimAguaPie.
  ///
  /// In es, this message translates to:
  /// **'Es un contador de la familia: cada vaso lo apunta quien lo da. No es un consejo de salud.'**
  String get alimAguaPie;

  /// No description provided for @alimResumenFila.
  ///
  /// In es, this message translates to:
  /// **'Comidas de hoy: {comidas} de 4 · Vasos: {vasos}'**
  String alimResumenFila(int comidas, int vasos);

  /// No description provided for @alimSemanaDetalle.
  ///
  /// In es, this message translates to:
  /// **'Comidas {comidas} de 4 · Vasos {vasos}'**
  String alimSemanaDetalle(int comidas, int vasos);

  /// No description provided for @alimCeldaComidas.
  ///
  /// In es, this message translates to:
  /// **'Comidas: {n} de 4'**
  String alimCeldaComidas(int n);

  /// No description provided for @alimCeldaVasos.
  ///
  /// In es, this message translates to:
  /// **'Vasos: {n}'**
  String alimCeldaVasos(int n);

  /// No description provided for @alimFormNueva.
  ///
  /// In es, this message translates to:
  /// **'Anotar comida'**
  String get alimFormNueva;

  /// No description provided for @alimFormEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar comida'**
  String get alimFormEditar;

  /// No description provided for @alimFormMomento.
  ///
  /// In es, this message translates to:
  /// **'Cuál'**
  String get alimFormMomento;

  /// No description provided for @alimFormCuanto.
  ///
  /// In es, this message translates to:
  /// **'Cuánto comió'**
  String get alimFormCuanto;

  /// No description provided for @alimFormDia.
  ///
  /// In es, this message translates to:
  /// **'Día'**
  String get alimFormDia;

  /// No description provided for @alimFormHora.
  ///
  /// In es, this message translates to:
  /// **'Hora'**
  String get alimFormHora;

  /// No description provided for @alimFormNota.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get alimFormNota;

  /// No description provided for @alimFormFoto.
  ///
  /// In es, this message translates to:
  /// **'Foto (opcional)'**
  String get alimFormFoto;

  /// No description provided for @alimFormQuitarFoto.
  ///
  /// In es, this message translates to:
  /// **'Quitar la foto'**
  String get alimFormQuitarFoto;

  /// No description provided for @alimFormAnotadaPor.
  ///
  /// In es, this message translates to:
  /// **'Anotada por {nombre}'**
  String alimFormAnotadaPor(String nombre);

  /// No description provided for @alimBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar esta comida'**
  String get alimBorrar;

  /// No description provided for @alimBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta comida?'**
  String get alimBorrarTitulo;

  /// No description provided for @alimBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en todos los móviles de la familia.'**
  String get alimBorrarTexto;

  /// No description provided for @alimSemanticaFoto.
  ///
  /// In es, this message translates to:
  /// **'Foto de la comida'**
  String get alimSemanticaFoto;

  /// No description provided for @consVispera.
  ///
  /// In es, this message translates to:
  /// **'Con el médico'**
  String get consVispera;

  /// No description provided for @consNuevaCita.
  ///
  /// In es, this message translates to:
  /// **'Nueva cita'**
  String get consNuevaCita;

  /// No description provided for @consProximas.
  ///
  /// In es, this message translates to:
  /// **'Próximas'**
  String get consProximas;

  /// No description provided for @consPasadas.
  ///
  /// In es, this message translates to:
  /// **'Pasadas'**
  String get consPasadas;

  /// No description provided for @consSinCitas.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay citas. Crea una para preparar la consulta.'**
  String get consSinCitas;

  /// No description provided for @consSinProximas.
  ///
  /// In es, this message translates to:
  /// **'No hay citas próximas.'**
  String get consSinProximas;

  /// No description provided for @consPreguntasN.
  ///
  /// In es, this message translates to:
  /// **'{n, plural, =1{1 pregunta} other{{n} preguntas}}'**
  String consPreguntasN(int n);

  /// No description provided for @consHayGrabacion.
  ///
  /// In es, this message translates to:
  /// **'Hay grabación'**
  String get consHayGrabacion;

  /// No description provided for @consEditarCita.
  ///
  /// In es, this message translates to:
  /// **'Editar la cita'**
  String get consEditarCita;

  /// No description provided for @consCitaNoExiste.
  ///
  /// In es, this message translates to:
  /// **'Esta cita ya no existe.'**
  String get consCitaNoExiste;

  /// No description provided for @consVisperaFicha.
  ///
  /// In es, this message translates to:
  /// **'{fecha} · {hora}'**
  String consVisperaFicha(String fecha, String hora);

  /// No description provided for @consErrorGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. Vuelve a intentarlo.'**
  String get consErrorGuardar;

  /// No description provided for @consPreguntasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Preguntas para llevar'**
  String get consPreguntasTitulo;

  /// No description provided for @consPreguntaCampo.
  ///
  /// In es, this message translates to:
  /// **'Escribe una pregunta'**
  String get consPreguntaCampo;

  /// No description provided for @consPreguntaAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir pregunta'**
  String get consPreguntaAnadir;

  /// No description provided for @consPreguntaPor.
  ///
  /// In es, this message translates to:
  /// **'Apuntada por {nombre}'**
  String consPreguntaPor(String nombre);

  /// No description provided for @consPreguntaMarcar.
  ///
  /// In es, this message translates to:
  /// **'Marcar como preguntada'**
  String get consPreguntaMarcar;

  /// No description provided for @consPreguntaDesmarcar.
  ///
  /// In es, this message translates to:
  /// **'Marcar como sin preguntar'**
  String get consPreguntaDesmarcar;

  /// No description provided for @consPreguntaPreguntada.
  ///
  /// In es, this message translates to:
  /// **'Preguntada'**
  String get consPreguntaPreguntada;

  /// No description provided for @consPreguntaEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar la pregunta'**
  String get consPreguntaEditar;

  /// No description provided for @consPreguntaBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar la pregunta'**
  String get consPreguntaBorrar;

  /// No description provided for @consPreguntaBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta pregunta?'**
  String get consPreguntaBorrarTitulo;

  /// No description provided for @consPreguntaBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en todos los móviles de la familia.'**
  String get consPreguntaBorrarTexto;

  /// No description provided for @consSinPreguntas.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay preguntas.'**
  String get consSinPreguntas;

  /// No description provided for @consGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get consGuardar;

  /// No description provided for @consBorrarConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get consBorrarConfirmar;

  /// No description provided for @consDesdeTitulo.
  ///
  /// In es, this message translates to:
  /// **'Qué ha pasado desde la última consulta'**
  String get consDesdeTitulo;

  /// No description provided for @consDesdeRangoCita.
  ///
  /// In es, this message translates to:
  /// **'Desde la cita anterior ({desde}) hasta {hasta}'**
  String consDesdeRangoCita(String desde, String hasta);

  /// No description provided for @consDesdeRangoDias.
  ///
  /// In es, this message translates to:
  /// **'Los últimos {dias} días, del {desde} al {hasta}'**
  String consDesdeRangoDias(int dias, String desde, String hasta);

  /// No description provided for @consDesdeCargando.
  ///
  /// In es, this message translates to:
  /// **'Calculando…'**
  String get consDesdeCargando;

  /// No description provided for @consTomasConfirmadas.
  ///
  /// In es, this message translates to:
  /// **'Tomas confirmadas'**
  String get consTomasConfirmadas;

  /// No description provided for @consTomasDe.
  ///
  /// In es, this message translates to:
  /// **'{n} de {total}'**
  String consTomasDe(int n, int total);

  /// No description provided for @consTomasSinConfirmar.
  ///
  /// In es, this message translates to:
  /// **'Tomas sin confirmar'**
  String get consTomasSinConfirmar;

  /// No description provided for @consRondasContestadas.
  ///
  /// In es, this message translates to:
  /// **'Rondas contestadas'**
  String get consRondasContestadas;

  /// No description provided for @consRondasSinRespuesta.
  ///
  /// In es, this message translates to:
  /// **'Rondas sin respuesta'**
  String get consRondasSinRespuesta;

  /// No description provided for @consVecesMal.
  ///
  /// In es, this message translates to:
  /// **'Veces que dijo «mal»'**
  String get consVecesMal;

  /// No description provided for @consVecesDolor.
  ///
  /// In es, this message translates to:
  /// **'Veces con dolor («poco» o «mucho»)'**
  String get consVecesDolor;

  /// No description provided for @consComidasAnotadas.
  ///
  /// In es, this message translates to:
  /// **'Comidas anotadas'**
  String get consComidasAnotadas;

  /// No description provided for @consDesdePie.
  ///
  /// In es, this message translates to:
  /// **'Cifras tal cual de lo que ya está anotado en la app. Sin interpretar.'**
  String get consDesdePie;

  /// No description provided for @consNotasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Notas de la consulta'**
  String get consNotasTitulo;

  /// No description provided for @consNotaCampo.
  ///
  /// In es, this message translates to:
  /// **'Lo que ha dicho el médico'**
  String get consNotaCampo;

  /// No description provided for @consNotaAnadir.
  ///
  /// In es, this message translates to:
  /// **'Añadir nota'**
  String get consNotaAnadir;

  /// No description provided for @consNotaDe.
  ///
  /// In es, this message translates to:
  /// **'{nombre} · {cuando}'**
  String consNotaDe(String nombre, String cuando);

  /// No description provided for @consNotaEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar la nota'**
  String get consNotaEditar;

  /// No description provided for @consNotaBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar la nota'**
  String get consNotaBorrar;

  /// No description provided for @consNotaBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar esta nota?'**
  String get consNotaBorrarTitulo;

  /// No description provided for @consNotaBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Dejará de verse en todos los móviles de la familia.'**
  String get consNotaBorrarTexto;

  /// No description provided for @consSinNotas.
  ///
  /// In es, this message translates to:
  /// **'Todavía no hay notas.'**
  String get consSinNotas;

  /// No description provided for @consGrabTitulo.
  ///
  /// In es, this message translates to:
  /// **'Grabación'**
  String get consGrabTitulo;

  /// No description provided for @consGrabar.
  ///
  /// In es, this message translates to:
  /// **'Grabar la consulta'**
  String get consGrabar;

  /// No description provided for @consGrabAvisoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Pide permiso al médico antes de grabar'**
  String get consGrabAvisoTitulo;

  /// No description provided for @consGrabAvisoTexto.
  ///
  /// In es, this message translates to:
  /// **'Antes de grabar, pídele permiso al médico y a quien esté en la consulta. Si no te lo dan, no grabes y apunta las notas a mano.'**
  String get consGrabAvisoTexto;

  /// No description provided for @consGrabPermiso.
  ///
  /// In es, this message translates to:
  /// **'Tengo su permiso'**
  String get consGrabPermiso;

  /// No description provided for @consGrabEmpezar.
  ///
  /// In es, this message translates to:
  /// **'Empezar a grabar'**
  String get consGrabEmpezar;

  /// No description provided for @consGrabando.
  ///
  /// In es, this message translates to:
  /// **'Grabando · {tiempo}'**
  String consGrabando(String tiempo);

  /// No description provided for @consGrabParar.
  ///
  /// In es, this message translates to:
  /// **'Parar y guardar'**
  String get consGrabParar;

  /// No description provided for @consGrabLimite.
  ///
  /// In es, this message translates to:
  /// **'Se para sola a los 60 minutos.'**
  String get consGrabLimite;

  /// No description provided for @consGrabLocal.
  ///
  /// In es, this message translates to:
  /// **'El audio se queda solo en este móvil, en la carpeta de consultas. No viaja a los demás móviles porque no cabe en el cartero: los demás solo ven que hay una grabación y en qué móvil está.'**
  String get consGrabLocal;

  /// No description provided for @consGrabHay.
  ///
  /// In es, this message translates to:
  /// **'Hay una grabación de {duracion}'**
  String consGrabHay(String duracion);

  /// No description provided for @consGrabEscuchar.
  ///
  /// In es, this message translates to:
  /// **'Escuchar'**
  String get consGrabEscuchar;

  /// No description provided for @consGrabParaEscucha.
  ///
  /// In es, this message translates to:
  /// **'Parar'**
  String get consGrabParaEscucha;

  /// No description provided for @consGrabBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar la grabación'**
  String get consGrabBorrar;

  /// No description provided for @consGrabBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar la grabación?'**
  String get consGrabBorrarTitulo;

  /// No description provided for @consGrabBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Se borra el audio de este móvil y la marca de los demás. No se puede recuperar.'**
  String get consGrabBorrarTexto;

  /// No description provided for @consGrabEnMovil.
  ///
  /// In es, this message translates to:
  /// **'Hay una grabación en el móvil de {nombre}'**
  String consGrabEnMovil(String nombre);

  /// No description provided for @consGrabSinMic.
  ///
  /// In es, this message translates to:
  /// **'No se puede usar el micrófono. Revisa el permiso del móvil.'**
  String get consGrabSinMic;

  /// No description provided for @consGrabError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la grabación.'**
  String get consGrabError;

  /// No description provided for @consGrabNoEsta.
  ///
  /// In es, this message translates to:
  /// **'La grabación ya no está en este móvil.'**
  String get consGrabNoEsta;

  /// No description provided for @consGrabSalir.
  ///
  /// In es, this message translates to:
  /// **'Para la grabación antes de salir.'**
  String get consGrabSalir;

  /// No description provided for @consAlguien.
  ///
  /// In es, this message translates to:
  /// **'alguien de la familia'**
  String get consAlguien;

  /// No description provided for @consCompartir.
  ///
  /// In es, this message translates to:
  /// **'Compartir resumen'**
  String get consCompartir;

  /// No description provided for @consResumenDialogo.
  ///
  /// In es, this message translates to:
  /// **'Resumen para la familia'**
  String get consResumenDialogo;

  /// No description provided for @consResumenPie.
  ///
  /// In es, this message translates to:
  /// **'Se queda en este móvil: lo copias y lo pegas donde quieras.'**
  String get consResumenPie;

  /// No description provided for @consCopiar.
  ///
  /// In es, this message translates to:
  /// **'Copiar'**
  String get consCopiar;

  /// No description provided for @consCopiado.
  ///
  /// In es, this message translates to:
  /// **'Resumen copiado'**
  String get consCopiado;

  /// No description provided for @consCerrar.
  ///
  /// In es, this message translates to:
  /// **'Cerrar'**
  String get consCerrar;

  /// No description provided for @consResumenTitulo.
  ///
  /// In es, this message translates to:
  /// **'Consulta: {titulo}'**
  String consResumenTitulo(String titulo);

  /// No description provided for @consResumenFecha.
  ///
  /// In es, this message translates to:
  /// **'{fecha} a las {hora}'**
  String consResumenFecha(String fecha, String hora);

  /// No description provided for @consResumenPreguntas.
  ///
  /// In es, this message translates to:
  /// **'Preguntas para llevar:'**
  String get consResumenPreguntas;

  /// No description provided for @consResumenSinPreguntas.
  ///
  /// In es, this message translates to:
  /// **'Sin preguntas apuntadas.'**
  String get consResumenSinPreguntas;

  /// No description provided for @consResumenPreguntada.
  ///
  /// In es, this message translates to:
  /// **'• {texto} (preguntada)'**
  String consResumenPreguntada(String texto);

  /// No description provided for @consResumenPendiente.
  ///
  /// In es, this message translates to:
  /// **'• {texto}'**
  String consResumenPendiente(String texto);

  /// No description provided for @consResumenNotas.
  ///
  /// In es, this message translates to:
  /// **'Notas de la consulta:'**
  String get consResumenNotas;

  /// No description provided for @consResumenSinNotas.
  ///
  /// In es, this message translates to:
  /// **'Sin notas.'**
  String get consResumenSinNotas;

  /// No description provided for @consResumenNota.
  ///
  /// In es, this message translates to:
  /// **'• {texto} ({nombre})'**
  String consResumenNota(String texto, String nombre);

  /// No description provided for @semaforoFueraZona.
  ///
  /// In es, this message translates to:
  /// **'Fuera de la zona segura'**
  String get semaforoFueraZona;

  /// No description provided for @envioMotivoFueraZona.
  ///
  /// In es, this message translates to:
  /// **'Salió de la zona segura'**
  String get envioMotivoFueraZona;

  /// No description provided for @envioMotivoBateriaReloj.
  ///
  /// In es, this message translates to:
  /// **'Al reloj le queda poca batería'**
  String get envioMotivoBateriaReloj;

  /// No description provided for @ubicHoyApagada.
  ///
  /// In es, this message translates to:
  /// **'Ubicación apagada'**
  String get ubicHoyApagada;

  /// No description provided for @ubicHoyApagadaSub.
  ///
  /// In es, this message translates to:
  /// **'Toca para ver cómo encenderla'**
  String get ubicHoyApagadaSub;

  /// No description provided for @ubicHoyEnCasa.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get ubicHoyEnCasa;

  /// No description provided for @ubicHoyFuera.
  ///
  /// In es, this message translates to:
  /// **'Fuera de casa desde las {hora}'**
  String ubicHoyFuera(String hora);

  /// No description provided for @ubicHoySinPosicion.
  ///
  /// In es, this message translates to:
  /// **'Sin posición desde las {hora}'**
  String ubicHoySinPosicion(String hora);

  /// No description provided for @ubicHoySinPosicionDia.
  ///
  /// In es, this message translates to:
  /// **'Sin posición desde el {fecha}, {hora}'**
  String ubicHoySinPosicionDia(String fecha, String hora);

  /// No description provided for @ubicHoySinNinguna.
  ///
  /// In es, this message translates to:
  /// **'Sin posición todavía'**
  String get ubicHoySinNinguna;

  /// No description provided for @ubicHoySinZona.
  ///
  /// In es, this message translates to:
  /// **'Sin zona segura'**
  String get ubicHoySinZona;

  /// No description provided for @ubicHoySinZonaSub.
  ///
  /// In es, this message translates to:
  /// **'Elige su casa en Ubicación'**
  String get ubicHoySinZonaSub;

  /// No description provided for @ubicHoyComprobando.
  ///
  /// In es, this message translates to:
  /// **'Comprobando su posición'**
  String get ubicHoyComprobando;

  /// No description provided for @ubicHoyUltima.
  ///
  /// In es, this message translates to:
  /// **'Última posición a las {hora}'**
  String ubicHoyUltima(String hora);

  /// No description provided for @ubicTitulo.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get ubicTitulo;

  /// No description provided for @ubicVispera.
  ///
  /// In es, this message translates to:
  /// **'El móvil de {alias}'**
  String ubicVispera(String alias);

  /// No description provided for @ubicAhora.
  ///
  /// In es, this message translates to:
  /// **'Ahora'**
  String get ubicAhora;

  /// No description provided for @ubicUltimaPosicion.
  ///
  /// In es, this message translates to:
  /// **'Última posición'**
  String get ubicUltimaPosicion;

  /// No description provided for @ubicPrecision.
  ///
  /// In es, this message translates to:
  /// **'A las {hora} · ± {metros} m'**
  String ubicPrecision(String hora, int metros);

  /// No description provided for @ubicBateria.
  ///
  /// In es, this message translates to:
  /// **'Batería del móvil: {n} %'**
  String ubicBateria(int n);

  /// No description provided for @ubicAbrirMapas.
  ///
  /// In es, this message translates to:
  /// **'Abrir en mapas'**
  String get ubicAbrirMapas;

  /// No description provided for @ubicMapasPie.
  ///
  /// In es, this message translates to:
  /// **'Se abre la app de mapas de este móvil con la posición. NEW-ERA no carga mapas de ningún servidor.'**
  String get ubicMapasPie;

  /// No description provided for @ubicLecturasHoy.
  ///
  /// In es, this message translates to:
  /// **'Posiciones de hoy'**
  String get ubicLecturasHoy;

  /// No description provided for @ubicSinLecturasHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy aún no hay posiciones.'**
  String get ubicSinLecturasHoy;

  /// No description provided for @ubicLecturaDetalle.
  ///
  /// In es, this message translates to:
  /// **'± {metros} m · {origen}'**
  String ubicLecturaDetalle(int metros, String origen);

  /// No description provided for @ubicLecturaDentro.
  ///
  /// In es, this message translates to:
  /// **'En casa'**
  String get ubicLecturaDentro;

  /// No description provided for @ubicLecturaFuera.
  ///
  /// In es, this message translates to:
  /// **'A {metros} m'**
  String ubicLecturaFuera(int metros);

  /// No description provided for @ubicOrigenApp.
  ///
  /// In es, this message translates to:
  /// **'con la app abierta'**
  String get ubicOrigenApp;

  /// No description provided for @ubicOrigenFondo.
  ///
  /// In es, this message translates to:
  /// **'con la app cerrada'**
  String get ubicOrigenFondo;

  /// No description provided for @ubicOrigenAlarma.
  ///
  /// In es, this message translates to:
  /// **'al sonar una alarma'**
  String get ubicOrigenAlarma;

  /// No description provided for @ubicOrigenAyuda.
  ///
  /// In es, this message translates to:
  /// **'al pedir ayuda'**
  String get ubicOrigenAyuda;

  /// No description provided for @ubicOrigenBusqueda.
  ///
  /// In es, this message translates to:
  /// **'búsqueda'**
  String get ubicOrigenBusqueda;

  /// No description provided for @ubicZonaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Zona segura'**
  String get ubicZonaTitulo;

  /// No description provided for @ubicZonaCasa.
  ///
  /// In es, this message translates to:
  /// **'Casa'**
  String get ubicZonaCasa;

  /// No description provided for @ubicZonaRadio.
  ///
  /// In es, this message translates to:
  /// **'Radio de {metros} m'**
  String ubicZonaRadio(int metros);

  /// No description provided for @ubicZonaSinElegir.
  ///
  /// In es, this message translates to:
  /// **'Sin elegir'**
  String get ubicZonaSinElegir;

  /// No description provided for @ubicUsarComoCasa.
  ///
  /// In es, this message translates to:
  /// **'Usar la posición actual de su móvil como casa'**
  String get ubicUsarComoCasa;

  /// No description provided for @ubicUsarSinPosicion.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay ninguna posición de su móvil.'**
  String get ubicUsarSinPosicion;

  /// No description provided for @ubicRadioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Radio'**
  String get ubicRadioTitulo;

  /// No description provided for @ubicRadioMetros.
  ///
  /// In es, this message translates to:
  /// **'{metros} m'**
  String ubicRadioMetros(int metros);

  /// No description provided for @ubicZonaPie.
  ///
  /// In es, this message translates to:
  /// **'Si sale de la zona, se avisa a todo el círculo. Para no avisar por una lectura mala hacen falta dos posiciones seguidas fuera, o una muy precisa claramente fuera.'**
  String get ubicZonaPie;

  /// No description provided for @ubicPermisoSiempre.
  ///
  /// In es, this message translates to:
  /// **'Su móvil la manda también con la app cerrada.'**
  String get ubicPermisoSiempre;

  /// No description provided for @ubicPermisoAbierta.
  ///
  /// In es, this message translates to:
  /// **'Su móvil solo la manda con la app abierta.'**
  String get ubicPermisoAbierta;

  /// No description provided for @ubicPerdidaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Si no la encontráis'**
  String get ubicPerdidaTitulo;

  /// No description provided for @ubicBuscar.
  ///
  /// In es, this message translates to:
  /// **'Buscarla ahora'**
  String get ubicBuscar;

  /// No description provided for @ubicBuscarSub.
  ///
  /// In es, this message translates to:
  /// **'Su móvil manda su posición cada minuto durante 30 minutos.'**
  String get ubicBuscarSub;

  /// No description provided for @ubicBuscando.
  ///
  /// In es, this message translates to:
  /// **'Buscando hasta las {hora}'**
  String ubicBuscando(String hora);

  /// No description provided for @ubicPararBusqueda.
  ///
  /// In es, this message translates to:
  /// **'Parar la búsqueda'**
  String get ubicPararBusqueda;

  /// No description provided for @ubicBuscarPie.
  ///
  /// In es, this message translates to:
  /// **'Su móvil recibe la petición al sincronizar: al momento si tiene la app abierta; con la app cerrada (Android), en su siguiente revisión.'**
  String get ubicBuscarPie;

  /// No description provided for @ubicVerFicha.
  ///
  /// In es, this message translates to:
  /// **'Ver la ficha para emergencias'**
  String get ubicVerFicha;

  /// No description provided for @ubicFichaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Ficha para emergencias'**
  String get ubicFichaTitulo;

  /// No description provided for @ubicFichaNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get ubicFichaNombre;

  /// No description provided for @ubicFichaMedicacion.
  ///
  /// In es, this message translates to:
  /// **'Medicación'**
  String get ubicFichaMedicacion;

  /// No description provided for @ubicFichaSinMedicacion.
  ///
  /// In es, this message translates to:
  /// **'Sin medicación anotada'**
  String get ubicFichaSinMedicacion;

  /// No description provided for @ubicFichaPosicion.
  ///
  /// In es, this message translates to:
  /// **'Última posición'**
  String get ubicFichaPosicion;

  /// No description provided for @ubicFichaPosicionValor.
  ///
  /// In es, this message translates to:
  /// **'{hora} · {lat}, {lon} (± {metros} m)'**
  String ubicFichaPosicionValor(
    String hora,
    String lat,
    String lon,
    int metros,
  );

  /// No description provided for @ubicFichaSinPosicion.
  ///
  /// In es, this message translates to:
  /// **'Sin posición'**
  String get ubicFichaSinPosicion;

  /// No description provided for @ubicLlamar112.
  ///
  /// In es, this message translates to:
  /// **'Llamar al 112'**
  String get ubicLlamar112;

  /// No description provided for @ubicLlamar112Titulo.
  ///
  /// In es, this message translates to:
  /// **'¿Llamar al 112?'**
  String get ubicLlamar112Titulo;

  /// No description provided for @ubicLlamar112Texto.
  ///
  /// In es, this message translates to:
  /// **'Se abrirá el teléfono de este móvil para llamar a emergencias. Ten a mano la ficha.'**
  String get ubicLlamar112Texto;

  /// No description provided for @ubicLlamar112Si.
  ///
  /// In es, this message translates to:
  /// **'Llamar'**
  String get ubicLlamar112Si;

  /// No description provided for @ubicApagar.
  ///
  /// In es, this message translates to:
  /// **'Apagar la ubicación'**
  String get ubicApagar;

  /// No description provided for @ubicApagarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Apagar la ubicación?'**
  String get ubicApagarTitulo;

  /// No description provided for @ubicApagarTexto.
  ///
  /// In es, this message translates to:
  /// **'El móvil de {alias} dejará de mandar su posición y cada móvil del círculo borrará las que tenga guardadas.'**
  String ubicApagarTexto(String alias);

  /// No description provided for @ubicApagarSi.
  ///
  /// In es, this message translates to:
  /// **'Apagar'**
  String get ubicApagarSi;

  /// No description provided for @ubicApagadaExplica.
  ///
  /// In es, this message translates to:
  /// **'La ubicación está apagada. Al encenderla, el móvil de {alias} manda su posición al círculo, cifrada, para saber si está en casa y avisar si sale.'**
  String ubicApagadaExplica(String alias);

  /// No description provided for @ubicEncender.
  ///
  /// In es, this message translates to:
  /// **'Encender la ubicación'**
  String get ubicEncender;

  /// No description provided for @ubicConsTitulo.
  ///
  /// In es, this message translates to:
  /// **'Permiso de ubicación'**
  String get ubicConsTitulo;

  /// No description provided for @ubicConsVispera.
  ///
  /// In es, this message translates to:
  /// **'Antes de encenderla'**
  String get ubicConsVispera;

  /// No description provided for @ubicConsEncabezado.
  ///
  /// In es, this message translates to:
  /// **'Ubicación del móvil de {alias}'**
  String ubicConsEncabezado(String alias);

  /// No description provided for @ubicConsQue.
  ///
  /// In es, this message translates to:
  /// **'Qué se recoge: la posición de su móvil (latitud, longitud y precisión) y su batería. Con la app abierta, cada 5 minutos; en Android con la app cerrada, en las revisiones de las tomas y las rondas; al sonar una alarma; al pedir ayuda; y, si la buscáis, cada minuto durante 30 minutos. Sin GPS continuo.'**
  String get ubicConsQue;

  /// No description provided for @ubicConsPara.
  ///
  /// In es, this message translates to:
  /// **'Para qué: saber si {alias} está en casa, avisar a todo el círculo si sale de la zona segura y ayudar a encontrarla.'**
  String ubicConsPara(String alias);

  /// No description provided for @ubicConsQuien.
  ///
  /// In es, this message translates to:
  /// **'Quién lo ve: solo los móviles de este círculo. Viaja cifrado por el cartero; el servidor no puede leerlo y los avisos de ntfy no llevan la posición.'**
  String get ubicConsQuien;

  /// No description provided for @ubicConsCuanto.
  ///
  /// In es, this message translates to:
  /// **'Cuánto se guarda: 7 días en cada móvil. Después se borra.'**
  String get ubicConsCuanto;

  /// No description provided for @ubicConsMapa.
  ///
  /// In es, this message translates to:
  /// **'Mapas: la app no carga mapas. «Abrir en mapas» pasa la posición a la app de mapas de tu móvil, solo cuando la tocas.'**
  String get ubicConsMapa;

  /// No description provided for @ubicConsApagar.
  ///
  /// In es, this message translates to:
  /// **'Cómo se apaga: en Ubicación, «Apagar la ubicación». Su móvil deja de mandarla y cada móvil borra las que tenga.'**
  String get ubicConsApagar;

  /// No description provided for @ubicConsPermiso.
  ///
  /// In es, this message translates to:
  /// **'Permiso del móvil: la próxima vez que se abra la app en el móvil de {alias}, pedirá el permiso de ubicación. En Android, para mandarla con la app cerrada hay que elegir «Permitir todo el tiempo».'**
  String ubicConsPermiso(String alias);

  /// No description provided for @ubicConsGuardar.
  ///
  /// In es, this message translates to:
  /// **'Se guarda este texto con el nombre de {nombre} y la fecha.'**
  String ubicConsGuardar(String nombre);

  /// No description provided for @ubicConsAcepto.
  ///
  /// In es, this message translates to:
  /// **'Acepto, soy {nombre}'**
  String ubicConsAcepto(String nombre);

  /// No description provided for @ubicConsAhoraNo.
  ///
  /// In es, this message translates to:
  /// **'Ahora no'**
  String get ubicConsAhoraNo;

  /// No description provided for @ubicApagadaPor.
  ///
  /// In es, this message translates to:
  /// **'{nombre} apagó la ubicación.'**
  String ubicApagadaPor(String nombre);

  /// No description provided for @fixResumenFueraZona.
  ///
  /// In es, this message translates to:
  /// **'{alias}: fuera de la zona segura'**
  String fixResumenFueraZona(String alias);

  /// No description provided for @mapaDescargarFila.
  ///
  /// In es, this message translates to:
  /// **'Descargar el mapa de tu zona'**
  String get mapaDescargarFila;

  /// No description provided for @mapaDescargarSub.
  ///
  /// In es, this message translates to:
  /// **'Una vez, y queda en este móvil. Al usarlo no se pide nada a ningún servidor.'**
  String get mapaDescargarSub;

  /// No description provided for @mapaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Mapa de tu zona'**
  String get mapaTitulo;

  /// No description provided for @mapaVispera.
  ///
  /// In es, this message translates to:
  /// **'Ubicación'**
  String get mapaVispera;

  /// No description provided for @mapaExplica.
  ///
  /// In es, this message translates to:
  /// **'Elige tu comunidad. El mapa se descarga una sola vez y se guarda en este móvil; al moverlo o ampliarlo no se conecta a nada, así ningún servidor ve por dónde se mueve. La lista es la de todas las comunidades: no dice dónde vivís.'**
  String get mapaExplica;

  /// No description provided for @mapaWeb.
  ///
  /// In es, this message translates to:
  /// **'En la web no se guarda el mapa. Descárgalo desde la app del móvil.'**
  String get mapaWeb;

  /// No description provided for @mapaEnEsteMovil.
  ///
  /// In es, this message translates to:
  /// **'En este móvil'**
  String get mapaEnEsteMovil;

  /// No description provided for @mapaInstaladoSub.
  ///
  /// In es, this message translates to:
  /// **'{tamano} · guardado en este móvil'**
  String mapaInstaladoSub(String tamano);

  /// No description provided for @mapaBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar el mapa'**
  String get mapaBorrar;

  /// No description provided for @mapaBorrarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Borrar el mapa?'**
  String get mapaBorrarTitulo;

  /// No description provided for @mapaBorrarTexto.
  ///
  /// In es, this message translates to:
  /// **'Se borra el mapa de este móvil. Podéis volver a descargarlo cuando queráis.'**
  String get mapaBorrarTexto;

  /// No description provided for @mapaBorrarSi.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get mapaBorrarSi;

  /// No description provided for @mapaComunidades.
  ///
  /// In es, this message translates to:
  /// **'Comunidades'**
  String get mapaComunidades;

  /// No description provided for @mapaComunidadesPie.
  ///
  /// In es, this message translates to:
  /// **'Mapas con datos de OpenStreetMap. Al elegir otra comunidad se sustituye la que haya.'**
  String get mapaComunidadesPie;

  /// No description provided for @mapaCargando.
  ///
  /// In es, this message translates to:
  /// **'Cargando la lista…'**
  String get mapaCargando;

  /// No description provided for @mapaReintentar.
  ///
  /// In es, this message translates to:
  /// **'Volver a intentarlo'**
  String get mapaReintentar;

  /// No description provided for @mapaErrorRed.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido descargar. Comprueba la conexión y vuelve a intentarlo: seguirá donde se quedó.'**
  String get mapaErrorRed;

  /// No description provided for @mapaErrorHuella.
  ///
  /// In es, this message translates to:
  /// **'El archivo descargado no coincide con el publicado y se ha borrado. Vuelve a intentarlo.'**
  String get mapaErrorHuella;

  /// No description provided for @mapaErrorIndice.
  ///
  /// In es, this message translates to:
  /// **'La lista de mapas no se ha podido leer.'**
  String get mapaErrorIndice;

  /// No description provided for @mapaAMedias.
  ///
  /// In es, this message translates to:
  /// **'{tamano} · descargado {porcentaje} %, toca para seguir'**
  String mapaAMedias(String tamano, int porcentaje);

  /// No description provided for @mapaDescargando.
  ///
  /// In es, this message translates to:
  /// **'Descargando… {porcentaje} %'**
  String mapaDescargando(int porcentaje);

  /// No description provided for @mapaComprobando.
  ///
  /// In es, this message translates to:
  /// **'Comprobando el archivo…'**
  String get mapaComprobando;

  /// No description provided for @mapaPausar.
  ///
  /// In es, this message translates to:
  /// **'Pausar'**
  String get mapaPausar;

  /// No description provided for @mapaActual.
  ///
  /// In es, this message translates to:
  /// **'Este es el mapa guardado'**
  String get mapaActual;

  /// No description provided for @mapaMegas.
  ///
  /// In es, this message translates to:
  /// **'{n} MB'**
  String mapaMegas(String n);

  /// No description provided for @mapaFilaInstalado.
  ///
  /// In es, this message translates to:
  /// **'Mapa: {nombre}'**
  String mapaFilaInstalado(String nombre);

  /// No description provided for @mapaFilaInstaladoSub.
  ///
  /// In es, this message translates to:
  /// **'Cambiar o borrar el mapa'**
  String get mapaFilaInstaladoSub;

  /// No description provided for @mapaRastroTitulo.
  ///
  /// In es, this message translates to:
  /// **'Recorrido en el mapa'**
  String get mapaRastroTitulo;

  /// No description provided for @mapaRastro6h.
  ///
  /// In es, this message translates to:
  /// **'Últimas 6 h'**
  String get mapaRastro6h;

  /// No description provided for @mapaRastroHoy.
  ///
  /// In es, this message translates to:
  /// **'Todo hoy'**
  String get mapaRastroHoy;

  /// No description provided for @mapaCentrarElla.
  ///
  /// In es, this message translates to:
  /// **'Centrar en su última posición'**
  String get mapaCentrarElla;

  /// No description provided for @mapaCentrarCasa.
  ///
  /// In es, this message translates to:
  /// **'Centrar en casa'**
  String get mapaCentrarCasa;

  /// No description provided for @mapaAtribucion.
  ///
  /// In es, this message translates to:
  /// **'© OpenStreetMap'**
  String get mapaAtribucion;

  /// No description provided for @mapaAtribucionSemantica.
  ///
  /// In es, this message translates to:
  /// **'Datos del mapa © colaboradores de OpenStreetMap. Abre la licencia.'**
  String get mapaAtribucionSemantica;

  /// No description provided for @mapaEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'Mapa con su última posición, la zona de casa y el recorrido'**
  String get mapaEtiqueta;

  /// No description provided for @mapaPie.
  ///
  /// In es, this message translates to:
  /// **'Mantén pulsado en el mapa para poner ahí la casa.'**
  String get mapaPie;

  /// No description provided for @mapaFijarCasaTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Poner aquí la casa?'**
  String get mapaFijarCasaTitulo;

  /// No description provided for @mapaFijarCasaTexto.
  ///
  /// In es, this message translates to:
  /// **'El centro de la zona segura pasa a este punto del mapa, con el mismo radio.'**
  String get mapaFijarCasaTexto;

  /// No description provided for @mapaFijarCasaSi.
  ///
  /// In es, this message translates to:
  /// **'Poner aquí'**
  String get mapaFijarCasaSi;

  /// No description provided for @mapaNoAbre.
  ///
  /// In es, this message translates to:
  /// **'No se ha podido abrir el mapa guardado. Bórralo y vuelve a descargarlo.'**
  String get mapaNoAbre;

  /// No description provided for @mapaFuera.
  ///
  /// In es, this message translates to:
  /// **'Su última posición está fuera del mapa guardado.'**
  String get mapaFuera;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
