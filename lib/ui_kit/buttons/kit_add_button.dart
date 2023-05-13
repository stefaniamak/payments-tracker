import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';

class KitButton extends StatelessWidget {
  const KitButton({
    Key? key,
    this.onTap,
    required this.label,
    this.icon,
  }) : super(key: key);

  const KitButton.add({
    super.key,
    this.onTap,
    required this.label,
    this.icon = Icons.add,
  });

  final VoidCallback? onTap;
  final String label;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final bool isActive = onTap != null;
    return Row(
      children: [
        SizedBox(
          height: 24, //38,
          child: NeumorphicButton(
            padding: const EdgeInsets.symmetric(horizontal: 16), //30),
            onPressed: onTap,
            style: NeumorphicStyle(
              color: isActive ? PaymiColors.tertiary : Colors.grey,
              shadowDarkColor: Colors.black.withOpacity(isActive ? 0.3 : 0.0),
              shadowLightColor:
                  const Color(0xFFFDEFD1).withOpacity(isActive ? 0.7 : 0.0),
              depth: isActive ? 1 : 0,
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
