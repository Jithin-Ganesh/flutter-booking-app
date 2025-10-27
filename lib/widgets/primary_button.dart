import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool loading;
  final bool enabled;

  const PrimaryButton(
      {required this.label,
      required this.onPressed,
      this.loading = false,
      super.key,
      required this.enabled});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: enabled && !loading ? onPressed : null,
      style: ElevatedButton.styleFrom(
          backgroundColor:
              enabled ? const Color(0xff002F7B) : const Color(0xffB0BFD6),
          minimumSize: const Size(double.infinity, 48)),
      child: loading
          ? const SizedBox(
              height: 24,
              width: 24,
              child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation(Colors.white)))
          : Text(
              label,
              style: const TextStyle(
                  fontFamily: 'Hiragino Sans',
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  fontSize: 15),
            ),
    );
  }
}
