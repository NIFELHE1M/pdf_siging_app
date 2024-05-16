import 'package:flutter/material.dart';

class Button extends StatelessWidget {
  final String text;
  final double height;
  final VoidCallback onTap;

  const Button({
    required this.onTap,
    required this.text,
    required this.height,
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(
          Theme.of(context).colorScheme.secondary
        ),
        shape: MaterialStateProperty.all<OutlinedBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        minimumSize: MaterialStateProperty.all<Size>(
          Size(double.infinity, height),
        ),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 17, 
          fontWeight: FontWeight.bold, 
          color: Colors.white
        ),
      ),
    );
  }
}
