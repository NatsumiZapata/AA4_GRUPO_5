import 'package:flutter/material.dart';

void main() {
  runApp(const GymApp());
}

/// Simulación de usuarios y pagos
List<Map<String, String>> users = [
  {"email": "user@gym.com", "password": "12345"},
];

List<Map<String, String>> pagos = []; // Pagos registrados
String? selectedPlan; // Plan seleccionado
String? loggedUser; // Usuario logueado actual

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Gym App",
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      initialRoute: "/login",
      routes: {
        "/login": (context) => const LoginPage(),
        "/register": (context) => const RegisterPage(),
        "/home": (context) => const HomePage(),
        "/clientes": (context) => const ClientesPage(),
        "/entrenamientos": (context) => const EntrenamientosPage(),
        "/pagos": (context) => const PagosPage(),
        "/reportes": (context) => const ReportesPage(),
      },
    );
  }
}

/// ----------------------
/// LOGIN PAGE
/// ----------------------
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String errorMessage = "";

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    bool found = users
        .any((user) => user["email"] == email && user["password"] == password);

    if (found) {
      loggedUser = email; // Guardamos el usuario logueado
      Navigator.pushReplacementNamed(context, "/home");
    } else {
      setState(() {
        errorMessage = "Correo o contraseña incorrectos ❌";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.fitness_center, color: Colors.red, size: 80),
            const SizedBox(height: 20),
            const Text("GYM APP",
                style: TextStyle(
                    color: Colors.red,
                    fontSize: 32,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Correo", Icons.email),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Contraseña", Icons.lock),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: login,
              style: _buttonStyle(),
              child:
                  const Text("Iniciar Sesión", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 10),
            if (errorMessage.isNotEmpty)
              Text(errorMessage,
                  style: const TextStyle(color: Colors.redAccent)),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, "/register"),
              child: const Text("¿No tienes cuenta? Regístrate",
                  style: TextStyle(color: Colors.white70)),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.red),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.white),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

/// ----------------------
/// REGISTER PAGE
/// ----------------------
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  String message = "";

  void register() {
    String email = emailController.text.trim();
    String password = passwordController.text.trim();

    bool exists = users.any((user) => user["email"] == email);

    if (exists) {
      setState(() => message = "El correo ya está registrado ❌");
    } else if (email.isEmpty || password.isEmpty) {
      setState(() => message = "Completa todos los campos ⚠️");
    } else {
      users.add({"email": email, "password": password});
      setState(() => message = "Cuenta creada con éxito ✅");
      Future.delayed(const Duration(seconds: 2), () {
        Navigator.pushReplacementNamed(context, "/login");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
          title: const Text("Crear Cuenta"), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.person_add, color: Colors.red, size: 80),
            const SizedBox(height: 20),
            TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Correo", Icons.email),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: _inputDecoration("Contraseña", Icons.lock),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: register,
              style: _buttonStyle(),
              child: const Text("Registrar", style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 10),
            if (message.isNotEmpty)
              Text(message, style: const TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(color: Colors.white70),
      prefixIcon: Icon(icon, color: Colors.red),
      enabledBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.red),
        borderRadius: BorderRadius.circular(12),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: const BorderSide(color: Colors.white),
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: Colors.red,
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    );
  }
}

/// ----------------------
/// HOME PAGE (Administración)
/// ----------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Administración - Gym"),
        backgroundColor: Colors.red,
        actions: [
          IconButton(
              icon: const Icon(Icons.logout),
              onPressed: () {
                loggedUser = null;
                Navigator.pushReplacementNamed(context, "/login");
              })
        ],
      ),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
        children: [
          _menuCard(context, "Clientes", Icons.people, "/clientes"),
          _menuCard(context, "Entrenamientos", Icons.fitness_center,
              "/entrenamientos"),
          _menuCard(context, "Pagos", Icons.attach_money, "/pagos"),
          _menuCard(context, "Reportes", Icons.bar_chart, "/reportes"),
        ],
      ),
    );
  }

  Widget _menuCard(
      BuildContext ctx, String title, IconData icon, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(ctx, route),
      child: Card(
        color: Colors.red.shade400,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 50, color: Colors.white),
              const SizedBox(height: 10),
              Text(title,
                  style: const TextStyle(color: Colors.white, fontSize: 18)),
            ],
          ),
        ),
      ),
    );
  }
}

