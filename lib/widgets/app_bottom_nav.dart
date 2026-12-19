import 'package:flutter/material.dart';

/// Barre de navigation inférieure de la maquette : fond blanc à coins supérieurs arrondis,
/// icônes et libellés, indicateur orange sous l'onglet actif.
/// Ordre visuel (de gauche à droite) : الرئيسية · الخدمات · طلباتي · الجماعة.
class AppBottomNav extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const AppBottomNav({super.key, required this.selectedIndex, required this.onSelected});

  static const Color _active = Color(0xFFF07415);
  static const Color _inactive = Color(0xFF3E4A56);

  // Centre horizontal de chaque onglet et taille de l'icône, en pixels de maquette (941 de large).
  static const _items = <_NavItem>[
    _NavItem('الرئيسية', 'assets/images/home/nav_home.png', 124, 57, 51),
    _NavItem('الخدمات', 'assets/images/home/nav_services.png', 354, 46, 47),
    _NavItem('طلباتي', 'assets/images/home/nav_requests.png', 574, 43, 50),
    _NavItem('الجماعة', 'assets/images/home/nav_commune.png', 809, 53, 51),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final u = width / 941;
    final bottomInset = MediaQuery.paddingOf(context).bottom;
    final active = _items[selectedIndex];

    return Container(
      width: width,
      height: 137 * u + bottomInset,
      decoration: BoxDecoration(
        color: const Color(0xFFFDFAF8),
        borderRadius: BorderRadius.vertical(top: Radius.circular(64 * u)),
        boxShadow: const [BoxShadow(color: Color(0x18000000), blurRadius: 18, offset: Offset(0, -4))],
      ),
      child: Stack(
        children: [
          for (var i = 0; i < _items.length; i++) _tab(i, _items[i], u),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOut,
            left: (active.cx - 78.5) * u,
            top: 119 * u,
            width: 157 * u,
            height: 6 * u,
            child: DecoratedBox(
              decoration: BoxDecoration(color: _active, borderRadius: BorderRadius.circular(3 * u)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tab(int index, _NavItem item, double u) {
    final selected = index == selectedIndex;
    final color = selected ? _active : _inactive;
    return Positioned(
      left: (item.cx - 105) * u,
      width: 210 * u,
      top: 0,
      height: 125 * u,
      child: Semantics(
        button: true,
        selected: selected,
        label: item.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => onSelected(index),
          child: ExcludeSemantics(
            child: Stack(
              children: [
                Positioned(
                  left: (105 - item.iconW / 2) * u,
                  top: (40.5 - item.iconH / 2) * u,
                  width: item.iconW * u,
                  height: item.iconH * u,
                  child: Image.asset(item.asset, color: color, colorBlendMode: BlendMode.srcIn),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 66 * u,
                  height: 44 * u,
                  child: Center(
                    child: Text(
                      item.label,
                      textDirection: TextDirection.rtl,
                      maxLines: 1,
                      style: TextStyle(
                        fontSize: 31 * u,
                        height: 1.2,
                        fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                        color: color,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final String label;
  final String asset;
  final double cx;
  final double iconW;
  final double iconH;
  const _NavItem(this.label, this.asset, this.cx, this.iconW, this.iconH);
}
