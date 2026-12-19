import 'dart:developer' as developer;

import 'package:flutter/services.dart';

import '../../contexto.dart';
import '../../cripto/almacen_seguro.dart';
import '../../sync/config_sync.dart';

/// Lo que el iPhone de la persona pasa a su Apple Watch para que funcione
/// solo: la clave del círculo, los ids y dónde está el cartero. El reloj
/// guarda la clave en su llavero (`watch/NewEraReloj/Llavero.swift`).
final class DatosReloj {
  const DatosReloj({
    required this.claveHex,
    required this.versionClave,
    required this.circuloId,
    required this.personaId,
    required this.url,
    required this.claveAnonima,
    required this.dispositivo,
    required this.zonaHoraria,
  });

  /// Versión del formato que lee el reloj (`DatosEmparejamiento.formato`).
  static const formato = '1';

  final String claveHex;
  final int versionClave;
  final String circuloId;
  final String personaId;
  final String url;
  final String claveAnonima;

  /// Id de este iPhone en los eventos: el reloj lo usa como señal de vida.
  final String dispositivo;
  final String zonaHoraria;

  /// Todo como texto, con las claves que lee
  /// `DatosEmparejamiento(diccionario:)` en Swift.
  Map<String, String> get mapa => {
    'f': formato,
    'clave': claveHex,
    'versionClave': '$versionClave',
    'circuloId': circuloId,
    'personaId': personaId,
    'url': url,
    'claveAnon': claveAnonima,
    'dispositivo': dispositivo,
    'zona': zonaHoraria,
  };

  /// Los datos de este móvil, o nulo si no hay clave del círculo (demo web)
  /// o el cartero no está configurado: sin ellos el reloj no puede hacer
  /// nada.
  static Future<DatosReloj?> leer({
    required AlmacenSeguro almacen,
    required ContextoApp contexto,
    required ConfigSync config,
  }) async {
    if (!config.valida) return null;
    final clave = await almacen.leer(ClavesAlmacen.circuloClave);
    if (clave == null || !RegExp(r'^[0-9a-fA-F]{64}$').hasMatch(clave)) {
      return null;
    }
    final version =
        int.tryParse(
          await almacen.leer(ClavesAlmacen.circuloClaveVersion) ?? '',
        ) ??
        1;
    return DatosReloj(
      claveHex: clave.toLowerCase(),
      versionClave: version,
      circuloId: contexto.circuloId,
      personaId: contexto.personaId,
      url: config.urlLimpia,
      claveAnonima: config.claveAnonima.trim(),
      dispositivo: contexto.dispositivoId,
      zonaHoraria: contexto.zonaHoraria,
    );
  }
}

/// Cómo acabó el envío al reloj.
enum EnvioReloj {
  /// En la cola de WatchConnectivity: llega cuando el reloj esté cerca.
  enviado,

  /// No hay Apple Watch emparejado o no tiene la app.
  sinReloj,

  /// Esta plataforma no tiene reloj (Android, web, tests) o el canal falló.
  noDisponible,
}

/// Enlace con la app del reloj.
abstract interface class EnlaceReloj {
  Future<EnvioReloj> enviar(DatosReloj datos);
}

/// Sin reloj: Android, web y tests.
final class EnlaceRelojNulo implements EnlaceReloj {
  const EnlaceRelojNulo();

  @override
  Future<EnvioReloj> enviar(DatosReloj datos) async => EnvioReloj.noDisponible;
}

/// iPhone: `MethodChannel('newera/reloj')`, lado nativo en
/// `ios/Runner/RelojCanal.swift` (WatchConnectivity).
///
/// - `enviar` `{f, clave, versionClave, circuloId, personaId, url,
///   claveAnon, dispositivo, zona}` (todo texto) -> `{ok: bool, motivo?:
///   "sin_reloj" | "sin_app" | "sin_sesion"}`.
final class EnlaceRelojCanal implements EnlaceReloj {
  EnlaceRelojCanal([MethodChannel? canal])
    : _canal = canal ?? const MethodChannel(nombreCanal);

  static const nombreCanal = 'newera/reloj';

  final MethodChannel _canal;

  @override
  Future<EnvioReloj> enviar(DatosReloj datos) async {
    try {
      final r = await _canal.invokeMapMethod<String, Object?>(
        'enviar',
        datos.mapa,
      );
      if (r?['ok'] == true) return EnvioReloj.enviado;
      return EnvioReloj.sinReloj;
    } on PlatformException catch (e) {
      developer.log('enviar: ${e.code}', name: 'newera.reloj');
      return EnvioReloj.noDisponible;
    } on MissingPluginException {
      return EnvioReloj.noDisponible;
    }
  }
}
