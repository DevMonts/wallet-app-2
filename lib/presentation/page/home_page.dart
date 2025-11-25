import 'package:flutter/material.dart';
import 'package:wallet/presentation/widget/graphic_widget.dart';
import 'package:wallet/presentation/widget/movements_widget.dart';
import 'package:wallet/presentation/widget/register_movement_widget.dart';
import 'package:wallet/repository/movements_repository.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  MovementsRepository movement = MovementsRepository();

  int currentIndex = 0;

  late List pages = [MovementsWidget(movement), GraphicWidget(movement)];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        actions: [
          IconButton(
            onPressed: () async {
              final result = await showModalBottomSheet(
                context: context,
                builder: (_) => RegisterMovementWidget(movement),
              );
              result == true
                  ? setState(() => pages[0] = MovementsWidget(movement))
                  : null;
            },
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: pages[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.toc),
            label: 'Movimentações',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Gráficos',
          ),
        ],
      ),
    );
  }
}
