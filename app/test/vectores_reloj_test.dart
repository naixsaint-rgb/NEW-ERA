// Vectores de prueba compartidos con el reloj (watch/NewEraNucleo).
//
// Con una clave de círculo FIJA de prueba y nonces FIJOS, el código Dart real
// del proyecto produce el token, el tema de aviso, los ulid y los sobres
// cifrados. El paquete Swift del reloj comprueba que deriva, descifra y
// vuelve a cifrar lo mismo byte a byte.
//
// - Sin variable de entorno: comprueba que el JSON guardado sigue saliendo
//   igual del código Dart (un cambio en el cifrado rompe la CI).
// - Con `GENERAR_VECTORES_RELOJ=1`: lo vuelve a escribir.
//   `GENERAR_VECTORES_RELOJ=1 flutter test test/vectores_reloj_test.dart`
//
// NADA de esto es de nadie: la clave, los ids y los textos son inventados y
// solo sirven para pruebas.

import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart' as crypto;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:newera/core/avisos/canal_avisos.dart';
import 'package:newera/core/cripto/cifrado_sobres.dart';
import 'package:newera/core/cripto/tema_aviso.dart';
import 'package:newera/core/db/base_datos.dart';
import 'package:newera/core/sync/config_sync.dart';
import 'package:newera/core/sync/evento_en_sobre.dart';
import 'package:newera/core/sync/fichas.dart';
import 'package:newera/core/sync/sobre_cifrado.dart';
import 'package:newera/core/sync/supabase_transport.dart';
import 'package:safety_core/safety_core.dart';

/// SOLO PARA PRUEBAS. 32 bytes al azar, fijos. No es la clave de nadie.
const _clavePrueba =
    '9b068fcf176269423e2644b8635d1f1d6ffe4a4d3f18b3dd9bf52e7d9a507781';
const _circulo = 'circulo-prueba-reloj';
const _persona = 'persona-prueba';
const _reloj = 'reloj-prueba';
const _miembros = ['familiar-prueba-1', 'familiar-prueba-2'];
const _config = ConfigSync(
  url: 'https://ejemplo.supabase.co',
  claveAnonima: 'clave-anon-de-prueba',
);

final _ruta = File(
  '../watch/NewEraNucleo/Tests/NewEraNucleoTests/vectores.json',
);

/// Azar que devuelve una lista fija (para los ulid).
final class _AzarFijo implements Random {
  _AzarFijo(this._valores);
  final List<int> _valores;
  var _i = 0;

  @override
  int nextInt(int max) => _valores[_i++ % _valores.length] % max;

  @override
  bool nextBool() => nextInt(2) == 1;

  @override
  double nextDouble() => nextInt(1000) / 1000;
}

/// Nonce fijo número [n]: 12 bytes distintos para cada sobre.
List<int> _nonce(int n) => List.generate(12, (i) => (n * 16 + i) & 0xff);

Future<String> _hkdfHex(String info) async {
  final k = await Hkdf(hmac: Hmac.sha256(), outputLength: 32).deriveKey(
    secretKey: SecretKey(hexABytes(_clavePrueba)),
    info: utf8.encode(info),
  );
  return bytesAHex(await k.extractBytes());
}

