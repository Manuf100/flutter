# Resumen de Implementación de Notificaciones

La aplicación utiliza el paquete `flutter_unified_messaging` junto con Firebase Cloud Messaging (FCM) para el envío y manipulación de múltiples notificaciones push de forma unificada.

A continuación, los 4 pasos clave que se implementaron para que funcionen las notificaciones:

## 1. Dependencias (`pubspec.yaml`)
Se incluyeron los paquetes correspondientes:
- `firebase_core`: Para integrar la plataforma de Firebase.
- `flutter_unified_messaging`: Paquete simplificado encargado de la recepción de mensajes y el enrutamiento.

## 2. Permisos y Configuración de Android (`AndroidManifest.xml`)
Se agregó el permiso fundamental para versiones modernas de Android (Android 13+):
- `<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />` (Linea de codigo 3)
Esto asegura que la aplicación pueda solicitar mostrar alertas visuales al usuario.

## 3. Inicialización Global (`main.dart`)
Dentro del método `main()`, antes de levantar la interfaz de la aplicación e ignorando plataformas no soportadas (ej. Web con `if (!kIsWeb)`), se procede a inicializar los dos servicios clave:
```dart
await Firebase.initializeApp();
await FlutterUnifiedMessaging.instance.initialize();
```

## 4. Escucha y Enrutamiento de Pantallas (`main.dart` -> `initState`)
En el `_MyAppState`, se pone a la aplicación a "escuchar" la llegada de notificaciones llamando a `FlutterUnifiedMessaging.instance.listen()`. Esto incluye:

- **Navegación inteligente (`DefaultNotificationNavigationHandler`)**: Se define un mapa de rutas (`typeRouteMap`) que detecta de qué tipo es la notificación y abre la pantalla adecuada automáticamente:
  - Tipo `'evangelio'` ➡️ Abre la vista de Evangelio (`EvangelioScreen`)
  - Tipo `'oraciones'` ➡️ Abre la vista de Oraciones (`ListaOracionesScreen`)
  - Tipo `'telefono'` ➡️ Abre la vista de Teléfonos Misioneros (`TelefonoScreen`)
  Si no coincide ninguna, abre la vista principal (`MainSceneScreen`).
- **Manejo de estado**: Funciones `onNotificationReceived` para manejar notificaciones mientras se usa la app, y `onTokenRefresh` para saber cuándo se actualiza el token identificador del dispositivo (FCM Token).

---


## 5. Configuración de Gradle para Android (`build.gradle.kts` y `app/build.gradle.kts`)
Para que las notificaciones de Firebase funcionen en Android, fue necesario configurar correctamente los archivos Gradle usando la sintaxis de Kotlin (`.kts`).

### En `android/build.gradle.kts` (Nivel de Proyecto)
Se agregó el plugin de Google Services en el bloque `plugins`, pero configurado para **no** aplicarse globalmente (`apply false`), sino solo donde se requiera:
```kotlin
plugins {
    // Agrega la dependencia para el plugin de Google services
    id("com.google.gms.google-services") version "4.4.1" apply false
}
```

### En `android/app/build.gradle.kts` (Nivel de Aplicación)
Se realizaron tres ajustes principales:

1. **Aplicar el Plugin de Google Services**: Al final del bloque `plugins`, se habilitó el plugin necesario para conectar con Firebase:
```kotlin
plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
    // Este plugin es vital para Firebase y FCM
    id("com.google.gms.google-services")
}
```

2. **Soporte para Java 11 (Desugaring)**: El paquete unificado de notificaciones y algunas dependencias de Firebase modernas pueden utilizar funciones de Java que requieren _Core Library Desugaring_ en versiones más antiguas de Android. Por eso se habilitó en `compileOptions` y se agregó su dependencia:
```kotlin
compileOptions {
    isCoreLibraryDesugaringEnabled = true
    sourceCompatibility = JavaVersion.VERSION_11
    targetCompatibility = JavaVersion.VERSION_11
}

// ... más abajo en dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
```

3. **Dependencias adicionales de Firebase**: Se aseguraron las librerías necesarias de Firebase (y Google Analytics) en el bloque `dependencies`:
```kotlin
dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
    implementation(platform("com.google.firebase:firebase-bom:34.10.0"))
    implementation("com.google.firebase:firebase-analytics")
}
```
*(El uso de `firebase-bom` asegura que todas las librerías de Firebase mantengan versiones compatibles entre sí).*
