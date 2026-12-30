import 'package:flutter/material.dart';

class PinKeypad extends StatelessWidget {
  final Function(String) onDigit;
  final VoidCallback onClear;
  final VoidCallback onEnter;
  final bool enabled;

  const PinKeypad({
    super.key,
    required this.onDigit,
    required this.onClear,
    required this.onEnter,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildRow(['1', '2', '3']),
        _buildRow(['4', '5', '6']),
        _buildRow(['7', '8', '9']),
        _buildRow(['⌫', '0', '✓']),
      ],
    );
  }

  Widget _buildRow(List<String> keys) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: keys.map((key) {
        return Padding(
          padding: const EdgeInsets.all(6.0),
          child: _buildKey(key),
        );
      }).toList(),
    );
  }

  Widget _buildKey(String key) {
    final isClear = key == '⌫';
    final isEnter = key == '✓';

    return SizedBox(
      width: 90,
      height: 90,
      child: ElevatedButton(
        onPressed: enabled
            ? () {
                if (isClear) {
                  onClear();
                } else if (isEnter) {
                  onEnter();
                } else {
                  onDigit(key);
                }
              }
            : null,
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          backgroundColor: isEnter
              ? Colors.green
              : isClear
                  ? Colors.red
                  : Colors.grey.shade200,
          foregroundColor: isEnter || isClear ? Colors.white : Colors.black,
          textStyle: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: Text(key),
      ),
    );
  }
}
