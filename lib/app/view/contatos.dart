import 'package:flutter/material.dart';
import 'package:portfolio/app/core/theme/color_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  static const _email = 'pollyana.dev@gmail.com';
  static const _githubUrl = 'https://github.com/pollyyana';
  static const _linkedinUrl = 'https://www.linkedin.com/in/pollyana-medeirosk/';

  Future<void> _launch(Uri uri) async {
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Não foi possível abrir $uri');
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 768;
        final isCompact = constraints.maxWidth < 768;
        final year = DateTime.now().year;

        final contactButtons = [
          _ContactButton(
            icon: Icons.mail_outline_rounded,
            label: isCompact ? 'e-mail' : _email,
            compact: isCompact,
            onTap: () => _launch(Uri(scheme: 'mailto', path: _email)),
          ),
          _ContactButton(
            icon: Icons.code_rounded,
            label: 'github',
            compact: isCompact,
            onTap: () => _launch(Uri.parse(_githubUrl)),
          ),
          _ContactButton(
            icon: Icons.work_outline_rounded,
            label: 'linkedin',
            compact: isCompact,
            onTap: () => _launch(Uri.parse(_linkedinUrl)),
          ),
        ];

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                isDesktop ? 80 : 24,
                24,
                isDesktop ? 80 : 24,
                40,
              ),
              child: Column(
                children: [
                  DecoratedBox(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.borderSubtle,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: isCompact
                          ? _MobileContactCard(buttons: contactButtons)
                          : AspectRatio(
                              aspectRatio: 1584 / 396,
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.asset(
                                    'assets/capa_contato.png',
                                    fit: BoxFit.cover,
                                    alignment: Alignment.center,
                                  ),
                                  Positioned(
                                    left: 16,
                                    right: 16,
                                    bottom: 10,
                                    child: Wrap(
                                      alignment: WrapAlignment.center,
                                      spacing: 10,
                                      runSpacing: 10,
                                      children: contactButtons,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  isDesktop
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _FooterLeft(year: year),
                            const _FooterRight(),
                          ],
                        )
                      : Column(
                          children: [
                            _FooterLeft(year: year),
                            const SizedBox(height: 12),
                            const _FooterRight(),
                          ],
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

/// No mobile a capa 4:1 fica baixa demais para botões em cima da arte.
class _MobileContactCard extends StatelessWidget {
  const _MobileContactCard({required this.buttons});

  final List<Widget> buttons;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AspectRatio(
          aspectRatio: 1584 / 396,
          child: Image.asset(
            'assets/capa_contato.png',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
          color: AppColors.overlayDarker,
          child: Row(
            children: [
              for (var i = 0; i < buttons.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(child: buttons[i]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.compact = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(compact ? 8 : 10),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 8 : 20,
            vertical: compact ? 8 : 12,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(compact ? 8 : 10),
            color: AppColors.overlayDark,
            border: Border.all(
              color: AppColors.borderMedium,
            ),
          ),
          child: Row(
            mainAxisSize: compact ? MainAxisSize.max : MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: compact ? 15 : 18,
                color: AppColors.textPrimary,
              ),
              SizedBox(width: compact ? 6 : 10),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: compact ? 11 : 14,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FooterLeft extends StatelessWidget {
  const _FooterLeft({required this.year});

  final int year;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 12,
          color: AppColors.textFaint,
        ),
        children: [
          TextSpan(text: '© $year '),
          const TextSpan(
            text: 'Pollyana Medeiros',
            style: TextStyle(color: AppColors.accentCyan),
          ),
          const TextSpan(text: ' · Flutter Developer'),
        ],
      ),
    );
  }
}

class _FooterRight extends StatelessWidget {
  const _FooterRight();

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: TextStyle(
          fontFamily: 'monospace',
          fontSize: 12,
          color: AppColors.textFaint,
        ),
        children: const [
          TextSpan(text: 'feito com '),
          TextSpan(
            text: 'Flutter',
            style: TextStyle(color: AppColors.accentCyan),
          ),
          TextSpan(text: ' ♥ · Brasília'),
        ],
      ),
    );
  }
}