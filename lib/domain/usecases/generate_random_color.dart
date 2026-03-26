 import 'package:hello_there_colors/domain/entity/app_colors.dart';

import '../repositories/color_repository.dart';

class GenerateRandomColor {
  const GenerateRandomColor(this.repository);

  final ColorRepository repository;

  AppColor call() {
    return repository.generateRandomColor();
  }
}