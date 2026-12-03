// Genera las capturas del README con las fuentes reales.
//   flutter test tool/capturas_test.dart --update-goldens
// Las imágenes quedan en evidencia/.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dolores_rally/datos/fuentes_simuladas.dart';
import 'package:dolores_rally/dominio/almacen.dart';
import 'package:dolores_rally/dominio/catalogo.dart';
import 'package:dolores_rally/presentacion/pantalla_coleccion.dart';
import 'package:dolores_rally/presentacion/pantalla_inicio.dart';
import 'package:dolores_rally/presentacion/pantalla_rally.dart';
import 'package:dolores_rally/presentacion/rally_viewmodel.dart';
import 'dart:math' as math;

Future<void> _cargarFuentes() async {
  final dir = '${Platform.environment['FLUTTER_ROOT']}/bin/cache/artifacts/material_fonts';
  ByteData leer(String f) => ByteData.view(File(f).readAsBytesSync().buffer);
  final roboto = FontLoader('Roboto');
  for (final f in ['regular', 'medium', 'bold', 'light']) {
    roboto.addFont(Future.value(leer('$dir/roboto-$f.ttf')));
  }
  await roboto.load();
  await (FontLoader('MaterialIcons')
        ..addFont(Future.value(leer('$dir/materialicons-regular.otf'))))
      .load();
  // Emojis de Windows
  await (FontLoader('Emoji')..addFont(Future.value(leer('C:/Windows/Fonts/seguiemj.ttf')))).load();
}

Widget _app(Widget pantalla, Color color) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: color, fontFamily: 'Roboto', fontFamilyFallback: const ['Emoji']),
      home: pantalla,
    );

Future<void> _abrir(WidgetTester t, Widget pantalla, Color color) async {
  t.view.physicalSize = const Size(824, 1830);
  t.view.devicePixelRatio = 2;
  addTearDown(t.view.reset);
  await t.pumpWidget(_app(pantalla, color));
  await _esperar(t);
}

Future<void> _esperar(WidgetTester t) async {
  for (var i = 0; i < 5; i++) {
    await t.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 60)));
    await t.pump(const Duration(milliseconds: 300));
  }
}

Future<void> _foto(String nombre) =>
    expectLater(find.byType(MaterialApp), matchesGoldenFile('../evidencia/$nombre.png'));

void main() {
  setUpAll(_cargarFuentes);

  testWidgets('inicio', (t) async {
    await _abrir(t, const PantallaInicio(), Colors.green);
    await _foto('01_inicio');
  });
  testWidgets('rally', (t) async {
    await _abrir(t, PantallaRally(crearVm: () => RallyViewModel(
        posicion: PosicionSimulada(plazaPrincipal), brujula: BrujulaSimulada(),
        almacen: AlmacenMemoria(), personajes: personajes, centro: plazaPrincipal,
        random: math.Random(7))), Colors.green);
    await _foto('02_rally');
  });
  testWidgets('album', (t) async {
    final a = AlmacenMemoria();
    await a.guardarCapturados({personajes[0].id, personajes[1].id});
    await a.guardarMejorPuntaje(150);
    await _abrir(t, PantallaColeccion(almacen: a, personajes: personajes), Colors.green);
    await _foto('03_album');
  });
}
