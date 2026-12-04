import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BuildGridItem extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback? onTap;
  final bool isLandscape;

  const BuildGridItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    required this.isLandscape,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {

        // Grid item actual size
        final maxH = constraints.maxHeight;
        final maxW = constraints.maxWidth;

        // Responsive font size
        final fontSize = (maxH * 0.20)
            .clamp(9.0, 22.0);

        // Responsive icon size
        final iconSize = (maxH * 0.48)
            .clamp(16.0, 55.0);

        // Responsive spacing
        final spacing = (maxH * 0.06)
            .clamp(2.0, 8.0);

        // Responsive padding
        final padding = (maxW * 0.05)
            .clamp(3.0, 10.0);

        return GestureDetector(
          onTap: onTap,
          child: Card(
            color: Colors.white,
            elevation: 4,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Padding(
              padding: EdgeInsets.all(padding),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Flexible(
                    flex: 5,
                    child: Image.asset(
                      icon,
                      fit: BoxFit.contain,
                      width: iconSize,
                      height: iconSize,
                    ),
                  ),

                  SizedBox(height: spacing),

                  Flexible(
                    flex: 2,
                    child: Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
