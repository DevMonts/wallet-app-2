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
  TextEditingController dayController = TextEditingController();
  TextEditingController monthController = TextEditingController();
  TextEditingController yearController = TextEditingController();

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

          TextButton(
            onPressed: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(1900),
                lastDate: DateTime(2100),
              );
              picked != null
                  ? {
                      dayController.text = picked.day.toString(),
                      monthController.text = picked.month.toString(),
                      yearController.text = picked.year.toString(),
                      setState(() {}),
                    }
                  : null;
            },
            child: Text(
              '${dayController.text}/${monthController.text}/${yearController.text}',
            ),
          ),

          IconButton(
            onPressed: () {
              if (titleController.text.isEmpty ||
                  valueController.text.isEmpty ||
                  dayController.text.isEmpty ||
                  monthController.text.isEmpty ||
                  yearController.text.isEmpty) {
                setState(() => isValid = false);
              } else {
                widget.repo.movements.add(
                  MovementModel(
                    id: widget.repo.movements.length + 1,
                    title: titleController.text,
                    value: double.parse(valueController.text),
                    day: int.parse(dayController.text),
                    month: int.parse(monthController.text),
                    year: int.parse(yearController.text),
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
