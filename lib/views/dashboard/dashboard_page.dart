import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../models/transaction_model.dart';

import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/transaction_provider.dart';

import '../home/home_page.dart';

import 'widgets/add_transaction_sheet.dart';
import 'widgets/financial_chart.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,

            isScrollControlled: true,

            builder: (_) => const AddTransactionSheet(),
          );
        },

        child: const Icon(Icons.add),
      ),

      appBar: AppBar(
        title: const Text('Dashboard'),

        automaticallyImplyLeading: false,

        actions: [
          IconButton(
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },

            icon: const Icon(Icons.dark_mode),
          ),

          IconButton(
            onPressed: () async {
              await context.read<AuthProvider>().logout();

              if (context.mounted) {
                Navigator.pushAndRemoveUntil(
                  context,

                  MaterialPageRoute(builder: (_) => const HomePage()),

                  (route) => false,
                );
              }
            },

            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      body: Consumer2<AuthProvider, TransactionProvider>(
        builder: (context, auth, transactionProvider, _) {
          return ListView(
            padding: const EdgeInsets.all(20),

            children: [
              Text(
                'Olá, ${auth.currentUser?.name ?? ''} 👋',

                style: GoogleFonts.poppins(
                  fontSize: 28,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                'Resumo financeiro',

                style: GoogleFonts.poppins(
                  color: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.color?.withOpacity(0.6),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding: const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,

                  borderRadius: BorderRadius.circular(24),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      'Saldo atual',

                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.color?.withOpacity(0.7),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'R\$ ${transactionProvider.balance.toStringAsFixed(2)}',

                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color,

                        fontSize: 32,

                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _miniCard(
                      context,

                      'Receitas',

                      transactionProvider.totalEntradas,

                      Colors.green,
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: _miniCard(
                      context,

                      'Despesas',

                      transactionProvider.totalSaidas,

                      Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),
              const SizedBox(height: 25),

              FinancialChart(
                entradas: transactionProvider.totalEntradas,

                saidas: transactionProvider.totalSaidas,
              ),

              const SizedBox(height: 25),

              Text(
                'Movimentações',

                style: GoogleFonts.poppins(
                  fontSize: 18,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              if (transactionProvider.transactions.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(40),

                    child: Text('Nenhuma movimentação'),
                  ),
                ),

              ...List.generate(transactionProvider.transactions.length, (
                index,
              ) {
                final item = transactionProvider.transactions[index];

                return _transactionItem(context, item, index);
              }),
            ],
          );
        },
      ),
    );
  }

  Widget _miniCard(
    BuildContext context,

    String title,

    double value,

    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.circle, color: color, size: 14),

          const SizedBox(height: 10),

          Text(
            title,

            style: TextStyle(
              color: Theme.of(
                context,
              ).textTheme.bodyMedium?.color?.withOpacity(0.7),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            'R\$ ${value.toStringAsFixed(2)}',

            style: TextStyle(
              color: Theme.of(context).textTheme.bodyLarge?.color,

              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _transactionItem(
    BuildContext context,

    TransactionModel item,

    int index,
  ) {
    return Consumer<TransactionProvider>(
      builder: (context, provider, _) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),

          padding: const EdgeInsets.all(16),

          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,

            borderRadius: BorderRadius.circular(16),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      item.title,

                      style: TextStyle(
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      item.category,

                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).textTheme.bodyMedium?.color?.withOpacity(0.7),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      DateFormat(
                        'dd/MM/yyyy',
                      ).format(DateTime.parse(item.date)),

                      style: TextStyle(
                        color: Theme.of(
                          context,
                        ).textTheme.bodySmall?.color?.withOpacity(0.6),

                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Text(
                    '${item.type == 'Entrada' ? '+' : '-'} R\$ ${item.value.toStringAsFixed(2)}',

                    style: TextStyle(
                      color: Theme.of(context).textTheme.bodyLarge?.color,

                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,

                            isScrollControlled: true,

                            builder: (_) => AddTransactionSheet(
                              transaction: item,

                              index: index,
                            ),
                          );
                        },

                        icon: Icon(
                          Icons.edit,

                          color: Theme.of(context).iconTheme.color,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          provider.deleteTransaction(item.id!);
                        },

                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
