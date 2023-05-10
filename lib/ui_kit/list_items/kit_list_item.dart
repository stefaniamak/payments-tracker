import 'package:flutter_neumorphic/flutter_neumorphic.dart';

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
        color: Colors.grey,
        child: Text(label),
      ),
    );
  }
}
