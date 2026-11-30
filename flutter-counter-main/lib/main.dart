import 'package:material_ui/material_ui.dart';
import 'package:hello_world_app/presentation/screens/counter/counter_functions_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget
{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const CounterFunctionsScreen(),
    );
  }
}