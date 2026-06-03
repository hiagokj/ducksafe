import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class FinancialChart extends StatelessWidget {

  final double entradas;

  final double saidas;

  const FinancialChart({

    super.key,

    required this.entradas,

    required this.saidas,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 260,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(

        color: Theme.of(context).cardColor,

        borderRadius:
            BorderRadius.circular(24),
      ),

      child: PieChart(

        PieChartData(

          centerSpaceRadius: 45,

          sectionsSpace: 4,

          sections: [

            PieChartSectionData(

              value: entradas,

              title: 'Entradas',

              radius: 70,

              color: Colors.green,
            ),

            PieChartSectionData(

              value: saidas,

              title: 'Saídas',

              radius: 70,

              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}