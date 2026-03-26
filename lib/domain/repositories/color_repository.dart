import 'package:hello_there_colors/domain/entity/app_colors.dart';

abstract class ColorRepository {
  AppColor generateRandomColor();
}
