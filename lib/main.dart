import 'package:flutter/material.dart';

void main() {
  runApp(const MiApp());
}

class MiApp extends StatelessWidget {
  const MiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      body: SafeArea(
        child: Column(
          children: const [
            EncabezadoWidget(),
            Expanded(child: CuerpoWidget()),
          ],
        ),
      ),
    );
  }
}

class EncabezadoWidget extends StatelessWidget {
  const EncabezadoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      color: Colors.white,
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                image: const DecorationImage(
                  image: AssetImage('assets/yo.jpg'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Text(
            "Steven Martinez",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          Material(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.notifications_none),
              ),
            ),
          ),
          Material(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {},
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Icon(Icons.more_vert),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CuerpoWidget extends StatelessWidget {
  const CuerpoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        SeccionPresupuesto(),
        SeccionTabs(),
        SeccionCategorias(),
      ],
    );
  }
}

class SeccionPresupuesto extends StatelessWidget {
  const SeccionPresupuesto({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF3A5BDC), Color(0xFF5A7BFF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(30),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Your budget",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 10),
          const Text(
            "\$ 50.868.000,00",
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          TarjetaResumen(
            titulo: "Incomes",
            monto: "\$ 700.000,00",
            icono: Icons.arrow_upward,
            color: Colors.green,
          ),
          const SizedBox(height: 10),
          TarjetaResumen(
            titulo: "Spending",
            monto: "\$ 90.000,00",
            icono: Icons.arrow_downward,
            color: Colors.red,
          ),
        ],
      ),
    );
  }
}

class TarjetaResumen extends StatelessWidget {
  final String titulo;
  final String monto;
  final IconData icono;
  final Color color;

  const TarjetaResumen({
    super.key,
    required this.titulo,
    required this.monto,
    required this.icono,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icono, color: color),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo, style: const TextStyle(color: Colors.white)),
              const Text(
                "From January 1 to January 31",
                style: TextStyle(color: Colors.white70, fontSize: 10),
              ),
            ],
          ),
          const Spacer(),
          Text(
            monto,
            style: const TextStyle(color: Colors.white),
          ),
          const SizedBox(width: 5),
          const Icon(Icons.chevron_right, color: Colors.white),
        ],
      ),
    );
  }
}

class SeccionTabs extends StatelessWidget {
  const SeccionTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Text("Categories")),
            ),
          ),
          const Expanded(
            child: Center(child: Text("Recent transaction")),
          ),
        ],
      ),
    );
  }
}

class SeccionCategorias extends StatelessWidget {
  const SeccionCategorias({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                style: TextButton.styleFrom(
                  foregroundColor: Colors.blue,
                ),
                onPressed: () {},
                child: const Text("View all"),
              ),
            ],
          ),
        ),
        ItemCategoria(
          rutaImagen: "assets/pizza.png",
          titulo: "Food & Drink",
          monto: "\$ 391.254,01",
          porcentaje: "+1.8%",
          esPositivo: true,
        ),
        ItemCategoria(
          rutaImagen: "assets/electronic.png",
          titulo: "Electronics",
          monto: "\$ 3.176.254,01",
          porcentaje: "+43.6%",
          esPositivo: true,
        ),
        ItemCategoria(
          rutaImagen: "assets/health.png",
          titulo: "Health",
          monto: "\$ 38,01",
          porcentaje: "-25.8%",
          esPositivo: false,
        ),
      ],
    );
  }
}

class ItemCategoria extends StatelessWidget {
  final String rutaImagen;
  final String titulo;
  final String monto;
  final String porcentaje;
  final bool esPositivo;

  const ItemCategoria({
    super.key,
    required this.rutaImagen,
    required this.titulo,
    required this.monto,
    required this.porcentaje,
    required this.esPositivo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Image.asset(
              rutaImagen,
              width: 30,
              height: 30,
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              const Text(
                "+ \$ 2250 Today",
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              Text(
                monto,
                style: const TextStyle(
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: esPositivo ? Colors.green[100] : Colors.red[100],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  esPositivo
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  size: 16,
                  color: esPositivo ? Colors.green : Colors.red,
                ),
                const SizedBox(width: 2),
                Text(
                  porcentaje.replaceFirst('+', ''),
                  style: TextStyle(
                    color: esPositivo ? Colors.green : Colors.red,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
