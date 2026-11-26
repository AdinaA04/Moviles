import 'package:flutter/material.dart';
import 'package:login_app/presentation/widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    // Aquí se van guardando los valores que escribe el usuario
    final Map<String, String> formValues = {
      'email': '',
      'password': '',
    };

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Logo de la app 
                  Image(image: AssetImage('assets/candado.png'), width: 140, height: 140),
                  const SizedBox(height: 40),

                  // Campo del email: lo que se escriba se guarda en formValues['email']
                  CustomInputField(
                    labelText: 'Email',
                    hintText: 'Introduce tu email',
                    keyboardType: TextInputType.emailAddress,
                    formValues: formValues,
                    formProperty: 'email',
                  ),
                  const SizedBox(height: 20),

                  // Campo de la contraseña: obscureText oculta los caracteres
                  CustomInputField(
                    labelText: 'Contraseña',
                    hintText: 'Introduce tu contraseña',
                    obscureText: true,
                    formValues: formValues,
                    formProperty: 'password',
                  ),
                  const SizedBox(height: 40),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        if (!formKey.currentState!.validate()) return;
                        // Si el formulario es válido se hace: 
                        Navigator.pushNamed(context, 'home', arguments: formValues);
                        // así mando el mapa con el email y la contraseña
                      },
                      child: const Text('Log in'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
