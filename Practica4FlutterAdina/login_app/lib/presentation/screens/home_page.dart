import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ModalRoute.of(context) devuelve la ruta (pantalla) actual, es decir, la
    // que Flutter ha abierto con Navigator.pushNamed(context, 'home', ...).
    // De esa ruta, settings.arguments contiene los datos que le mandó LoginPage
    // (en este caso el mapa formValues con el email y la contraseña).

    final datos =
      // Se recogen los datos con:
      ModalRoute.of(context)!.settings.arguments as Map<String, String>;
      // convierto a Map<String, String> y se muestra cada valor con datos['email'] y datos['password']
    final estilo = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Has introducido este email:', style: estilo.bodyMedium),
              const SizedBox(height: 5),
              // datos['email'] es el valor guardado en formValues del Login
              Text(
                datos['email']!,
                style: estilo.titleLarge!.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              Text('Has introducido esta contraseña:', style: estilo.bodyMedium),
              const SizedBox(height: 5),
              Text(
                datos['password']!,
                style: estilo.titleLarge!.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: double.infinity, // el botón ocupa todo el ancho
                child: FilledButton(
                  // pop cierra esta pantalla y vuelve a la anterior (Login)
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Go back'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

