import 'package:flutter/material.dart';
import 'package:portfolio/app/core/theme/color_theme.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:portfolio/app/providers/experiences_provider.dart';
import 'package:portfolio/app/view/widgets/portfolio_loader.dart';

class ExperienceSection extends ConsumerWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final experiencesAsync = ref.watch(experiencesProvider);

    return experiencesAsync.when(
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(72),
          child: PortfolioLoader(size: 56),
        ),
      ),
      error: (_, _) => const Center(
        child: Padding(
          padding: EdgeInsets.all(72),
          child: Text(
            'Não foi possível carregar as experiências.',
            style: TextStyle(color: AppColors.textSecondary),
          ),
        ),
      ),
      data: (experiences) {
        if (experiences.isEmpty) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(72),
              child: Text(
                'Não foi possível carregar as experiências.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
          );
        }

        return _ExperienceContent(experiences: experiences);
      },
    );
  }
}

class _ExperienceContent extends StatefulWidget {
  const _ExperienceContent({required this.experiences});

  final List<Map<String, dynamic>> experiences;

  @override
  State<_ExperienceContent> createState() => _ExperienceContentState();
}

class _ExperienceContentState extends State<_ExperienceContent> {
  static const _initialVisible = 3;

  bool _showAll = false;

  Widget _showMoreButton({
    required bool expanded,
    required VoidCallback onPressed,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 8, bottom: 8),
        child: TextButton.icon(
          onPressed: onPressed,
          icon: Icon(
            expanded ? Icons.expand_less_rounded : Icons.expand_more_rounded,
            size: 20,
          ),
          label: Text(expanded ? 'Ver menos' : 'Ver mais'),
          style: TextButton.styleFrom(
            foregroundColor: AppColors.accent,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final workItems = widget.experiences
        .where((e) => e['type'] != 'education')
        .toList();
    final educationItems = widget.experiences
        .where((e) => e['type'] == 'education')
        .toList();

    final visibleWork = _showAll || workItems.length <= _initialVisible
        ? workItems
        : workItems.take(_initialVisible).toList();

    return LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 1024;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 1400,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: isDesktop ? 80 : 24,
                    vertical: 40,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Trajetória',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: isDesktop ? 52 : 36,
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                          height: 1.1,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxWidth: isDesktop ? 720 : double.infinity,
                        ),
                        child: Text(
                          'Histórico profissional e formação que moldaram '
                          'minha jornada como desenvolvedora.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: isDesktop ? 17 : 15,
                            height: 1.6,
                            color: AppColors.textDim,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      ..._buildTimeline(
                        items: visibleWork,
                        isDesktop: isDesktop,
                        showExperienceBadge: true,
                      ),
                      if (workItems.length > _initialVisible)
                        _showMoreButton(
                          expanded: _showAll,
                          onPressed: () {
                            setState(() => _showAll = !_showAll);
                          },
                        ),
                      if (educationItems.isNotEmpty) ...[
                        SizedBox(height: isDesktop ? 48 : 36),
                        _SectionHeading(
                          title: 'Formação',
                          isDesktop: isDesktop,
                        ),
                        SizedBox(height: isDesktop ? 28 : 20),
                        ..._buildTimeline(
                          items: educationItems,
                          isDesktop: isDesktop,
                          showExperienceBadge: false,
                          isEducation: true,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        );
  }

  List<Widget> _buildTimeline({
    required List<Map<String, dynamic>> items,
    required bool isDesktop,
    bool showExperienceBadge = true,
    bool isEducation = false,
  }) {
    return List.generate(items.length, (index) {
      final item = items[index];
      final isLast = index == items.length - 1;
      final accent = isEducation
          ? AppColors.accentCyan
          : AppColors.accent;
      final location = item['location'] as String?;
      final highlights =
          (item['highlights'] as List?)?.cast<String>() ?? const <String>[];
      final tags =
          (item['tags'] as List?)?.cast<String>() ?? const <String>[];

      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  decoration: BoxDecoration(
                    color: accent,
                    shape: BoxShape.circle,
                  ),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 2,
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      color: Colors.white12,
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          item['period'] as String? ?? '',
                          style: TextStyle(
                            color: accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(width: 10),
                        if (showExperienceBadge)
                          _TypeBadge(
                            label: 'Experiência',
                            color: accent,
                          ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item['title'] as String? ?? '',
                      style: TextStyle(
                        fontSize: isDesktop ? 24 : 20,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    if (location != null) ...[
                      const SizedBox(height: 10),
                      _ExperienceLocation(
                        location: location,
                        accent: accent,
                        isDesktop: isDesktop,
                        isEducation: isEducation,
                      ),
                    ],
                    const SizedBox(height: 12),
                    Text(
                      item['description'] as String? ?? '',
                      style: TextStyle(
                        fontSize: isDesktop ? 15 : 14,
                        color: AppColors.textSecondary,
                        height: 1.7,
                      ),
                    ),
                    if (highlights.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      ...highlights.map(
                        (h) => _HighlightItem(
                          text: h,
                          accent: accent,
                          isDesktop: isDesktop,
                        ),
                      ),
                    ],
                    if (tags.isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: tags.map((t) => _TechChip(label: t)).toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }
}

class _ExperienceLocation extends StatelessWidget {
  const _ExperienceLocation({
    required this.location,
    required this.accent,
    required this.isDesktop,
    this.isEducation = false,
  });

  final String location;
  final Color accent;
  final bool isDesktop;
  final bool isEducation;

  @override
  Widget build(BuildContext context) {
    final parts = location.split(' · ');
    final company = parts.first.trim();
    final details =
        parts.length > 1 ? parts.sublist(1).join(' · ').trim() : null;

    final companyStyle = TextStyle(
      fontSize: isDesktop ? 16 : 15,
      fontWeight: FontWeight.w700,
      color: AppColors.textPrimary,
      letterSpacing: 0.1,
      height: 1.35,
    );
    final detailsStyle = TextStyle(
      fontSize: isDesktop ? 13 : 12,
      fontWeight: FontWeight.w500,
      color: AppColors.textSubtle,
      height: 1.35,
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: accent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            isEducation ? Icons.school_rounded : Icons.business_rounded,
            size: 16,
            color: accent,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text.rich(
            TextSpan(
              style: companyStyle,
              children: [
                TextSpan(text: company),
                if (details != null)
                  TextSpan(
                    text: ' · $details',
                    style: detailsStyle,
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.isDesktop,
  });

  final String title;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.accentCyan.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.accentCyan.withValues(alpha: 0.35),
            ),
          ),
          child: const Icon(
            Icons.school_rounded,
            color: AppColors.accentCyan,
            size: 22,
          ),
        ),
        const SizedBox(width: 16),
        Text(
          title,
          style: TextStyle(
            fontSize: isDesktop ? 36 : 28,
            fontWeight: FontWeight.w800,
            color: AppColors.textPrimary,
            letterSpacing: -0.3,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
            height: 1,
            color: AppColors.accentCyan.withValues(alpha: 0.25),
          ),
        ),
      ],
    );
  }
}

class _TypeBadge extends StatelessWidget {
  const _TypeBadge({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: color,
        ),
      ),
    );
  }
}

class _HighlightItem extends StatelessWidget {
  const _HighlightItem({
    required this.text,
    required this.accent,
    required this.isDesktop,
  });

  final String text;
  final Color accent;
  final bool isDesktop;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 7),
            child: Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: accent,
                shape: BoxShape.circle,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: isDesktop ? 14.5 : 13.5,
                color: AppColors.textTertiary,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  const _TechChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.borderSubtle),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textStrong,
        ),
      ),
    );
  }
}
