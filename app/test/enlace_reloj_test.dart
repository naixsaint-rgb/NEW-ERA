import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:newera/core/contexto.dart';
import 'package:newera/core/cripto/almacen_seguro.dart';
import 'package:newera/core/plataforma/reloj/enlace_reloj.dart';
import 'package:newera/core/sync/config_sync.dart';

/// Fija el contrato del canal `newera/reloj` que leen
/// `ios/Runner/RelojCanal.swift` y `DatosEmparejamiento(diccionario:)` en el
/// reloj. Todo inventado.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const canal = MethodChannel(EnlaceRelojCanal.nombreCanal);
  final mensajero =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final llamadas = <MethodCall>[];
  const clave =
      '9B068FCF176269423E2644B8635D1F1D6FFE4A4D3F18B3DD9BF52E7D9A507781';
  const contexto = ContextoApp(
    circuloId: 'circulo-prueba',
    personaId: 'persona-prueba',
    dispositivoId: 'iphone-prueba',
    plataforma: 'ios',
  );
  const config = ConfigSync(
    url: 'https://ejemplo.supabase.co/',
    claveAnonima: 'anon-prueba ',
  );

  tearDown(() {
    mensajero.setMockMethodCallHandler(canal, null);
    llamadas.clear();
  });

  Future<AlmacenSeguro> almacenCon(String? c, {String? version}) async {
    final a = AlmacenSeguroMemoria();
    if (c != null) await a.escribir(ClavesAlmacen.circuloClave, c);
    if (version != null) {
      await a.escribir(ClavesAlmacen.circuloClaveVersion, version);
    }
    return a;
  }

  test('lee los datos del almacén y del cartero, todo como texto', () async {
    final d = await DatosReloj.leer(
      almacen: await almacenCon(clave, version: '2'),
      contexto: contexto,
      config: config,
    );
    expect(d!.mapa, {
      'f': '1',
      'clave': clave.toLowerCase(),
      'versionClave': '2',
      'circuloId': 'circulo-prueba',
      'personaId': 'persona-prueba',
      'url': 'https://ejemplo.supabase.co',
      'claveAnon': 'anon-prueba',
      'dispositivo': 'iphone-prueba',
      'zona': 'Europe/Madrid',
    });
  });

  test('sin clave o sin cartero no hay nada que mandar', () async {
    expect(
      await DatosReloj.leer(
        almacen: await almacenCon(null),
        contexto: contexto,
        config: config,
      ),
      isNull,
    );
    expect(
      await DatosReloj.leer(
        almacen: await almacenCon('corta'),
        contexto: contexto,
        config: config,
      ),
      isNull,
    );
    expect(
      await DatosReloj.leer(
        almacen: await almacenCon(clave),
        contexto: contexto,
        config: const ConfigSync(),
      ),
      isNull,
    );
  });

  test('enviar llama al canal con el mapa y lee la respuesta', () async {
    mensajero.setMockMethodCallHandler(canal, (c) async {
      llamadas.add(c);
      return {'ok': llamadas.length == 1};
    });
    final d = (await DatosReloj.leer(
      almacen: await almacenCon(clave),
      contexto: contexto,
      config: config,
    ))!;
    expect(await EnlaceRelojCanal().enviar(d), EnvioReloj.enviado);
    expect(llamadas.single.method, 'enviar');
    expect(llamadas.single.arguments, d.mapa);
    expect(await EnlaceRelojCanal().enviar(d), EnvioReloj.sinReloj);
  });

  test('un fallo del canal o sin plugin no rompe nada', () async {
    final d = (await DatosReloj.leer(
      almacen: await almacenCon(clave),
      contexto: contexto,
      config: config,
    ))!;
    mensajero.setMockMethodCallHandler(canal, (c) async {
      throw PlatformException(code: 'sin_sesion');
    });
    expect(await EnlaceRelojCanal().enviar(d), EnvioReloj.noDisponible);
    mensajero.setMockMethodCallHandler(canal, null);
    expect(await EnlaceRelojCanal().enviar(d), EnvioReloj.noDisponible);
    expect(await const EnlaceRelojNulo().enviar(d), EnvioReloj.noDisponible);
  });
}
