import 'package:material_ui/material_ui.dart';

class CounterFunctionsScreen extends StatefulWidget {
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {
  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Text('Counter Functions'),
          leading: IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              setState(() {
                clickCounter++;
              });
            },
          ),
          actions: [
            IconButton(
                icon: const Icon(Icons.refresh_rounded),
                onPressed: () {
                  setState(() {
                    clickCounter = 0;
                  });
                }),
          ],
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              CustomTextRed(cadena: '$clickCounter', tamano: 100,),
              CustomTextRed(cadena: 'Click${clickCounter == 1 ? '' : 's'}', tamano: 25),

              //Text('Click${clickCounter == 1 ? '' : 's'}',
                //  style: const TextStyle(fontSize: 25))

              // if( clickCounter == 1 )
              //   const Text('Click', style: TextStyle(fontSize: 25)),

              // if( clickCounter != 1 )
              //   const Text('Clicks', style: TextStyle(fontSize: 25)),
            ],
          ),
        ),
        floatingActionButton: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CustomButton(
              icon: Icons.refresh_rounded,
              onPressed: () {
                clickCounter = 0;
                setState(() {});
              },
            ),
            const SizedBox(height: 10),
            CustomButton(
              icon: Icons.exposure_minus_1_outlined,
              onPressed: () {
                if (clickCounter == 0) return;
                clickCounter--;
                setState(() {});
              },
            ),
            const SizedBox(height: 10),
            CustomButton(
              icon: Icons.plus_one,
              onPressed: () {
                clickCounter++;
                setState(() {});
              },
            ),
          ],
        ));
  }

  Type newMethod() => Text;
}

class CustomTextRed extends StatelessWidget {
    final String cadena;
    final double tamano;

    const CustomTextRed({
    super.key,
    required this.cadena,
    required this.tamano,

  });

  @override
  Widget build(BuildContext context) {
    return Text(cadena,
        style: TextStyle(
            fontSize: tamano, color: Colors.red));
  }
}

class CustomButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onPressed;

  const CustomButton({
    super.key,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: const StadiumBorder(),
      enableFeedback: true,
      elevation: 5,
      onPressed: onPressed,
      child: Icon(icon),
    );
  }
}
//widget personalizado, un text que le pase 2 argumentos (cadena y tamañano) y cambiar los que hay por el nuestro