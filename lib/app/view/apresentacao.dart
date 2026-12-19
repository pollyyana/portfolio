import 'package:flutter/material.dart';
import 'package:portfolio/app/core/theme/color_theme.dart';
import 'package:portfolio/app/core/theme/pbutton_theme.dart';
import 'package:url_launcher/url_launcher.dart';

class Apresentacao extends StatelessWidget {
  const Apresentacao({
    super.key,
    this.onVerProjetosTap,
  });

  final VoidCallback? onVerProjetosTap;

  Future<void> _downloadCv() async {
    await launchUrl(
      Uri.parse('/cv/pollyana_medeiros_flutter.pdf'),
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 768;

        final content = Column(
          crossAxisAlignment:
              isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(100),
              ),
              child: const Text(
                '🚀 Disponível para oportunidades',
                style: TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),

            const SizedBox(height: 24),

            RichText(
              textAlign: isMobile ? TextAlign.center : TextAlign.start,
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Pollyana Medeiros\n',
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: isMobile ? 42 : 68,
                      fontWeight: FontWeight.w800,
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: 'Flutter Developer',
                    style: TextStyle(
                      color: AppColors.accent,
                      fontSize: isMobile ? 22 : 32,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 900,
              ),
              child: Text(
                'Desenvolvedora Flutter com experiência no desenvolvimento de '
                'aplicações mobile corporativas para startups e empresas de '
                'diversos setores, com foco em performance, segurança e '
                'experiência do usuário. Responsável pela arquitetura de '
                'projetos, implementação de arquitetura modular, '
                'gerenciamento de estado com Provider e deploy nas lojas '
                '(App Store e Google Play). Venho aplicando Inteligência '
                'Artificial e prompt engineering no dia a dia para otimizar '
                'fluxos de desenvolvimento e acelerar entregas com mais '
                'qualidade. Perfil analítico, autônoma e com forte '
                'comprometimento com boas práticas de engenharia de software.',
                textAlign: isMobile ? TextAlign.center : TextAlign.start,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: isMobile ? 15 : 20,
                  height: 1.8,
                ),
              ),
            ),

            const SizedBox(height: 40),

            Wrap(
              alignment:
                  isMobile ? WrapAlignment.center : WrapAlignment.start,
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton(
                  onPressed: onVerProjetosTap,
                  style: AppButtonTheme.primary(),
                  child: const Text('Ver Projetos'),
                ),
                ElevatedButton(
                  onPressed: _downloadCv,
                  style: AppButtonTheme.secondary(),
                  child: const Text('Baixar CV'),
                ),
              ],
            ),
          ],
        );

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 1600,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                left: isMobile ? 24 : 80,
                right: isMobile ? 24 : 80,
                top: isMobile ? 40 : 64,
                bottom: isMobile ? 8 : 12,
              ),
              child: isMobile
                  ? content
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 7,
                          child: content,
                        ),
                        const SizedBox(width: 40),
                        Expanded(
                          flex: 5,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Image.asset(
                              'assets/eu.png',
                              height: 520,
                              fit: BoxFit.contain,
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
