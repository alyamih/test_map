import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_map/data/datasources/firebase_storage.dart';
import 'package:test_map/data/repositories/map_repository.dart';
import 'package:test_map/firebase_options.dart';
import 'package:test_map/presentation/blocs/login_bloc/login_bloc.dart';
import 'package:test_map/presentation/blocs/map_bloc/map_bloc.dart';
import 'package:test_map/presentation/pages/map_page.dart';

late final FirebaseApp app;
late final FirebaseAuth auth;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  app = await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  FlutterError.onError = (errorDetails) {
    FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    return true;
  };
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) =>
              MapBloc(MapRepository(), FirebaseStorage())..add(LoadPoints()),
        ),
        BlocProvider(create: (context) => LoginBloc(FirebaseAuth.instance)),
      ],
      child: CupertinoApp(
        title: 'Useful Points',
        theme: const CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: CupertinoColors.systemBlue,
          scaffoldBackgroundColor: CupertinoColors.systemBackground,
        ),
        home: const MapPage(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
