import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

Widget buildGlassyNavRail({
  required Color selectedAccent,
  required List<NavItemData> items,
  required int currentIndex,
  required Function(int) onItemSelected,
}) {
  final labelColor = Colors.black87;
  const double navRailWidth = 120.0;

  const List<Color> navGradientColors = [
    Color(0xFFFFC371),
    Color(0xFFFF8A80),
    Color(0xFF8EC5FF),
    Color(0xFFA18AFF),
  ];

  return ClipRRect(
    // borderRadius: BorderRadius.circular(20),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: Container(
        width: navRailWidth,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: navGradientColors,
            stops: [0.0, 0.35, 0.70, 1.0],
          ),

          color: Colors.white.withValues(alpha: 0.18),
        ),
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(items.length, (index) {
            final item = items[index];
            final bool selected = index == currentIndex;

            final double iconBoxSize = selected ? 55.0 : 40.0;
            final double iconSize = selected ? 22.5 : 20.0;
            final double gap = selected ? 20.0 : 10.0;

            final TextStyle labelStyle = TextStyle(
              fontSize: 12,
              color: selected
                  ? selectedAccent
                  : labelColor.withValues(alpha: 0.95),
              fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
            );

            return Expanded(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () {
                    onItemSelected(index);
                  },
                  splashColor: selectedAccent.withValues(alpha: 0.12),
                  highlightColor: selectedAccent.withValues(alpha: 0.06),
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: 20,
                      left: 35,
                      right: 35,
                      
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeOut,
                          width: iconBoxSize,
                          height: iconBoxSize,
                          decoration: BoxDecoration(
                            gradient: selected
                                ? LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      selectedAccent.withValues(alpha: 0.18),
                                      Colors.white.withValues(alpha: 0.28),
                                    ],
                                  )
                                : LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      Colors.white.withValues(alpha: 0.82),
                                      Colors.white.withValues(alpha: 0.70),
                                    ],
                                  ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.black.withValues(alpha: 0.06),
                              width: selected ? 1.3 : 1.0,
                            ),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: selectedAccent.withValues(
                                        alpha: 0.12,
                                      ),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ]
                                : [
                                    BoxShadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.06,
                                      ),
                                      blurRadius: 6,
                                      offset: const Offset(0, 3),
                                    ),
                                  ],
                          ),
                          child: Center(
                            child: AnimatedScale(
                              duration: const Duration(milliseconds: 160),
                              scale: selected ? 1.3 : 1.0,
                              curve: Curves.easeOut,
                              child: FaIcon(
                                item.icon,
                                size: iconSize,
                                color: selected
                                    ? selectedAccent
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: gap),

                        AnimatedDefaultTextStyle(
                          duration: const Duration(milliseconds: 160),
                          style: labelStyle,
                          child: Text(
                            item.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    ),
  );
}


class NavItemData {
  final String label;
  final IconData icon;
  const NavItemData({required this.label, required this.icon});
}
