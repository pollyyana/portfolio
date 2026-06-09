import 'package:flutter/material.dart';
import 'package:portfolio/app/view/widgets/projeto_card_widget.dart';

class CardProjetos extends StatelessWidget {
  const CardProjetos({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        'title': 'MyBookStore',
        'description':
            'Sistema de gerenciamento de livros desenvolvido em Flutter utilizando BLoC, API REST e arquitetura limpa.',
      },
      {
        'title': 'Portfolio',
        'description':
            'Portfólio profissional responsivo desenvolvido com Flutter Web.',
      },
      {
        'title': 'API Shelf',
        'description':
            'Backend desenvolvido com Shelf e SQLite para aplicações Flutter.',
      },
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 48,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1200,
          ),
          child:SizedBox(
  height: 420,
  child: ListView.separated(
    scrollDirection: Axis.horizontal,
    itemCount: projects.length,
    padding: const EdgeInsets.symmetric(horizontal: 24),
    shrinkWrap: true,
    separatorBuilder: (_, _) => const SizedBox(width: 24),
    itemBuilder: (context, index) {
      final project = projects[index];

      return ProjetoCard(
        title: project['title']!,
        description: project['description']!,
      );
    },
  ),
)
        ),
      ),
    );
  }
}
