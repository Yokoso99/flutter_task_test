import 'dart:math';

import 'package:hello_there_colors/domain/entity/app_colors.dart';

import '../../domain/repositories/color_repository.dart';

class ColorRepositoryImpl implements ColorRepository {
  final Random _random = Random();

  @override
  AppColor generateRandomColor() {
    return AppColor(
      red: _random.nextInt(256),
      green: _random.nextInt(256),
      blue: _random.nextInt(256),
    );
  }
}
