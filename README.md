# NovaDrive

Aplicación Flutter para conductores de plataformas de movilidad que reúne el seguimiento de ingresos, gastos, turnos, vehículo y metas. Proyecto de portafolio de Ingeniería de Sistemas de **Kevin Stiven Hermosa Maya** ([Kevinmaya97](https://github.com/Kevinmaya97)).

## Funcionalidades implementadas

- Configuración inicial de país, moneda, unidad de combustible y plataformas.
- Panel con resumen financiero, meta diaria, actividad reciente y mantenimientos pendientes.
- Registro de viajes, gastos, combustible y mantenimientos; cálculo de comisiones, cargos, impuestos y retenciones según los datos ingresados.
- Turnos con inicio, pausa, reanudación, cierre y meta diaria.
- Historial financiero con filtros, gráficos e informes estadísticos.
- Perfil del vehículo, kilometraje, historial y planificación de mantenimiento con recordatorios locales.
- Metas de ahorro y aportes.
- Calculadora de rentabilidad y lectura OCR de capturas elegidas de la galería en dispositivos compatibles.
- Configuración de plataformas y tarifas; anuncios de prueba de Google Mobile Ads en Android.

Los datos operativos se guardan **localmente** en SQLite. No hay cuentas de usuario ni sincronización en la nube. OCR, notificaciones y anuncios dependen de capacidades nativas y no están disponibles en web.

## Tecnologías

| Área | Tecnología |
| --- | --- |
| Interfaz | Flutter, Dart, Material UI |
| Estado y navegación | Riverpod, GoRouter |
| Persistencia | Drift y SQLite (nativo y WebAssembly) |
| Gráficos | fl_chart |
| OCR | Google ML Kit Text Recognition e image_picker |
| Recordatorios | flutter_local_notifications, timezone |
| Anuncios de prueba | google_mobile_ads |
| Pruebas | flutter_test |

## Arquitectura

```text
lib/
├── main.dart       # Inicialización, proveedores y rutas
├── core/           # Tema, configuración regional, cálculos y widgets
├── data/           # Esquema Drift, migraciones y conexión SQLite
└── features/       # Pantallas organizadas por dominio funcional
```

Riverpod conecta pantallas y proveedores de datos. Drift administra el esquema y sus migraciones; SQLite se ejecuta de forma nativa en dispositivos y mediante WASM en web. GoRouter organiza el flujo de configuración inicial y la navegación principal.

## Instalación y ejecución

**Requisitos:** Flutter SDK con Dart compatible con `^3.14.0`; Android SDK para Android o un navegador compatible para web. Verifica el entorno con `flutter doctor`.

```bash
git clone https://github.com/Kevinmaya97/NovaDrive.git
cd NovaDrive
flutter pub get
flutter run
```

Para elegir destino, ejecuta `flutter devices` y `flutter run -d <id>`. La versión web requiere `web/sqlite3.wasm` y `web/drift_worker.dart.js`, incluidos en el proyecto. Para pruebas: `flutter test`.

El código Drift generado está en `lib/data/nova_database.g.dart`. Tras modificar el esquema: `dart run build_runner build --delete-conflicting-outputs`.

## Uso de IA y transparencia

La funcionalidad de OCR usa Google ML Kit para reconocer texto en una imagen seleccionada por el usuario. No es un asistente generativo ni el código envía los datos financieros a un modelo de lenguaje.

Se utilizó asistencia de IA para preparar esta documentación y revisar exclusiones y posibles secretos antes de publicar. Las funcionalidades descritas se contrastaron con el código. No hay evidencia verificable en este directorio para atribuir a IA otras partes del desarrollo; el autor puede completar este apartado con usos previos que pueda confirmar.

## Seguridad y publicación

`.gitignore` excluye credenciales, claves privadas, almacenes de firma, bases de datos locales y compilaciones. Los IDs de Google Mobile Ads del código son **identificadores públicos de prueba**, no secretos. La configuración Android actual firma `release` con una clave de depuración y no está preparada para distribución en tiendas.

Antes de publicar, revisa los archivos preparados para el primer commit y vuelve a analizar el historial si importas commits de otra copia. Al iniciar esta preparación no existía un repositorio Git local; el repositorio recién inicializado no tiene commits ni historial previo.

## Autor

**Kevin Stiven Hermosa Maya** · [Kevinmaya97](https://github.com/Kevinmaya97) · Repositorio previsto: [NovaDrive](https://github.com/Kevinmaya97/NovaDrive.git).
