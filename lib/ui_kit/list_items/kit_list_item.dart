import 'package:flutter_neumorphic/flutter_neumorphic.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';

class KitListItem extends StatelessWidget {
  const KitListItem({
    super.key,
    required this.onTap,
    required this.label,
  });

  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: PaymiColors.secondary,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        child: Center(
          child: Row(
            children: [
              Icon(
                Icons.person_pin_outlined,
                color: PaymiColors.white,
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: PaymiColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