/// Peticiones REST que hace el transporte Dart de verdad (supabase-dart).
Future<List<Map<String, Object?>>> _peticionesRest(String token) async {
  final vistas = <http.Request>[];
  final t = SupabaseTransport(
    config: _config,
    circuloId: _circulo,
    remitente: _reloj,
    circuloToken: () async => token,
    clienteHttp: MockClient((r) async {
      vistas.add(r);
      final cuerpo =
          r.method == 'GET' && r.url.queryParameters['select'] == 'ulid'
          ? '[{"ulid":"$_ulidRest"}]'
          : r.method == 'GET'
          ? '[]'
          : '';
      return http.Response(
        cuerpo,
        r.method == 'POST' ? 201 : 200,
        request: r,
        headers: {'content-type': 'application/json'},
      );
    }),
    avisos: (_, _) => const Stream<void>.empty(),
    sondeo: const Duration(hours: 1),
    intentos: 1,
  );
  await t.enviar([
    SobreCifrado(
      ulid: _ulidRest,
      circuloId: _circulo,
      versionClave: 1,
      nonce: Uint8List.fromList(_nonce(9)),
      contenido: Uint8List.fromList(List.generate(20, (i) => i)),
    ),
  ]);
  final sub = t.recibidos(desde: 41).listen((_) {});
  for (var i = 0; i < 50 && vistas.length < 3; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  await sub.cancel();
  await t.desconectar();
  const cabeceras = [
    'apikey',
    'Authorization',
    SupabaseTransport.cabeceraToken,
    'Prefer',
    'Content-Type',
    'Accept-Profile',
    'Content-Profile',
  ];
  String? cabecera(http.Request r, String n) {
    for (final MapEntry(:key, :value) in r.headers.entries) {
      if (key.toLowerCase() == n.toLowerCase()) return value;
    }
    return null;
  }

  return [
    for (final r in vistas)
      {
        'metodo': r.method,
        'url': r.url.toString(),
        'ruta': r.url.path,
        'consulta': r.url.queryParameters,
        'cabeceras': {
          for (final n in cabeceras)
            if (cabecera(r, n) != null) n: cabecera(r, n),
        },
        'cuerpo': r.method == 'POST' ? jsonDecode(r.body) : null,
      },
  ];
}

const _ulidRest = '01KQ0000000000000000000000';

Future<Map<String, Object?>> _generar() async {
  final llaves = await LlavesCirculo.derivar(_clavePrueba);

  // Eventos de ejemplo, con el mismo formato que la app.
  final base = DateTime.utc(2026, 12, 19, 9, 0).millisecondsSinceEpoch;
  final eventos = <(String, String, String?, Map<String, Object?>, int)>[
    (
      'ficha_creada de un medicamento (con comillas y acentos)',
      TipoEvento.fichaCreada.nombre,
      'med-prueba-1',
      {
        'tipo': TipoFicha.medicamento.nombre,
        'fila': FilasFicha.medicamento(
          Medicamento(
            id: 'med-prueba-1',
            personaId: _persona,
            nombre: 'Medicamento de prueba 5 mg',
            nombreParaPersona: 'La "blanca" pequeña',
            forma: 'comprimido',
            color: 'blanco',
            fotoPastillaId: 'foto-prueba-1',
            creadoEn: base - 86400000,
          ),
        ),
      },
      base - 86400000,
    ),
    (
      'ficha_creada de una versión de pauta',
      TipoEvento.fichaCreada.nombre,
      'pauta-prueba-1-v1',
      {
        'tipo': TipoFicha.pauta.nombre,
        'fila': FilasFicha.pauta(
          Pauta(
            id: 'pauta-prueba-1-v1',
            pautaId: 'pauta-prueba-1',
            version: 1,
            medicamentoId: 'med-prueba-1',
            personaId: _persona,
            dosis: '1 comprimido',
            horas: jsonEncode(['09:00', '21:00']),
            diasSemana: DiasSemana.todos,
            compartimento: 'mañana',
            comprobacion: TipoComprobacion.foto.nombre,
            segundosVideo: 10,
            zonaHoraria: 'Europe/Madrid',
            vigenteDesde: base - 86400000,
            activa: true,
            creadaPor: _miembros.first,
            creadaEn: base - 86400000,
          ),
        ),
      },
      base - 86400000 + 1000,
    ),
    (
      'ficha_creada de una foto (bytes inventados)',
      TipoEvento.fichaCreada.nombre,
      'foto-prueba-1',
      {
        'tipo': TipoFicha.foto.nombre,
        'fila': FilasFicha.foto('foto-prueba-1', (
          bytes: Uint8List.fromList(List.generate(24, (i) => 255 - i)),
          mime: 'image/jpeg',
        ), base - 86400000),
      },
      base - 86400000 + 2000,
    ),
    (
      'toma_confirmada desde el reloj',
      TipoEvento.tomaConfirmada.nombre,
      'pauta-prueba-1_20261219_0900',
      {'origen': 'reloj'},
      base + 60000,
    ),
    (
      'pregunta_respondida',
      TipoEvento.preguntaRespondida.nombre,
      'ronda_20261219_1000',
      {
        'ronda': 'ronda_20261219_1000',
        'tipo': 'estado',
        'respuesta': 'bien',
        'tiempo_ms': 4200,
        'origen': 'reloj',
        'pregunta_id': 'pregunta-prueba-1',
      },
      base + 3600000 + 30000,
    ),
    (
      'ayuda_pedida (payload vacío)',
      TipoEvento.ayudaPedida.nombre,
      null,
      const {},
      base + 7200000,
    ),
    (
      'ubicacion_registrada con batería',
      TipoEvento.ubicacionRegistrada.nombre,
      _persona,
      LecturaUbicacion.payload(
        lat: 40.0,
        lon: -3.654321,
        precision: 12.5,
        origen: OrigenUbicacion.ayuda,
        bateria: 57,
      ),
      base + 7200000 + 5000,
    ),
    (
      'aviso_enviado',
      TipoEvento.avisoEnviado.nombre,
      'pauta-prueba-1_20261219_0900',
      {
        'tipo': MotivoAviso.tomaSinConfirmar.nombre,
        'miembroId': _miembros.first,
        'canal': 'ntfy',
        'resultado': ResultadoAviso.enviado.nombre,
        'escalon': 1,
      },
      base + 7200000 + 10000,
    ),
  ];

  final relojSobres = RelojFijo(DateTime.utc(2026));
  final sobres = <Map<String, Object?>>[];
  for (final (i, (descripcion, tipo, sujeto, payload, cuando))
      in eventos.indexed) {
    relojSobres.fijar(DateTime.fromMillisecondsSinceEpoch(cuando, isUtc: true));
    final ulid = Ulid.generar(
      relojSobres,
      _AzarFijo(List.generate(16, (k) => (k * 3 + i * 11) % 32)),
    );
    final e = Evento(
      ulid: ulid,
      circuloId: _circulo,
      autor: i < 3 ? _miembros.first : _persona,
      dispositivo: i < 3 ? 'movil-familiar-prueba' : _reloj,
      tipo: tipo,
      sujeto: sujeto,
      ocurridoEn: cuando,
      registradoEn: cuando + 7,
      payload: jsonEncode(payload),
    );
    final claro = EventoEnSobre.codificar(e);
    final sellado = await CifradoSobres.cifrar(
      claro,
      llaves: llaves,
      ulid: ulid,
      nonceFijo: _nonce(i + 1),
    );
    sobres.add({
      'descripcion': descripcion,
      'ulid': ulid,
      'version_clave': llaves.version,
      'remitente': e.dispositivo,
      'nonce': base64Encode(sellado.nonce),
      'contenido': base64Encode(sellado.contenido),
      'claro_base64': base64Encode(claro),
      'evento': {
        'ulid': e.ulid,
        'circuloId': e.circuloId,
        'autor': e.autor,
        'dispositivo': e.dispositivo,
        'tipo': e.tipo,
        'sujeto': e.sujeto,
        'ocurridoEn': e.ocurridoEn,
        'registradoEn': e.registradoEn,
        'payload': e.payload,
        'corrigeA': e.corrigeA,
      },
    });
  }

  // ULID: hora fija y azar fijo, con el código de safety_core. Van después
  // de los sobres y a una hora posterior: `Ulid` recuerda el último
  // milisegundo y, si la hora no avanza, incrementa en vez de sortear.
  final reloj = RelojFijo(DateTime.utc(2026, 12, 19, 12, 0, 0, 123));
  final azar1 = List.generate(16, (i) => (i * 7 + 3) % 32);
  final azar2 = List.generate(16, (i) => (31 - i * 5) % 32);
  final u1 = Ulid.generar(reloj, _AzarFijo(azar1));
  // Mismo milisegundo: monótono (incrementa el azar anterior).
  final u2 = Ulid.generar(reloj, _AzarFijo(azar2));
  reloj.avanzar(const Duration(milliseconds: 1));
  final u3 = Ulid.generar(reloj, _AzarFijo(azar2));
  final ulids = [
    {
      'tiempo_ms': reloj.ahora().millisecondsSinceEpoch - 1,
      'aleatorios': azar1,
      'ulid': u1,
    },
    {
      'tiempo_ms': reloj.ahora().millisecondsSinceEpoch - 1,
      'aleatorios': azar2,
      'mismo_milisegundo_que_el_anterior': true,
      'ulid': u2,
    },
    {
      'tiempo_ms': reloj.ahora().millisecondsSinceEpoch,
      'aleatorios': azar2,
      'ulid': u3,
    },
  ];

  return {
    'comentario':
        'SOLO PARA PRUEBAS. Generado por app/test/vectores_reloj_test.dart '
        '(GENERAR_VECTORES_RELOJ=1). Clave, ids y textos inventados.',
    'clave_circulo': _clavePrueba,
    'version_clave': llaves.version,
    'circulo_id': _circulo,
    'token': llaves.token,
    'clave_sobres': await _hkdfHex('newera/v1/sobres/aes-256-gcm'),
    'clave_clips': await _hkdfHex('newera/v1/clips/aes-256-gcm'),
    'canal_realtime': SupabaseTransport.temaAvisos(llaves.token),
    'temas_aviso': [
      for (final m in _miembros)
        {'miembro_id': m, 'tema': await TemaAviso.derivar(_clavePrueba, m)},
    ],
    'ntfy': {
      'servidor': 'https://ntfy.sh',
      'cuerpo': TextoAviso.cuerpo,
      'titulo': TextoAviso.titulo,
      'etiquetas': TextoAviso.etiquetas,
      'enlace': TextoAviso.enlace,
    },
    'formato_evento': EventoEnSobre.formato,
    'bloque': EventoEnSobre.bloque,
    'ulids': ulids,
    'sobres': sobres,
    'rest': {
      'url': _config.url,
      'clave_anon': _config.claveAnonima,
      'remitente': _reloj,
      'peticiones': await _peticionesRest(llaves.token),
    },
  };
}

void main() {
  late Map<String, Object?> generado;

  setUpAll(() async {
    generado = await _generar();
    if (Platform.environment['GENERAR_VECTORES_RELOJ'] == '1') {
      await _ruta.parent.create(recursive: true);
      await _ruta.writeAsString(
        '${const JsonEncoder.withIndent('  ').convert(generado)}\n',
      );
    }
  });

  test('el JSON del reloj coincide con el código Dart de ahora', () async {
    final guardado = jsonDecode(await _ruta.readAsString());
    // Ida y vuelta por JSON para comparar tipos iguales (listas y mapas).
    expect(guardado, jsonDecode(jsonEncode(generado)));
  });

  test('las derivaciones del vector son las del código', () async {
    expect(
      generado['token'],
      await _hkdfHex('newera/v1/token-servidor'),
      reason: 'el HKDF del vector debe ser el de LlavesCirculo',
    );
    expect(
      generado['canal_realtime'],
      'aviso_${crypto.sha256.convert(utf8.encode(generado['token']! as String))}',
    );
  });

  test('cada sobre del vector se abre con el código Dart', () async {
    final llaves = await LlavesCirculo.derivar(_clavePrueba);
    for (final s
        in (generado['sobres']! as List).cast<Map<String, Object?>>()) {
      final claro = await CifradoSobres.descifrar(
        nonce: base64Decode(s['nonce']! as String),
        contenido: base64Decode(s['contenido']! as String),
        llaves: llaves,
        ulid: s['ulid']! as String,
      );
      expect(claro, isNotNull);
      expect(claro!.length % EventoEnSobre.bloque, 0);
      final e = EventoEnSobre.decodificar(claro)!;
      expect(e.ulid, s['ulid']);
      // Con otro ulid como dato asociado no se abre.
      expect(
        await CifradoSobres.descifrar(
          nonce: base64Decode(s['nonce']! as String),
          contenido: base64Decode(s['contenido']! as String),
          llaves: llaves,
          ulid: _ulidRest,
        ),
        isNull,
      );
    }
  });
}
