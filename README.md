# Rally de la Independencia AR (Caliente-Frío)

Práctica 7 de la unidad 3: ejercicio guiado de TDD con un juego de realidad aumentada, con Flutter.

- Alumno: Oscar Manuel Ayala Ortiz
- N.C. 1225100784, grupo GTID244
- Materia: Desarrollo de Aplicaciones Móviles
- Docente: Anastacio Rodríguez García

## Qué es

Hay personajes de la Independencia escondidos en el centro de Dolores. Con el radar y el "frío o caliente" se buscan, y a menos de 15 m se contesta su pregunta para atraparlos. Si fallas dos veces, el personaje huye. El progreso se guarda en un álbum.

## Cómo se hizo

El código y las pruebas siguen las rondas del manual. La lógica está separada de las pantallas, por eso se prueba sin teléfono.

## Rondas

| Ronda | Tema del manual |
|---|---|
| 0 | Preparar el taller |
| 1 | Diseña el juego antes de programarlo |
| 2 | Geometría de la Tierra (con una función nueva) |
| 3 | Los personajes y sus preguntas |
| 4 | Esconder personajes: azar que se puede probar |
| 5 | Radar y "frío o caliente" |
| 6 | El motor de realidad aumentada |
| 7 | Las reglas del juego (la clase Partida) |
| 8 | Guardar el progreso (álbum) |
| 9 | Fuentes de posición y brújula (reales y simuladas) |
| 10 | El ViewModel del juego |
| 11 | Las pantallas |
| 12 | Prueba de campo, balanceo y seguridad |

## Cambios y decisiones

- Corregí dos pruebas del manual: `geo_test` comparaba 0° con 360° como si fueran distintos y `radar_test` revisaba la temperatura en el sentido contrario.
- `withOpacity` se cambió por `withValues`.
- `camera` subió de 0.11 a 0.12.2, porque con la anterior el APK no compilaba con el Gradle actual.
- La prueba de campo de la última ronda (caminar por el centro con el teléfono) está pendiente; hasta ahora se probó la lógica y el modo demo.

## Rojo y verde

El código ya estaba terminado, así que el rojo se provocó cambiando temporalmente una línea, que se indica en cada ronda. Después se regresó la línea original y se volvió a correr el archivo.

### geo_test.dart

**Cambio para provocar el fallo** en `geo.dart`: `final d = metros / _radioTierra;` se cambió por `final d = 2 * metros / _radioTierra;`.

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r1_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r1_verde.png)

### aparicion_test.dart

**Cambio para provocar el fallo** en `aparicion.dart`: `destino(centro, random.nextDouble() * 360, distancia)` se cambió por `destino(centro, random.nextDouble() * 360, distancia + max)`.

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r2_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r2_verde.png)

### radar_test.dart

**Cambio para provocar el fallo** en `radar.dart`: `metros <= 15` se cambió por `metros <= 5`.

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r3_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r3_verde.png)

### motor_ar_test.dart

**Cambio para provocar el fallo** en `motor_ar.dart`: se quitó `if (d > radioMax) continue;`

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r4_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r4_verde.png)

### partida_test.dart

**Cambio para provocar el fallo** en `partida.dart`: `puntosSegundoIntento = 50` se cambió por `puntosSegundoIntento = 100`.

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r5_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r5_verde.png)

### rally_viewmodel_test.dart

**Cambio para provocar el fallo** en `rally_viewmodel.dart`: se quitó `await _almacen.guardarCapturados(partida.capturados);`

**ROJO** – La prueba falla

![Rojo](evidencia/tdd/r6_rojo.png)

**VERDE** – Se revierte el cambio y las pruebas pasan

![Verde](evidencia/tdd/r6_verde.png)

## Carpetas

```
lib/datos/almacen_prefs.dart
lib/datos/fuentes_reales.dart
lib/datos/fuentes_simuladas.dart
lib/dominio/almacen.dart
lib/dominio/aparicion.dart
lib/dominio/catalogo.dart
lib/dominio/excepciones.dart
lib/dominio/fuentes.dart
lib/dominio/geo.dart
lib/dominio/motor_ar.dart
lib/dominio/partida.dart
lib/dominio/personaje.dart
lib/dominio/radar.dart
lib/main.dart
lib/presentacion/fondo_camara.dart
lib/presentacion/pantalla_coleccion.dart
lib/presentacion/pantalla_inicio.dart
lib/presentacion/pantalla_rally.dart
lib/presentacion/radar_widget.dart
lib/presentacion/rally_viewmodel.dart
test/aparicion_test.dart
test/ayudas.dart
test/geo_test.dart
test/motor_ar_test.dart
test/partida_test.dart
test/radar_test.dart
test/rally_viewmodel_test.dart
tool/capturas_test.dart
```

## Cómo correrlo

```
flutter pub get
flutter test
flutter run
```

## Pruebas

`flutter analyze` no marca problemas y `flutter test` pasa las {tot} pruebas:

![flutter test](evidencia/flutter_test.png)

## Capturas

Se generaron con `flutter test tool/capturas_test.dart --update-goldens`, que dibuja las pantallas reales de la app con datos de prueba; no son de un teléfono.

| Inicio | Radar y frío o caliente | Álbum |
|---|---|---|
| ![Inicio](evidencia/01_inicio.png) | ![Radar y frío o caliente](evidencia/02_rally.png) | ![Álbum](evidencia/03_album.png) |
