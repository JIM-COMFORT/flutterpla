import 'package:material_ui/material_ui.dart';
import 'package:practice_flutter/widgets/Container_Sized.dart';
import 'package:practice_flutter/widgets/pages/login1.dart';
import 'package:practice_flutter/widgets/pages/register.dart';
import 'package:practice_flutter/widgets/row_colum.dart';
import 'package:practice_flutter/widgets/pages/login2.dart';


void main(List<String> args) {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      home: Login2(),
    );
  }
}