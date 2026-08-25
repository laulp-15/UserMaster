import 'package:flutter/material.dart';
import '../../../profile/presentation/page/profile_page.dart';
import '../../../../core/theme/app_colors.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool cargando = true;

  int users = 0;
  int orders = 0;

  int paginaActual = 0;

  @override
  void initState() {
    super.initState();
    cargarDatos();
  }

  void cargarDatos() async {
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      users = 25;
      orders = 10;
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),

      body: cargando
          ? const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            )
          : paginaActual == 0
          ? inicio()
          : const Profile(),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: paginaActual,

        backgroundColor: AppColors.primary,

        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,

        onTap: (index) {
          setState(() {
            paginaActual = index;
          });
        },

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),

          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  Widget inicio() {
    return Padding(
      padding: const EdgeInsets.all(20),

      child: Column(
        children: [
          const Text(
            'Hola, Usuario',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.text,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            'Estos son tus elementos recientes',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, color: AppColors.grey),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: Center(
              child: SizedBox(
                width: 700,
                child: ListView(
                  children: [
                    Card(
                      color: const Color(0xFFE8E0F7),
                      child: const ListTile(
                        leading: Icon(
                          Icons.notifications,
                          color: AppColors.primary,
                        ),
                        title: Text(
                          'Nueva notificación',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Tienes una nueva actividad pendiente.'),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Card(
                      color: const Color(0xFFE0E8FF),
                      child: const ListTile(
                        leading: Icon(
                          Icons.check_circle,
                          color: AppColors.secondary,
                        ),
                        title: Text(
                          'Tarea completada',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'La tarea fue completada correctamente.',
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Card(
                      color: const Color(0xFFE3F2E8),
                      child: const ListTile(
                        leading: Icon(Icons.shopping_bag, color: Colors.green),
                        title: Text(
                          'Nuevo pedido',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Se ha registrado un nuevo pedido.'),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Card(
                      color: const Color(0xFFFFF0D9),
                      child: const ListTile(
                        leading: Icon(
                          Icons.system_update,
                          color: Colors.orange,
                        ),
                        title: Text(
                          'Actualización',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'Hay una nueva actualización disponible.',
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Card(
                      color: const Color(0xFFF9E1E1),
                      child: const ListTile(
                        leading: Icon(Icons.alarm, color: Colors.red),
                        title: Text(
                          'Recordatorio',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text('Tienes una actividad pendiente.'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
