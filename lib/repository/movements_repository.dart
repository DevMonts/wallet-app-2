import 'package:wallet/data/model/movements_model.dart';

class MovementsRepository {
  final Set<MovementModel> movements = {};
  void deleteMovement(MovementModel movement) => movements.remove(movement);
}
