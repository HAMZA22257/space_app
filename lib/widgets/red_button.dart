import 'package:material_ui/material_ui.dart';
import 'package:space_app/utils/app_colors.dart';

class RedButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const RedButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.all(16),
        elevation: 0,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Icon(Icons.arrow_forward, size: 24),
        ],
      ),
    );
  }
}
