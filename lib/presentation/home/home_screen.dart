import 'package:flutter/material.dart';
import 'package:hello_there_colors/data/core/constants.dart';
import 'package:hello_there_colors/data/repositories/color_repository_impl.dart';
import 'package:hello_there_colors/domain/entity/app_colors.dart';
import 'package:hello_there_colors/domain/usecases/generate_random_color.dart';




class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final GenerateRandomColor _generateColor;

  AppColor _currentColor = const AppColor(red: 255, green: 255, blue: 255);

  @override
  void initState() {
    super.initState();
    _generateColor = GenerateRandomColor(ColorRepositoryImpl());
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _changeColor,
      child: Scaffold(
        backgroundColor: _flutterColor,
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                AppConstants.helloThere,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(_hex, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }

  void _changeColor() {
    setState(() {
      _currentColor = _generateColor();
    });
  }

  Color get _flutterColor {
    return Color.fromARGB(
      255,
      _currentColor.red,
      _currentColor.green,
      _currentColor.blue,
    );
  }

  String get _hex {
    return '#'
            '${_currentColor.red.toRadixString(16).padLeft(2, '0')}'
            '${_currentColor.green.toRadixString(16).padLeft(2, '0')}'
            '${_currentColor.blue.toRadixString(16).padLeft(2, '0')}'
        .toUpperCase();
  }
}
