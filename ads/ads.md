# Resumen de Implementación de Anuncios (Google Mobile Ads)

La aplicación utiliza Google AdMob a través del paquete `google_mobile_ads` para monetizar o mostrar anuncios. Se han implementado dos formatos de anuncios principales: **Banners** e **Intersticiales** (anuncios de pantalla completa).

Toda la lógica de los anuncios está encapsulada en el archivo `lib/ad_helper.dart`. A continuación, se detallan los pasos de la implementación:

## 1. Dependencias (`pubspec.yaml`)
Se incluye el paquete oficial de Google para anuncios en Flutter:
- `google_mobile_ads: ^5.0.0`
- Adicionalmente, el proyecto Android está configurado para permitir mediación con Unity Ads (`com.google.ads.mediation:unity` en el archivo `app/build.gradle.kts`), aunque actualmente predominan los bloques publicitarios de prueba de Google.

## 2. Configuración en Android (`AndroidManifest.xml`)
Para que AdMob funcione, se debe declarar el ID de la aplicación (`APPLICATION_ID`) en el manifiesto dentro de la etiqueta `<application>`:
```xml
<meta-data
    android:name="com.google.android.gms.ads.APPLICATION_ID"
    android:value="ca-app-pub-4149126787831881~9951393703"/>
```

## 3. Inicialización Global (`main.dart`)
Antes de crear cualquier anuncio, el SDK de Google Mobile Ads debe inicializarse. Esto ocurre en el método `main()`, asegurándose de no ejecutarlo en versiones Web:
```dart
if (!kIsWeb) {
  MobileAds.instance.initialize();
  InterstitialAdManager.loadAd(); // Precarga el primer anuncio de pantalla completa
}
```

## 4. Anuncios tipo Banner (`BannerAdWidget` en `ad_helper.dart`)
Se creó un widget reutilizable (StatefulWidget) llamado `BannerAdWidget` que se encarga de:
- **Cargar**: Utiliza un ID de bloque de prueba (`ca-app-pub-4149126787831881/7924830310`).
- **Escuchar Estado**: Implementa `BannerAdListener` para saber si el anuncio cargó con éxito o falló (haciendo un `dispose` en caso de fallo para liberar memoria).
- **Mostrar**: Si el anuncio se cargó correctamente, retorna un `Container` con el tamaño exacto del banner que envuelve al `AdWidget`.
- **Limpiar Memoria**: Al destruir el widget (ej: cambiar de pantalla), se llama a `_bannerAd?.dispose()`.

Esta estructura permite simplemente instanciar `const BannerAdWidget()` en cualquier parte de la interfaz donde se desee que aparezca un banner.

## 5. Anuncios Intersticiales (`InterstitialAdManager` en `ad_helper.dart`)
Para los anuncios de pantalla completa, se diseñó una clase estática llamada `InterstitialAdManager`, pensada para estar disponible globalmente sin necesidad de instanciar la clase o amarrarla a la interfaz gráfica.

Sus funciones son:
- **`loadAd()`**: Realiza la petición precargando el anuncio usando un ID de prueba (`ca-app-pub-4149126787831881/8980506088`). Se guarda en la variable estática `_interstitialAd`.
- **`showAd()`**: Muestra el anuncio en la pantalla, solo si ya estaba cargado previamente.
- **Recarga Automática**: Al cerrar el anuncio (`onAdDismissedFullScreenContent`) o al fallar su muestra (`onAdFailedToShowFullScreenContent`), automáticamente se limpia la memoria (`dispose`) y se manda a llamar un nuevo `loadAd()` para que el siguiente esté listo en segundo plano.

*(Nota: Todos los identificadores (IDs) de los bloques de anuncios actualmente en el código están marcados como IDs de prueba (Test IDs) y pertenecen a la cuenta del desarrollador. Para salir a producción real deben cambiarse por los IDs definitivos desde el panel de AdMob.)*
