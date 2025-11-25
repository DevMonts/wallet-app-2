import 'package:flutter/material.dart';
import 'package:wallet/data/model/movements_model.dart';
import 'package:wallet/repository/movements_repository.dart';

class RegisterMovementWidget extends StatefulWidget {
  final MovementsRepository repo;

  const RegisterMovementWidget(this.repo, {super.key});

  @override
  State<RegisterMovementWidget> createState() => _RegisterMovementWidgetState();
}

class _RegisterMovementWidgetState extends State<RegisterMovementWidget> {
  TextEditingController titleController = TextEditingController();
  TextEditingController valueController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  bool isValid = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: [
          TextField(
            decoration: InputDecoration(labelText: 'Título'),
            controller: titleController,
          ),

          TextField(
            decoration: InputDecoration(labelText: 'Valor'),
            controller: valueController,
            keyboardType: TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
          ),

          IconButton(
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
              );
              picked != null
                  ? {
                      dateController.text = picked.toIso8601String(),
                      setState(() {}),
                    }
                  : null;
            },
            icon: dateController.text.isEmpty
                ? Icon(Icons.calendar_month)
                : Text(dateController.text),
          ),

          IconButton(
            onPressed: () {
              if (titleController.text.isEmpty ||
                  valueController.text.isEmpty ||
                  dateController.text.isEmpty) {
                setState(() => isValid = false);
              } else {
                widget.repo.movements.add(
                  MovementModel(
                    id: widget.repo.movements.length + 1,
                    title: titleController.text,
                    value: double.parse(valueController.text),
                    date: DateTime.parse(dateController.text),
                  ),
                );
                Navigator.pop(context, true);
              }
            },
            icon: Icon(Icons.add),
          ),
        ],
      ),
    );
  }
}
