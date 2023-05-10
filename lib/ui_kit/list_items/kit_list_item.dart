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
        height: 65,
        margin: EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        padding: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: PaymiColors.secondary,
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.person_pin_outlined,
                color: PaymiColors.white,
                size: 32,
              ),
              const SizedBox(height: 8),
              Text(
                label,
                style: TextStyle(color: PaymiColors.white, fontSize: 18),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
