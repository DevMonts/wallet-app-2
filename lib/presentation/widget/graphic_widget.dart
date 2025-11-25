import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:wallet/repository/movements_repository.dart';

class GraphicWidget extends StatefulWidget {
  final MovementsRepository repo;

  const GraphicWidget(this.repo, {super.key});

  @override
  State<GraphicWidget> createState() => _GraphicWidgetState();
}

class _GraphicWidgetState extends State<GraphicWidget> {
  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        barGroups: [
          for (int i = 0; i < widget.repo.movements.length; i++)
            BarChartGroupData(
              x: widget.repo.movements.elementAt(i).id,
              barRods: [
                BarChartRodData(toY: widget.repo.movements.elementAt(i).value),
              ],
            ),
        ],
      ),
    );
  }
}
