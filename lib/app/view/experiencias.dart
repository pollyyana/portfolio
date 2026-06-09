import 'package:flutter/material.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final experiences = [
      {
        'period': '2025 - Atual',
        'title': 'Flutter Developer',
        'description':
            'Desenvolvimento de aplicações mobile e web utilizando Flutter, arquitetura limpa, gerenciamento de estado e integração com APIs REST.',
      },
      {
        'period': '2024 - 2025',
        'title': 'Analista de Sistemas',
        'description':
            'Atuação em análise de requisitos, manutenção de sistemas corporativos e desenvolvimento de soluções para diferentes áreas de negócio.',
      },
      {
        'period': '2023 - 2024',
        'title': 'Academia do Flutter',
        'description':
            'Formação avançada em Flutter, arquitetura limpa, testes automatizados, consumo de APIs e boas práticas de desenvolvimento.',
      },
    ];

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
                vertical: 72,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '// experiência',
                    style: TextStyle(
                      fontSize: 12,
                      color: Color(0xFF54C5F8),
                      fontFamily: 'monospace',
                      letterSpacing: 1,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Trajetória',
                    style: TextStyle(
                      fontSize: isDesktop ? 36 : 28,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFFE8EEFF),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Histórico profissional e formação.',
                    style: TextStyle(
                      fontSize: 15,
                      color: Colors.white.withValues(alpha: 0.6),
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 56),

                  Column(
                    children: List.generate(
                      experiences.length,
                      (index) {
                        final item = experiences[index];
                        final isLast =
                            index == experiences.length - 1;

                        return IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  Container(
                                    width: 14,
                                    height: 14,
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF7C4DFF),
                                      shape: BoxShape.circle,
                                    ),
                                  ),

                                  if (!isLast)
                                    Expanded(
                                      child: Container(
                                        width: 2,
                                        margin:
                                            const EdgeInsets.symmetric(
                                          vertical: 8,
                                        ),
                                        color: Colors.white12,
                                      ),
                                    ),
                                ],
                              ),

                              const SizedBox(width: 24),

                              Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(bottom: 48),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        item['period']!,
                                        style: const TextStyle(
                                          color: Color(0xFF54C5F8),
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),

                                      const SizedBox(height: 8),

                                      Text(
                                        item['title']!,
                                        style: TextStyle(
                                          fontSize:
                                              isDesktop ? 24 : 20,
                                          fontWeight: FontWeight.w700,
                                          color:
                                              const Color(0xFFE8EEFF),
                                        ),
                                      ),

                                      const SizedBox(height: 12),

                                      Text(
                                        item['description']!,
                                        style: TextStyle(
                                          fontSize:
                                              isDesktop ? 15 : 14,
                                          color: const Color(
                                            0xFF9BA3C7,
                                          ),
                                          height: 1.7,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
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
