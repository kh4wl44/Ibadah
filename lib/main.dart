import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:intl/date_symbol_data_file.dart';

import 'features/screens/register/LandingPage.dart';

void main() async{

  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ar', '');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ibadah App',
      //theme: ThemeData(
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      //theme: GlobalTheme().getTheme(),
      home: LandingPage(),
    );
  }
}
