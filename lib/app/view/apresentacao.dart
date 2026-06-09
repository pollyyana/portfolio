import 'package:flutter/material.dart';
import 'package:portfolio/app/core/theme/pbutton_theme.dart';

class Apresentacao extends StatelessWidget {
  const Apresentacao({super.key});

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
                  color: Colors.deepPurpleAccent,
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
                      color: const Color(0xFFE8EEFF),
                      fontSize: isMobile ? 42 : 68,
                      fontWeight: FontWeight.w800,
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: 'Flutter Developer | Mobile & Web',
                    style: TextStyle(
                      color: Colors.deepPurpleAccent,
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
                'Desenvolvedora Flutter especializada em aplicações mobile e web. '
                'Experiência com arquitetura limpa, gerenciamento de estado, '
                'integração com APIs REST e desenvolvimento de soluções '
                'escaláveis para ambientes corporativos.',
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
                  onPressed: () {},
                  style: AppButtonTheme.primary(),
                  child: const Text('Ver Projetos'),
                ),
                ElevatedButton(
                  onPressed: () {},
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
                top: isMobile ? 48 : 90,
                bottom: isMobile ? 48 : 80,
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
