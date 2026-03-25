import 'package:flutter/material.dart';

class PanelOdontologo extends StatelessWidget {
  const PanelOdontologo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel Odontólogo'),
        backgroundColor: Colors.teal.shade800,
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dashboard',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 4),
              Text(
                'Bienvenido - ${DateTime.now().weekday == 1 ? 'lunes' : 'hoy'}',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                children: const [
                  _EstadisticaCard(
                    titulo: 'Total Pacientes',
                    valor: '6',
                    subtexto: '+12% vs. mes anterior',
                    icon: Icons.group,
                    color: Colors.blue,
                  ),
                  _EstadisticaCard(
                    titulo: 'Citas Hoy',
                    valor: '4',
                    subtexto: '4 confirmadas',
                    icon: Icons.calendar_today,
                    color: Colors.green,
                  ),
                  _EstadisticaCard(
                    titulo: 'Ingresos Mes',
                    valor: '18.950 BOB',
                    subtexto: '+18% vs. mes anterior',
                    icon: Icons.attach_money,
                    color: Colors.purple,
                  ),
                  _EstadisticaCard(
                    titulo: 'Tasa de Asistencia',
                    valor: '95.8%',
                    subtexto: '+2.3% excelente',
                    icon: Icons.check_circle,
                    color: Colors.orange,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                'Rendimiento Semanal',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Aquí irá el gráfico de barras del desempeño semanal',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Distribución de Tratamientos',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Container(
                height: 180,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: const Center(
                  child: Text(
                    'Aquí irá el gráfico de pastel de tratamientos',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EstadisticaCard extends StatelessWidget {
  final String titulo;
  final String valor;
  final String subtexto;
  final IconData icon;
  final Color color;

  const _EstadisticaCard({
    required this.titulo,
    required this.valor,
    required this.subtexto,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: color.withOpacity(0.15),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 12),
          Text(titulo, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 6),
          Text(valor, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(subtexto, style: const TextStyle(fontSize: 12, color: Colors.green)),
        ],
      ),
    );
  }
}
