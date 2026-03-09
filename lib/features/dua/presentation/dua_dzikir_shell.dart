import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'dua_screen_impl.dart';
import '../../dzikir/presentation/dzikir_screen.dart';

/// Shell that hosts both the Dua and Dzikir tabs under a single NavigationBar
/// tab entry.
class DuaDzikirShell extends StatefulWidget {
  const DuaDzikirShell({super.key});

  @override
  State<DuaDzikirShell> createState() => _DuaDzikirShellState();
}

class _DuaDzikirShellState extends State<DuaDzikirShell>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.duaDzikir),
        centerTitle: true,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(icon: const Icon(Icons.menu_book_outlined), text: l10n.dua),
            Tab(icon: const Icon(Icons.repeat_outlined), text: l10n.dzikir),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: const [
          DuaScreenImpl(),
          DzkirScreen(),
        ],
      ),
    );
  }
}
