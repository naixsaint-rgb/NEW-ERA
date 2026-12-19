// Vectores de horario compartidos con el reloj (watch/NewEraNucleo,
// `horarios.json`): zonas, tomas previstas, rondas del control por horas y
// destinatarios de los avisos, calculados con el código Dart real.
//
// - Sin variable de entorno: comprueba que el JSON guardado sigue saliendo
//   igual.
// - Con `GENERAR_VECTORES_RELOJ=1`: lo vuelve a escribir.
//   `GENERAR_VECTORES_RELOJ=1 dart test test/vectores_horarios_reloj_test.dart`
//
// Todo es inventado y solo para pruebas.

import 'dart:convert';
import 'dart:io';

import 'package:safety_core/safety_core.dart';
import 'package:test/test.dart';

final _ruta = File(
  '../../../watch/NewEraNucleo/Tests/NewEraNucleoTests/horarios.json',
);

int _ms(DateTime d) => d.millisecondsSinceEpoch;

/// Una pauta de prueba en el formato de fila de la ficha (`FilasFicha.pauta`)
/// y como `PautaVersion`.
({Map<String, Object?> fila, PautaVersion version}) _pauta({
  required String id,
  required String pautaId,
  required int version,
  required List<String> horas,
  required String zona,
  required DateTime vigenteDesde,
  bool activa = true,
  int dias = 127,
}) => (
  fila: {
    'id': id,
    'pauta_id': pautaId,
    'version': version,
    'medicamento_id': 'med-prueba',
    'persona_id': 'persona-prueba',
    'dosis': '1',
    'horas': jsonEncode(horas),
    'dias_semana': dias,
    'compartimento': null,
    'voz_id': null,
    'comprobacion': 'video',
    'segundos_video': 10,
    'zona_horaria': zona,
    'vigente_desde': _ms(vigenteDesde),
    'activa': activa,
    'motivo': null,
    'creada_por': 'familiar-prueba-1',
    'creada_en': _ms(vigenteDesde),
  },
  version: PautaVersion(
    id: id,
    pautaId: pautaId,
    version: version,
    medicamentoId: 'med-prueba',
    horas: horas,
    zonaHoraria: zona,
    vigenteDesde: vigenteDesde,
    activa: activa,
    diasSemana: dias,
  ),
);

