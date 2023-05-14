import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:payments_tracker/constants/paymi_colors.dart';
import 'package:payments_tracker/gen/assets.gen.dart';
import 'package:payments_tracker/pages/settings_page.dart';

class KitHeader extends StatelessWidget {
  const KitHeader({
    super.key,
    this.custom,
    this.hasSettingsButton = true,
  });

  final Widget? custom;
  final bool hasSettingsButton;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: EdgeInsets.only(
        left: 8,
        right: 8,
        top: MediaQuery.of(context).padding.top,
      ),
      child: custom ?? _buildDefaultHeader(context),
    );
  }

  Row _buildDefaultHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const SizedBox(width: 40),
        Row(
          children: [
            Assets.images.branding.logoTransparent.image(),
            // Text('Paymi'),
          ],
        ),
        if (hasSettingsButton)
          InkWell(
            onTap: () => context.push('/${SettingsPage.id}'),
            child: SizedBox(
              width: 40,
              child: Icon(
                Icons.settings,
                color: PaymiColors.secondary,
              ),
            ),
          ),
        if (!hasSettingsButton) const SizedBox(width: 40),
      ],
    );
  }
}
