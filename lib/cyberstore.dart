import 'package:flutter/material.dart';

class CyberStore extends StatelessWidget {
  const CyberStore({super.key});

  @override
  Widget build(BuildContext context) {
    // La estructura principal de la pantalla
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 50),
              // Sección del encabezado con el perfil y el nombre de la tienda
              _buildHeader(),
              const SizedBox(height: 30),
              // Tarjeta principal del presupuesto con degradado
              _buildBudgetCard(),
              const SizedBox(height: 20),
              // Secciones de ingresos y gastos
              _buildIncomeSpendingCards(),
              const SizedBox(height: 30),
              // Tabs para categorías y transacciones recientes
              _buildTabs(),
              const SizedBox(height: 30),
              // Título y botón para ver todas las transacciones
              _buildRecentTransactionsHeader(),
              const SizedBox(height: 10),
              // Lista de transacciones recientes
              _buildTransactionList(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Widget para el encabezado
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Círculo para la imagen de perfil
            const CircleAvatar(
              radius: 20,
              backgroundImage: NetworkImage(
                  'https://placehold.co/100x100/A2E7F4/A2E7F4?text= '),
            ),
            const SizedBox(width: 10),
            // Nombre de la tienda
            const Text(
              'Cyber Jenn',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ],
        ),
        // Íconos de notificación y menú
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.notifications_none, color: Colors.purple),
            ),
            const SizedBox(width: 10),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.more_horiz, color: Colors.purple),
            ),
          ],
        ),
      ],
    );
  }

  // Widget para la tarjeta principal del presupuesto
  Widget _buildBudgetCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: const LinearGradient(
          colors: [
            Colors.indigo,
            Colors.blue,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tú Saldo',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 5),
          Text(
            '\$ 2.868.000.00',
            style: TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  // Widget para las tarjetas de ingresos y gastos
  Widget _buildIncomeSpendingCards() {
    final incomeIconBgColor = Colors.blueAccent;
    final spendingIconBgColor = Colors.red.shade100;

    return Row(
      children: [
        Expanded(
          child: _IncomeSpendingCard(
            title: 'Ingresos',
            amount: '700.000.00',
            icon: Icons.arrow_upward,
            iconColor: Colors.white,
            iconBgColor: incomeIconBgColor,
          ),
        ),
        const SizedBox(width: 15),
        Expanded(
          child: _IncomeSpendingCard(
            title: 'Gastos',
            amount: '90.000.00',
            icon: Icons.arrow_downward,
            iconColor: Colors.red,
            iconBgColor: spendingIconBgColor,
          ),
        ),
      ],
    );
  }

  // Widget para las tabs de categorías y transacciones
  Widget _buildTabs() {
    return const Row(
      children: [
        // Tab de "Categories" (seleccionada)
        Text(
          'Categorias',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        SizedBox(width: 25),
        // Tab de "Recent transaction"
        Text(
          'Transacciones Recientes',
          style: TextStyle(
            fontSize: 16,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Widget para el encabezado de las transacciones
  Widget _buildRecentTransactionsHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Transacciones Recientes',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        TextButton(
          onPressed: () {},
          child: const Text(
            'Ver todo',
            style: TextStyle(
              color: Colors.blue,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }

  // Widget que crea la lista de transacciones
  Widget _buildTransactionList() {
    return const Column(
      children: [
        _TransactionItem(
          icon: '👾',
          title: 'Servicios de Hacking',
          subtitle: '+ \$2250 Hoy',
          amount: '\$ 391.254.01',
          percentage: '1.8%',
          isPositive: true,
        ),
        _TransactionItem(
          icon: '📺',
          title: 'Dispositivos Pentester',
          subtitle: '+ \$2250 Hoy',
          amount: '\$ 3.176.254.01',
          percentage: '43.6%',
          isPositive: true,
        ),
        _TransactionItem(
          icon: '💻',
          title: 'Auditorías Seguridad',
          subtitle: '+ \$110 Hoy',
          amount: '\$ 38.01',
          percentage: '25.8%',
          isPositive: false,
        ),
      ],
    );
  }
}

// Widget reutilizable para las tarjetas de ingresos/gastos
class _IncomeSpendingCard extends StatelessWidget {
  final String title;
  final String amount;
  final IconData icon;
  final Color iconColor;
  final Color iconBgColor;

  const _IncomeSpendingCard({
    required this.title,
    required this.amount,
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: iconBgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  '\$ $amount',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const Text(
                  'Enero 1 -> Enero 30',
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}

// Widget reutilizable para cada elemento de la lista de transacciones
class _TransactionItem extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;
  final String amount;
  final String percentage;
  final bool isPositive;

  const _TransactionItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.percentage,
    required this.isPositive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(icon, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 15),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    amount,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ],
          ),
          // Porcentaje de cambio
          Row(
            children: [
              Text(
                '$percentage',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: isPositive ? Colors.green : Colors.red,
                ),
              ),
              Icon(
                isPositive ? Icons.arrow_upward : Icons.arrow_downward,
                size: 14,
                color: isPositive ? Colors.green : Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
