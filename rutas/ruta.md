# Resumen de Implementación de Rutas (Navegación)

La aplicación utiliza el sistema tradicional de **Rutas Nombradas** (Named Routes) provisto de forma nativa por Flutter a través del widget `MaterialApp`. Este enfoque permite navegar entre pantallas utilizando identificadores de texto (Strings) en lugar de instanciar las vistas repetidamente.

Toda la definición centralizada de las rutas se encuentra en el archivo `lib/helpers/routes.dart`.

## 1. Declaración de Nombres de Rutas
Como buena práctica, en lugar de escribir los nombres ("textos fijos" o *magic strings*) cada vez que se quiere navegar, cada pantalla (Screen) define su propio nombre como una constante estática. Por ejemplo, dentro de `MainSceneScreen`:
```dart
static const routName = '/main_scene';
```
*(Se repite el mismo patrón en el resto de los archivos dentro de la carpeta `lib/views/`).*

## 2. El Mapa Central de Rutas (`routes.dart`)
En el archivo `lib/helpers/routes.dart` se define una variable global de tipo `Map<String, WidgetBuilder>` que asocia el identificador de texto con la pantalla real a la que le corresponde navegar:

```dart
final Map<String, WidgetBuilder> routes = {
  MainSceneScreen.routName: (context) => const MainSceneScreen(),
  ListaCancionesScreen.routName: (context) => const ListaCancionesScreen(),
  EvangelioScreen.routName: (context) => EvangelioScreen(),
  // ... y así sucesivamente para todas las vistas de la app
};
```
Esta centralización facilita el mantenimiento, ya que si se agrega una pantalla nueva, solo hay que importar la vista aquí y agregar una línea al diccionario.

## 3. Integración en `main.dart`
En el archivo principal `lib/main.dart`, el widget raíz `MaterialApp` es el que recibe la configuración de navegación para que todo el árbol de widgets sea consciente de las rutas disponibles.

```dart
return MaterialApp(
  // ...
  navigatorKey: navigatorKey,         // Para navegación sin BuildContext (útil en notificaciones)
  routes: routes,                     // Se le inyecta el mapa importado desde helpers/routes.dart
  initialRoute: MainSceneScreen.routName, // La pantalla principal al abrir la app
);
```

### Funciones Clave de la Implementación:

1. **`initialRoute`**: Determina de forma automática cuál es la primera vista en mostrarse sin necesidad de usar la propiedad `home`. En este caso es `MainSceneScreen`.
2. **`navigatorKey`**: Es una variable global declarada en `main.dart` (`final navigatorKey = GlobalKey<NavigatorState>();`). Esta llave permite acceder al navegador (`Navigator`) desde lugares **donde no hay un `BuildContext` disponible**, lo cual es vital, por ejemplo, para abrir pantallas específicas cuando el usuario interactúa con una *Notificación Push* estando en segundo plano.
3. **Navegación dentro de la app (`pushNamed`)**: A nivel código, en lugar de usar comandos como `Navigator.push(...)` y construir la vista a mano, a lo largo de la app simplemente se usa:
   ```dart
   Navigator.pushNamed(context, ListaCancionesScreen.routName);
   ```

## 4. El "Hub" de Navegación (`main_scene_screen.dart`)
El archivo `lib/views/main_scene_screen.dart` actúa como el menú principal o "centro de mando" de la aplicación. Su rol dentro del sistema de rutas es fundamental:

- **Estructura de Menú**: Construye una lista de botones personalizados (`BotonMenu`) donde cada uno representa una sección de la aplicación.
- **Implementación de Rutas**: Cada botón tiene un evento `onTap` que ejecuta la navegación hacia la ruta correspondiente usando *Named Routes*.
  ```dart
  BotonMenu(
    name: "CANCIONERO",
    onTap: () => Navigator.of(context).pushNamed(ListaCancionesScreen.routName),
  ),
  ```
De esta manera, `main_scene_screen.dart` es el componente visual que pone en práctica el diseño de rutas definido en `routes.dart`, permitiendo al usuario saltar hacia cualquier otra vista del proyecto desde una única pantalla inicial.




en los archivos:
bottomNavigationBar: const BannerAdWidget(),