import 'package:flutter/material.dart';
import 'package:wallet/data/model/movements_model.dart';
import 'package:wallet/repository/movements_repository.dart';

class MovementsWidget extends StatefulWidget {
  final MovementsRepository repo;

  const MovementsWidget(this.repo, {super.key});

  @override
  State<MovementsWidget> createState() => _MovementsWidgetState();
}

class _MovementsWidgetState extends State<MovementsWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ...widget.repo.movements.map(
          (MovementModel movement) => ListTile(
            leading: Text(movement.id.toString()),
            title: Text(movement.title, textAlign: TextAlign.center),
            subtitle: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Text('R\$${movement.value.toStringAsFixed(2)}'),
                Text('${movement.day}/${movement.month}/${movement.year}'),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () =>
                  setState(() => widget.repo.deleteMovement(movement)),
            ),
          ),
        ),
      ],
    );
  }
}
