import 'package:flutter/material.dart';
import '../widgets/auth_text_field.dart';
import '../widgets/auth_button.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../core/theme/app_colors.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool cargando = false;

  void singIn() async {
    setState(() {
      cargando = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (emailController.text == 'usuario@gmail.com' &&
        passwordController.text == 'contraseña123') {
      Navigator.pushReplacementNamed(context, AppRoutes.dashboard);
    } else {
      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Correo o contraseña incorrectos')),
      );
    }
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

                boxShadow: [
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
                    'Iniciar sesión',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const SizedBox(height: 30),

                  AuthTextField(
                    label: 'Correo electrónico',
                    controller: emailController,
                  ),

                  const SizedBox(height: 15),

                  AuthTextField(
                    label: 'Contraseña',
                    password: true,
                    controller: passwordController,
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(
                        context,
                        AppRoutes.forgotPassword,
                      );
                    },
                    child: const Text('¿Olvidaste tu contraseña?'),
                  ),

                  const SizedBox(height: 10),

                  AuthButton(
                    text: 'Ingresar',
                    onPressed: singIn,
                    cargando: cargando,
                  ),

                  const SizedBox(height: 15),

                  TextButton(
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.register);
                    },
                    child: const Text('¿No tienes cuenta? Regístrate aquí'),
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Credenciales de prueba',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: AppColors.text,
                    ),
                  ),

                  const Text(
                    'usuario@gmail.com\ncontraseña123',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.grey, fontSize: 12),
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
