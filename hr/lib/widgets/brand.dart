import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// The Stego mascot: astronaut on a rocket (assets/brand/logo_mark.png).
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 40});
  final double size;

  @override
  Widget build(BuildContext context) => Image.asset(
        'assets/brand/logo_mark.png',
        width: size,
        height: size,
        filterQuality: FilterQuality.medium,
        semanticLabel: 'Logo Stego',
      );
}

/// Mascot plus "STEGO HR" wordmark in the Stegoland style:
/// navy STEGO, flame-yellow HR badge.
class BrandLockup extends StatelessWidget {
  const BrandLockup({super.key, this.markSize = 44, this.caption = 'Stegoland & Jasmine Cafe'});
  final double markSize;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final dark = Theme.of(context).brightness == Brightness.dark;
    final word = TextStyle(
      fontFamily: brandDisplayFont,
      fontSize: markSize * .48,
      fontWeight: FontWeight.w700,
      height: 1.0,
      color: dark ? Colors.white : brandNavy,
    );
    return Row(mainAxisSize: MainAxisSize.min, children: [
      BrandMark(size: markSize),
      SizedBox(width: markSize * .26),
      Flexible(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text('STEGO', style: word),
              SizedBox(width: markSize * .14),
              Container(
                padding: EdgeInsets.symmetric(horizontal: markSize * .14, vertical: markSize * .02),
                decoration: BoxDecoration(color: brandFlame, borderRadius: BorderRadius.circular(markSize * .14)),
                child: Text('HR', style: word.copyWith(color: const Color(0xFF17213D), fontSize: markSize * .38)),
              ),
            ]),
          ),
          if (caption != null)
            Padding(
              padding: EdgeInsets.only(top: markSize * .06),
              child: Text(caption!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: markSize * .26, color: cs.onSurfaceVariant, fontWeight: FontWeight.w700, letterSpacing: .2)),
            ),
        ]),
      ),
    ]);
  }
}
