import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_unified_messaging/flutter_unified_messaging.dart';
import 'package:flutter/foundation.dart'; // import kIsWeb


final navigatorKey = GlobalKey<NavigatorState>();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!kIsWeb) {
    await Firebase.initializeApp();
    await FlutterUnifiedMessaging.instance.initialize();
  }

  runApp(const MyApp());
}

class MyApp extends StatefulWidget{
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_)async{
      if (!kIsWeb) {
        await FlutterUnifiedMessaging.instance.listen(
          navigationHandler: DefaultNotificationNavigationHandler(
            navigate: (route)=> navigatorKey.currentState?.pushNamed(route),
            typeRouteMap: {
              'type1': ruta1.routName,
              'type2': ruta2.routName,
              'type3': ruta3.routName,
            },
            fallbackRoute: MainSceneScreen.routName,
        ),
        onNotificationReceived: (title, body, data){
          debugPrint('Notificación en primer plano: $title');
        },
        onTokenRefresh: (token){
          debugPrint('Token de notificación actualizado: $token');
        },
      );
      final token= await FlutterUnifiedMessaging.instance.getFCMToken();
      debugPrint('Token de notificación de este dispositivo: $token');
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Titulo app',
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      routes: routes,
      initialRoute: rutaInicio.routName,
    );
  }
}