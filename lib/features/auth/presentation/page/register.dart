import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmController = TextEditingController();

  bool cargando = false;

  void crearCuenta() async {
    // Validar que las contraseñas coincidan
    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Las contraseñas no coinciden')),
      );

      return;
    }

    setState(() {
      cargando = true;
    });

    // Simular registro
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      cargando = false;
    });

    // Volver al Login
    Navigator.pushReplacementNamed(context, AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary, AppColors.secondary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Center(
          child: SingleChildScrollView(
            child: Container(
              width: 450,

              padding: const EdgeInsets.all(30),

              decoration: BoxDecoration(
                color: AppColors.white,

                borderRadius: BorderRadius.circular(20),

                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ],
              ),

              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Image.asset('assets/logo.png', width: 180, height: 150),

                  const SizedBox(height: 15),

                  const Text(
                    'Regístrate',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 30),

                  AuthTextField(label: 'Nombre completo'),

                  const SizedBox(height: 15),

                  AuthTextField(label: 'Correo electrónico'),

                  const SizedBox(height: 15),

                  AuthTextField(
                    label: 'Contraseña',
                    password: true,
                    controller: passwordController,
                  ),

                  const SizedBox(height: 15),

                  AuthTextField(
                    label: 'Confirmar contraseña',
                    password: true,
                    controller: confirmController,
                  ),

                  const SizedBox(height: 20),

                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.login);
                    },
                    child: const Text('¿Ya tienes cuenta? Inicia sesión aquí'),
                  ),

                  const SizedBox(height: 15),

                  AuthButton(
                    text: 'Crear cuenta',
                    onPressed: crearCuenta,
                    cargando: cargando,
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
