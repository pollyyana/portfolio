import 'package:flutter/material.dart';
import 'package:portfolio/app/view/widgets/logo.dart';

enum NavbarSection {
  inicio,
  projetos,
  experiencia,
}

class PortfolioNavbar extends StatefulWidget
    implements PreferredSizeWidget {
  const PortfolioNavbar({
    super.key,
    required this.onSectionTap,
  });

  final ValueChanged<NavbarSection> onSectionTap;

  @override
  Size get preferredSize => const Size.fromHeight(80);

  @override
  State<PortfolioNavbar> createState() => _PortfolioNavbarState();
}

class _PortfolioNavbarState extends State<PortfolioNavbar> {
  NavbarSection _active = NavbarSection.inicio;

  final links = <({String label, NavbarSection section})>[
    (
      label: 'Início',
      section: NavbarSection.inicio,
    ),
    (
      label: 'Projetos',
      section: NavbarSection.projetos,
    ),
    (
      label: 'Experiência',
      section: NavbarSection.experiencia,
    ),
  ];

  void _go(NavbarSection section) {
    setState(() => _active = section);
    widget.onSectionTap(section);
  }

  Widget _link({
    required String label,
    required NavbarSection section,
  }) {
    final active = _active == section;

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => _go(section),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: active
              ? Colors.white.withOpacity(0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active
                ? Colors.white
                : const Color(0xFF8892A4),
            fontWeight:
                active ? FontWeight.w600 : FontWeight.w400,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile =
        MediaQuery.of(context).size.width < 768;

    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1100,
          ),
          child: Container(
            height: 56,
            margin: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 48,
            ),
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 16 : 24,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.05),
              ),
            ),
            child: Row(
              children: [
                const Logo(),
                const Spacer(),

                if (!isMobile) ...[
                  ...links.map(
                    (item) => _link(
                      label: item.label,
                      section: item.section,
                    ),
                  ),

                  const SizedBox(width: 16),

                ] else
                  PopupMenuButton<NavbarSection>(
                    icon: const Icon(
                      Icons.menu_rounded,
                      color: Color(0xFF8892A4),
                    ),
                    color: const Color(0xFF12121F),
                    onSelected: _go,
                    itemBuilder: (_) => links
                        .map(
                          (item) => PopupMenuItem(
                            value: item.section,
                            child: Text(item.label),
                          ),
                        )
                        .toList(),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