/// ----------------------
/// CLIENTES PAGE
/// ----------------------
class ClientesPage extends StatelessWidget {
  const ClientesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final rutinas = {
      "Plan Básico": [
        "Calentamiento 10 min",
        "Flexiones 3x10",
        "Sentadillas 3x12",
        "Estiramiento final 5 min",
      ],
      "Plan Intermedio": [
        "Cardio 15 min",
        "Press banca 4x8",
        "Peso muerto 4x6",
        "Abdominales 3x20",
      ],
      "Plan Avanzado": [
        "Cardio HIIT 20 min",
        "Dominadas 4x10",
        "Squats 5x8",
        "Plancha 4x1 min",
      ],
    };

    return Scaffold(
      backgroundColor: Colors.black,
      appBar:
          AppBar(title: const Text("Clientes"), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (loggedUser != null)
              Text("Perfil: $loggedUser",
                  style: const TextStyle(color: Colors.white, fontSize: 18)),
            const SizedBox(height: 20),
            if (selectedPlan != null) ...[
              Text("Rutina asignada para $selectedPlan:",
                  style: const TextStyle(
                      color: Colors.redAccent,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              ...rutinas[selectedPlan]!.map((ejercicio) => Text("• $ejercicio",
                  style: const TextStyle(color: Colors.white70))),
            ] else
              const Text("No hay plan seleccionado",
                  style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// ENTRENAMIENTOS PAGE
/// ----------------------
class EntrenamientosPage extends StatelessWidget {
  const EntrenamientosPage({super.key});

  @override
  Widget build(BuildContext context) {
    final planes = [
      {"nombre": "Plan Básico", "detalle": "30 min / 3 veces por semana"},
      {"nombre": "Plan Intermedio", "detalle": "45 min / 4 veces por semana"},
      {"nombre": "Plan Avanzado", "detalle": "60 min / 5 veces por semana"},
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
          title: const Text("Entrenamientos"), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ...planes.map((plan) => Card(
                  color: Colors.red.shade400,
                  child: ListTile(
                    title: Text(plan["nombre"]!,
                        style: const TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                    subtitle: Text(plan["detalle"]!,
                        style: const TextStyle(color: Colors.white70)),
                    onTap: () {
                      selectedPlan = plan["nombre"];
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("${plan["nombre"]} seleccionado ✅")),
                      );
                    },
                  ),
                )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                if (selectedPlan != null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Plan añadido: $selectedPlan")),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Selecciona un plan primero")),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding:
                    const EdgeInsets.symmetric(vertical: 14, horizontal: 40),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text("Añadir Plan"),
            )
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// PAGOS PAGE
/// ----------------------
class PagosPage extends StatelessWidget {
  const PagosPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: const Text("Pagos"), backgroundColor: Colors.red),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (selectedPlan == null)
              const Text("Primero selecciona un plan en Entrenamientos ⚠️",
                  style: TextStyle(color: Colors.white)),
            if (selectedPlan != null) ...[
              Text("Plan seleccionado: $selectedPlan",
                  style: const TextStyle(color: Colors.white, fontSize: 16)),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  // Verificamos si ya existe un pago del mismo plan para este usuario
                  bool yaPagado = pagos.any((pago) =>
                      pago["plan"] == selectedPlan &&
                      pago["user"] == loggedUser);

                  if (yaPagado) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                              Text("Este plan ya fue pagado anteriormente ⚠️")),
                    );
                  } else {
                    pagos.add({
                      "plan": selectedPlan!,
                      "fecha": DateTime.now().toString().split(" ")[0],
                      "user": loggedUser ?? "desconocido"
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content:
                              Text("Pago registrado para $selectedPlan ✅")),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                        vertical: 14, horizontal: 40),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12))),
                child: const Text("Registrar Pago"),
              )
            ]
          ],
        ),
      ),
    );
  }
}

/// ----------------------
/// REPORTES PAGE
/// ----------------------
class ReportesPage extends StatelessWidget {
  const ReportesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar:
          AppBar(title: const Text("Reportes"), backgroundColor: Colors.red),
      body: pagos.isEmpty
          ? const Center(
              child: Text("No hay pagos registrados",
                  style: TextStyle(color: Colors.white70, fontSize: 16)))
          : ListView.builder(
              itemCount: pagos.length,
              itemBuilder: (context, index) {
                final pago = pagos[index];
                return Card(
                  color: Colors.red.shade400,
                  child: ListTile(
                    leading: const Icon(Icons.payment, color: Colors.white),
                    title: Text("Plan: ${pago["plan"]}",
                        style: const TextStyle(color: Colors.white)),
                    subtitle: Text(
                        "Fecha: ${pago["fecha"]} - Usuario: ${pago["user"]}",
                        style: const TextStyle(color: Colors.white70)),
                  ),
                );
              },
            ),
    );
  }
}
