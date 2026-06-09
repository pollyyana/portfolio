import 'package:flutter/material.dart';
import 'package:portfolio/app/view/apresentacao.dart';
import 'package:portfolio/app/view/card_projetos.dart';
import 'package:portfolio/app/view/experiencias.dart';
import 'package:portfolio/app/view/navbar.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();

  final _inicioKey = GlobalKey();
  final _projetosKey = GlobalKey();
  final _experienciaKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;

    if (ctx == null) return;

    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeInOut,
      alignment: 0.05,
    );
  }

  void _onSectionTap(NavbarSection section) {
    switch (section) {
      case NavbarSection.inicio:
        _scrollTo(_inicioKey);
        break;

      case NavbarSection.projetos:
        _scrollTo(_projetosKey);
        break;

      case NavbarSection.experiencia:
        _scrollTo(_experienciaKey);
        break;
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PortfolioNavbar(
        onSectionTap: _onSectionTap,
      ),
      body: ListView(
        controller: _scrollController,
        children: [
          Apresentacao(
            key: _inicioKey,
          ),

          const Center(
            child: SizedBox(
              width: 250,
              child: Divider(),
            ),
          ),

          const SizedBox(height: 32),

          CardProjetos(
            key: _projetosKey,
          ),

          const SizedBox(height: 32),

          ExperienceSection(
            key: _experienciaKey,
          ),

          const SizedBox(height: 48),
        ],
      ),
    );
  }
}
