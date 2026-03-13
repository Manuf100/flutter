//el del cancionero

AppBar appBar(String name) {
  return AppBar(
    toolbarHeight: 80,
    backgroundColor: Colors.blueAccent,
    leading: Container(
      margin: EdgeInsets.only(left: 8),
      child: Image.asset(
        'assets/images/mater.jpg',
        height: 150,
      ),
    ),
    title: FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(name)
    ),
    centerTitle: true,
    titleTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
  );
}

AppBar appBarCanciones(String name, {List<Widget>? actions}) {
  return AppBar(
    toolbarHeight: 40,
    backgroundColor: Colors.blueAccent,
    leading: Container(
      margin: EdgeInsets.only(left: 3, bottom: 3),
      child: Image.asset(
        'assets/images/mater.jpg',
        height: 150,
      ),
    ),
    title: Container(
      margin: EdgeInsets.only(bottom: 6),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          name,
        )
      ),
    ),
    centerTitle: true,
    titleTextStyle: const TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),
    actions: actions,
  );
}

Drawer drawerAll(BuildContext context){
  return Drawer(
    child: SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          headerDrawer(context),
          mainDrawer(context)
        ],
      ),
    ),
  );
}

Material headerDrawer(BuildContext context){
  return Material(
    color: Colors.blueAccent,
    child: InkWell(
      child: Container(
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top, bottom: 14
        ),
        child: Text(
          'MENU',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
            letterSpacing:2,
          ),
          textAlign:TextAlign.center,
        ),
        
      ),
    ),
  );
}

Widget mainDrawer(BuildContext context){
  return Container(
    color: Colors.blueAccent,
    child: Column(
      children: [
        dividerDrawer(),
        botonDrawer(context, MainSceneScreen.routName, "MENU PRINCIPAL"),
        dividerDrawer(),
        botonDrawer(context, ListaCancionesScreen.routName, "CANCIONERO"),
        dividerDrawer(),
        botonDrawer(context, ListaFavoritosScreen.routName, "CANCIONES FAVORITAS"),
        dividerDrawer(),
        botonDrawer(context, TelefonoScreen.routName, "TELÉFONO DEL PADRE"),
        dividerDrawer(),
        botonDrawer(context, EvangelioScreen.routName, "EVANGELIO DEL DÍA"),
        dividerDrawer(),
        botonDrawer(context, ListaOracionesScreen.routName, "ORACIONES"),
        dividerDrawer(),
        botonDrawer(context, CapitalarioPropioScreen.routName, "CAPITALARIO PROPIO"),
        dividerDrawer(),
        botonDrawer(context, CapitalarioCompartidoScreen.routName, "CAPITALARIO COMPARTIDO"),
        dividerDrawer(),
        botonDrawer(context, AccionDiaScreen.routName, "ACCIÓN DEL DÍA"),
        dividerDrawer(),
        botonDrawer(context, MisteriosRosarioScreen.routName, "MISTERIOS DEL ROSARIO"),
        dividerDrawer(),
        botonDrawer(context, DonacionesScreen.routName, "DONACIONES"),
        dividerDrawer(),
        botonDrawer(context, ComentariosScreen.routName, "COMENTARIOS Y SUGERENCIAS"),
      ],
    ),
  );
}

Divider dividerDrawer() {
  return Divider(
        color: Colors.black,
        thickness: 1.5,
      );
}

ListTile botonDrawer(BuildContext context, String sceneName, String name) {
  return ListTile(
    tileColor: Colors.blueAccent,
    title: Text(name),
    titleTextStyle: const TextStyle(
      fontSize: 16,
      color: Color.fromARGB(255, 26, 26, 26),
    ),
    onTap: () {
      Navigator.of(context).pop(); // cierra el Drawer

      if (name == 'COMENTARIOS Y SUGERENCIAS') {
        comentariosPagina(); // abrís tu página de comentarios
      } else {
        // Obtiene la ruta actual
        final currentRoute = ModalRoute.of(context)?.settings.name;

        // Si el destino es MENU PRINCIPAL y la ruta actual es ListaCancionesScreen
        if (name == 'MENU PRINCIPAL') {
          final validScreens = [
            CapitalarioPropioScreen.routName,
            CapitalarioCompartidoScreen.routName,
            MisteriosRosarioScreen.routName,
            EvangelioScreen.routName,
            ListaOracionesScreen.routName,
            AccionDiaScreen.routName,
            DonacionesScreen.routName,
            TelefonoScreen.routName,
          ];

          if (validScreens.contains(currentRoute)) {
            InterstitialAdManager.showAd();
          }
        }


        Navigator.of(context).pushNamed(sceneName); // navega a la escena pasada
      }
    },
  );
}
