# HuertApp

Aplicación móvil educativa sobre huertos, desarrollada con **Flutter** para Android (y con configuración base para iOS). Enseña qué es un huerto, qué tipos existen, cómo crearlo, qué cultivar y cómo cuidarlo. Está pensada para que sea fácil de usar, incluso para adultos mayores: letra grande, botones amplios y lectura del contenido en voz alta.


- **Repositorio:** https://github.com/Maunix35/HuertApp
- **Nombre del paquete Dart:** `huert_app`

---

## Contenido de la aplicación

Pantalla principal con cuatro secciones:

| Sección | Archivo | Qué contiene |
|---|---|---|
| Conoce tu huerto | `lib/conocetuhuerto.dart` | ¿Qué es un huerto?, tipos de huertos, "Toma en cuenta" y herramientas |
| Crea tu huerto | `lib/crear_huerto.dart` | Guía para armar un huerto (sustrato, macetas, etc.) |
| Guía de cultivos | `lib/cultivos_guia.dart` | Fichas de cada cultivo (ajo, cebolla, chile, cilantro, rábano, tomate) |
| Cuidados | `lib/cuidado_huerto.dart` | Riego, plagas, repelentes, salud y prevención |


### Funciones principales


- **Tarjetas deslizables** con título, descripción e imagen, con indicadores de página.
- **Lectura en voz alta** de cada tarjeta (botón con ícono de bocina). La voz se detiene al cambiar de tarjeta o salir de la pantalla.

---

## Requisitos

- Flutter y Dart. 
Flutter 3.47.0 • channel stable • https://github.com/flutter/flutter.git
Framework • revision 4cf2416426 (4 months ago) • 2026-08-11 11:53:49 -0700
Engine • hash 59d54a2b2896a6bbf356c94b7fac7b9e235bdacd (revision 5f77625673)
(3 months ago) • 2026-08-11 16:38:36.000Z
Tools • Dart 3.13.0 • DevTools 2.60.0
- Android Studio o VS Code con las extensiones de Flutter y Dart.
- Un teléfono Android o un emulador.

## Cómo ejecutar

```bash
git clone https://github.com/Maunix35/HuertApp.git
cd HuertApp
flutter pub get
flutter run
```

Para ver problemas del entorno: `flutter doctor`.

---

## Estructura del proyecto

```
lib/
├── main.dart                 # Punto de entrada; abre IntroScreen
├── intro_screen.dart         # Logo -> institución -> pantalla principal
├── conocetuhuerto.dart       # Menú "Conoce tu huerto"
├── crear_huerto.dart         # Sección "Crea tu huerto"
├── cultivos_guia.dart        # Menú de la guía de cultivos
├── cuidado_huerto.dart       # Menú "Cuidados"
├── plagas.dart               # Sección de plagas
├── repelentes.dart           # Sección de repelentes
├── salud.dart                # Sección de salud
├── cultivos/                 # Una pantalla por cultivo (ajo, cebolla, ...)
├── info/                     # Pantallas de contenido (qué es un huerto, riego, ...)
├── plagas/                   # Pantallas de cada plaga
├── repelentes/               # Pantallas de cada repelente
├── widgets/                  # Componentes reutilizables
│   ├── app_button.dart       # Botón cuadrado con emoji y texto
│   ├── custom_app_bar.dart   # Barra superior (texto o imagen)
│   ├── info_card.dart        # Tarjeta de información
│   └── carousel_dots.dart    # Puntos indicadores del carrusel
└── styles/
    ├── app_colors.dart       # Colores (greenapp, etc.)
    ├── app_text_styles.dart  # Estilos de texto de toda la app
    ├── huerto_info.dart      # Modelo de datos de una tarjeta
    └── tts_service.dart      # Servicio de voz (flutter_tts)

assets/images/                # Logos e imágenes de las tarjetas
```

---

## Dependencias importantes

| Paquete | Para qué se usa |
|---|---|
| `flutter_tts` | Lectura en voz alta (idioma `es-MX`) |
| `auto_size_text` | Ajusta el tamaño del texto de los botones para que no se corte |
| `flutter_native_splash` (dev) | Pantalla de arranque nativa de Android |
| `flutter_launcher_icons` (dev) | Ícono de la app |

Las imágenes deben estar declaradas en `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/images/
```

---

## Cómo agregar o modificar contenido

### Estilos centralizados

Tamaño, peso y color del texto se controlan en `lib/styles/app_text_styles.dart` (`titulo`, `descripcion`, `boton`, `appBarTitle`). Al cambiar un valor ahí, cambia en todas las tarjetas y pantallas.

### Agregar una tarjeta

Cada pantalla de contenido tiene una lista `_textos` de objetos `HuertoInfo`:

```dart
HuertoInfo(
  titulo: 'Riego por goteo',
  descripcion: 'Texto de la tarjeta.',
  imagen: 'assets/images/riego.png',
),
```

Campos de `HuertoInfo`:

| Campo | Descripción |
|---|---|
| `titulo` | Título. Si va vacío (`''`), no se muestra. |
| `descripcion` | Texto principal. Admite `\n` para saltos de línea. |
| `imagen` | Ruta del asset. Si va vacía o falla la carga, se muestra un ícono de relleno. |
| `alineacion` | Opcional. `TextAlign.left`, `center`, etc. Por defecto, centrado. |


### Lectura en voz alta

El servicio está en `lib/styles/tts_service.dart` y es compartido por toda la app:

- `TtsService.speak(texto)` detiene cualquier lectura anterior y empieza una nueva.
- `TtsService.stop()` la detiene.

Cada pantalla con tarjetas llama a `TtsService.stop()` en `onPageChanged` y en `dispose()`. Al crear una pantalla nueva con tarjetas, repite este patrón para que la voz no siga sonando al salir.

### Agregar una pantalla nueva

1. Duplica una pantalla existente de `lib/info/` o `lib/cultivos/` y cambia su lista `_textos` y el título.
2. Agrega un `AppButton` en el menú correspondiente que navegue a la nueva pantalla con `Navigator.push`.

**TODO:** revisar que estos pasos coincidan con cómo están armados los menús actuales.

### Barra superior

`CustomAppBar` acepta:

```dart
const CustomAppBar(title: 'Mi título')                        // texto
const CustomAppBar(titleImage: 'assets/images/title.png',     // imagen
                   title: 'HuertApp', showBack: false)
```

---


## Accesibilidad

La app busca ser cómoda para personas mayores. Criterios aplicados:

- Letra grande y buen contraste (ajustable en `app_text_styles.dart`).
- Botones amplios en los menús.
- Lectura en voz alta de todas las tarjetas.

**Pendiente sugerido:** evaluar la app con las pautas WCAG 2.2 (nivel AA) y, si es posible, probarla con usuarios adultos mayores.

---

## Problemas conocidos y pendientes

- **iOS:** existe la configuración base, pero no se ha probado en dispositivos iOS.

---