Map<String, Object?> _generar() {
  inicializarZonas();
  final zonas = [
    for (final c in [
      ('Europe/Madrid', 2026, 12, 19, 9, 0),
      ('Europe/Madrid', 2026, 3, 29, 2, 30), // no existe
      ('Europe/Madrid', 2026, 10, 25, 2, 30), // se repite
      ('Europe/Madrid', 2026, 7, 1, 0, 0),
      ('Atlantic/Canary', 2026, 3, 29, 1, 30), // no existe
      ('America/New_York', 2026, 11, 1, 1, 30), // se repite
      ('Australia/Sydney', 2026, 10, 4, 2, 15), // no existe
      ('UTC', 2028, 2, 29, 23, 59),
    ])
      {
        'zona': c.$1,
        'anio': c.$2,
        'mes': c.$3,
        'dia': c.$4,
        'hora': c.$5,
        'minuto': c.$6,
        'utc': _ms(horaLocalAUtc(c.$1, c.$2, c.$3, c.$4, c.$5, c.$6)),
      },
  ];
  final fechas = [
    for (final c in [
      ('Europe/Madrid', DateTime.utc(2026, 12, 31, 23, 30)),
      ('Europe/Madrid', DateTime.utc(2026, 6, 30, 21, 59)),
      ('America/New_York', DateTime.utc(2027, 1, 1, 3)),
      ('Australia/Sydney', DateTime.utc(2026, 12, 19, 14)),
    ])
      () {
        final f = fechaLocalDe(c.$1, c.$2);
        return {
          'zona': c.$1,
          'utc': _ms(c.$2),
          'anio': f.anio,
          'mes': f.mes,
          'dia': f.dia,
        };
      }(),
  ];

  final a = _pauta(
    id: 'v-a1',
    pautaId: 'pauta-a',
    version: 1,
    horas: ['09:00', '21:00'],
    zona: 'Europe/Madrid',
    vigenteDesde: DateTime.utc(2026, 3, 1),
  );
  final a2 = _pauta(
    id: 'v-a2',
    pautaId: 'pauta-a',
    version: 2,
    horas: ['08:30', '14:00', '21:00'],
    zona: 'Europe/Madrid',
    vigenteDesde: DateTime.utc(2026, 3, 28, 12),
  );
  final b = _pauta(
    id: 'v-b1',
    pautaId: 'pauta-b',
    version: 1,
    horas: ['02:30'],
    zona: 'Europe/Madrid',
    vigenteDesde: DateTime.utc(2026, 1, 1),
    dias: 1 | 64, // lunes y domingo
  );
  final c = _pauta(
    id: 'v-c1',
    pautaId: 'pauta-c',
    version: 1,
    horas: ['10:00'],
    zona: 'Europe/Madrid',
    vigenteDesde: DateTime.utc(2026, 1, 1),
    activa: false,
  );
  final pautas = [a, a2, b, c];
  final casosTomas = <Map<String, Object?>>[];
  for (final (desde, hasta) in [
    (DateTime.utc(2026, 3, 27), DateTime.utc(2026, 3, 30)), // cambio de hora
    (DateTime.utc(2026, 10, 24), DateTime.utc(2026, 10, 26, 12)),
    (DateTime.utc(2026, 12, 19, 8), DateTime.utc(2026, 12, 21, 8)),
  ]) {
    casosTomas.add({
      'desde': _ms(desde),
      'hasta': _ms(hasta),
      'tomas': [
        for (final t in proximasTomas(
          versiones: [for (final p in pautas) p.version],
          desde: desde,
          hasta: hasta,
        ))
          {
            'id': t.id,
            'pautaVersionId': t.pautaVersionId,
            'previstaPara': _ms(t.previstaPara),
            'fechaLocal': t.fechaLocal,
            'horaLocal': t.horaLocal,
          },
      ],
    });
  }

  final casosRondas = <Map<String, Object?>>[];
  for (final (ajustes, desde, hasta, tomas) in [
    (
      AjustesControl.porDefecto,
      DateTime.utc(2026, 12, 19, 7),
      DateTime.utc(2026, 12, 20, 23),
      [DateTime.utc(2026, 12, 19, 9, 5), DateTime.utc(2026, 12, 19, 9, 20)],
    ),
    (
      AjustesControl(
        desde: 10,
        hasta: 20,
        cadaHoras: 3,
        activoDesde: DateTime.utc(2026, 3, 29, 9),
      ),
      DateTime.utc(2026, 3, 28),
      DateTime.utc(2026, 3, 31),
      [DateTime.utc(2026, 3, 30, 17, 50)],
    ),
    (
      AjustesControl(desde: 8, hasta: 22, cadaHoras: 2),
      DateTime.utc(2026, 10, 24, 20),
      DateTime.utc(2026, 10, 26),
      [DateTime.utc(2026, 10, 25, 20, 55)],
    ),
    (
      AjustesControl(activado: false),
      DateTime.utc(2026, 12, 19),
      DateTime.utc(2026, 12, 20),
      <DateTime>[],
    ),
  ]) {
    casosRondas.add({
      'ajustes': {
        'activado': ajustes.activado,
        'desde_hora': ajustes.desde,
        'hasta_hora': ajustes.hasta,
        'cada_horas': ajustes.cadaHoras,
        'activo_desde': ajustes.activoDesde == null
            ? null
            : _ms(ajustes.activoDesde!),
        'modificado_en': 0,
      },
      'zona': 'Europe/Madrid',
      'desde': _ms(desde),
      'hasta': _ms(hasta),
      'tomas': [for (final t in tomas) _ms(t)],
      'rondas': [
        for (final r in rondasControl(
          ajustes: ajustes,
          zona: 'Europe/Madrid',
          desde: desde,
          hasta: hasta,
          tomas: tomas,
        ))
          {
            'id': r.id,
            'fechaLocal': r.fechaLocal,
            'horaLocal': r.horaLocal,
            'enPunto': _ms(r.enPunto),
            'hora': _ms(r.hora),
          },
      ],
    });
  }

  final casosDest = <Map<String, Object?>>[];
  for (final familiares in <List<FamiliarAviso>>[
    [],
    [(id: 'f1', orden: null), (id: 'f2', orden: null)],
    [(id: 'f1', orden: 2), (id: 'f2', orden: null), (id: 'f3', orden: 1)],
    [(id: 'f1', orden: 1)],
    [(id: 'f1', orden: 3), (id: 'f2', orden: 3)],
  ]) {
    casosDest.add({
      'familiares': [
        for (final f in familiares) {'id': f.id, 'orden': f.orden},
      ],
      'por_puesto': familiaresPorPuesto(familiares),
      'escalones': {
        for (final e in [0, 1, 2, 3])
          '$e': destinatariosDeEscalon(familiares, e),
      },
    });
  }

  return {
    'zonas': zonas,
    'fechas': fechas,
    'pautas': [for (final p in pautas) p.fila],
    'tomas': casosTomas,
    'rondas': casosRondas,
    'destinatarios': casosDest,
    'motivos': {for (final m in MotivoAviso.values) m.nombre: m.prioridad},
  };
}

void main() {
  late Map<String, Object?> generado;

  setUpAll(() async {
    generado = _generar();
    if (Platform.environment['GENERAR_VECTORES_RELOJ'] == '1') {
      await _ruta.parent.create(recursive: true);
      await _ruta.writeAsString(
        '${const JsonEncoder.withIndent('  ').convert(generado)}\n',
      );
    }
  });

  test('los horarios del reloj coinciden con el código Dart de ahora', () {
    final guardado = jsonDecode(_ruta.readAsStringSync());
    expect(guardado, jsonDecode(jsonEncode(generado)));
  });
}
