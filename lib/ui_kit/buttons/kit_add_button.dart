import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';

class KitButton extends StatelessWidget {
  const KitButton({
    Key? key,
    required this.onTap,
    required this.label,
    this.icon,
  }) : super(key: key);

  const KitButton.add({
    super.key,
    required this.onTap,
    required this.label,
    this.icon = Icons.add,
  });

  final VoidCallback onTap;
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          height: 24, //38,
          child: NeumorphicButton(
            padding: const EdgeInsets.symmetric(horizontal: 16), //30),
            onPressed: () => onTap,
            style: NeumorphicStyle(
              color: PaymiColors.tertiary,
              shadowDarkColor: Colors.black.withOpacity(0.3),
              shadowLightColor: const Color(0xFFFDEFD1).withOpacity(0.7),
              depth: 1,
              intensity: 100,
            ),
            child: Center(
              child: Row(
                children: [
                  if (icon != null)
                    Icon(
                      icon,
                      color: PaymiColors.white,
                      size: 16, //18,
                    ),
                  const SizedBox(width: 4),
                  Text(
                    label,
                    style: TextStyle(
                      color: PaymiColors.white,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
