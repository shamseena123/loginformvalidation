import 'package:flutter/material.dart';
import '../pallete.dart';

class GradientButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String text;

  const GradientButton({
    super.key,
    required this.onPressed,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 60,

      child: ElevatedButton(
        onPressed: onPressed,

        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),

        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),

            gradient: const LinearGradient(
              colors: [
                Pallete.purpleColor,
                Pallete.pinkColor,
                Pallete.orangeColor,
              ],
            ),
          ),

          child: Container(
            alignment: Alignment.center,

            child: Text(
              text,

              style: TextStyle(
                color: Pallete.whiteColor,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
