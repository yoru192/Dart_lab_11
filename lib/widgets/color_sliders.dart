import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/color_provider.dart';

class ColorSliders extends StatelessWidget {
  const ColorSliders({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, colorProvider, child) {
        return Column(
          children: [
            _buildSlider(
              label: 'Red',
              value: colorProvider.red,
              color: Colors.red,
              onChanged: colorProvider.setRed,
            ),
            const SizedBox(height: 16),
            _buildSlider(
              label: 'Green',
              value: colorProvider.green,
              color: Colors.green,
              onChanged: colorProvider.setGreen,
            ),
            const SizedBox(height: 16),
            _buildSlider(
              label: 'Blue',
              value: colorProvider.blue,
              color: Colors.blue,
              onChanged: colorProvider.setBlue,
            ),
          ],
        );
      },
    );
  }

  Widget _buildSlider({
    required String label,
    required double value,
    required Color color,
    required Function(double) onChanged,
  }) {
    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            '$label: ${value.toInt()}',
            style: const TextStyle(fontSize: 14),
          ),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 255,
            activeColor: color,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
