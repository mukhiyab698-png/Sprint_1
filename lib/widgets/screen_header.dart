import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import 'brand_mark.dart';

class ScreenHeader extends StatelessWidget {
  const ScreenHeader({
    super.key,
    this.onBack,
    this.trailing,
    this.showBrand = true,
  });

  final VoidCallback? onBack;
  final Widget? trailing;
  final bool showBrand;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: Row(
        children: [
          if (onBack != null)
            SizedBox(
              width: 40,
              child: IconButton(
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
                onPressed: onBack,
                icon: const Icon(
                  Icons.arrow_back_ios_new,
                  size: 19,
                  color: MithilaColors.green,
                ),
              ),
            )
          else
            const SizedBox(width: 40),
          Expanded(
            child: showBrand
                ? const Center(child: BrandMark(size: 40))
                : const SizedBox.shrink(),
          ),
          SizedBox(
            width: 72,
            child: Align(
              alignment: Alignment.centerRight,
              child: trailing ?? const SizedBox.shrink(),
            ),
          ),
        ],
      ),
    );
  }
}
