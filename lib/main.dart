import 'package:e3ai/features/home/data/users.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/HornButtonCubit/horn_button_cubit.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/UserCubit/user_cubit.dart';
import 'package:e3ai/features/login/domain/services/auth_service.dart';
import 'package:e3ai/features/login/presentation/business_logic/cubits/cubit/auth_cubit.dart';
import 'package:e3ai/features/login/presentation/screens/auth_gate.dart';
import 'package:e3ai/features/map/business_logic/cubits/LocationCubit/location_cubit.dart';
import 'package:e3ai/features/map/business_logic/cubits/MapCubit/map_cubit.dart';
import 'package:e3ai/features/map/business_logic/cubits/ToggleChargeType/toggle_charge_type_cubit.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'firebase_options.dart';

// ...

// <meta-data android:name="com.google.android.geo.API_KEY"
// android:value="AIzaSyDqZwaEXO6rrBlOPJdlKjboXo3zaYMq2Eg"/>

// 30:ca:8a:03:bb:cf:6d:dd:18:62:14:ff:f7:16:50:74:d8:16:af:73
// 44:3d:0e:27:80:c6:f0:7c:fc:7d:c4:7a:25:78:31:5d:8c:3e:6c:a0:91:8b:ef:94:30:7b:7d:29:72:ef:03:06

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => AuthCubit(AuthService())..checkAuthStatus(),
        ),
        BlocProvider(create: (_) => HornButtonCubit()),
        BlocProvider(create: (_) => LocationCubit()),
        BlocProvider(create: (_) => MapCubit()),
        BlocProvider(create: (_) => ToggleChargeTypeCubit()),
        BlocProvider(create: (_) => UserCubit(users[0])),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, home: AuthGate()),
      // child: MaterialApp(
      //   debugShowCheckedModeBanner: false,
      //   home: Scaffold(body: GMap()),
      // ),
    );
  }
}
