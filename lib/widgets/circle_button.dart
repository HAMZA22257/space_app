import 'package:material_ui/material_ui.dart';
import 'package:space_app/utils/app_colors.dart';

class CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const CircleButton({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.all(12),
        minimumSize: const Size(46, 46),
        elevation: 0,
        shape: const CircleBorder(),
      ),
      child: Icon(icon, size: 22),
    );
  }
}
