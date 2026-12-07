import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../widgets/common.dart';

class RoleSelectScreen extends StatelessWidget {
  const RoleSelectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final text = Theme.of(context).textTheme;

    void pick(Role r) {
      s.setRole(r);
      s.setStage(Stage.login);
    }

    final cards = [
      _RoleCard(
        icon: Icons.elderly_rounded,
        title: s.t('iAmParent'),
        subtitle: s.t('iAmParentSub'),
        onTap: () => pick(Role.parent),
      ),
      _RoleCard(
        icon: Icons.family_restroom_rounded,
        title: s.t('iAmFamily'),
        subtitle: s.t('iAmFamilySub'),
        onTap: () => pick(Role.family),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          tooltip: s.t('back'),
          onPressed: () => s.setStage(Stage.onboarding),
        ),
        actions: const [LangToggle(), SizedBox(width: 16)],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: Column(
              children: [
                const BrandMark(compact: true),
                const SizedBox(height: 20),
                Text(s.t('whoAreYou'),
                    textAlign: TextAlign.center,
                    style: text.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text(s.t('whoAreYouSub'), textAlign: TextAlign.center),
                const SizedBox(height: 32),
                LayoutBuilder(builder: (context, c) {
                  if (c.maxWidth >= 600) {
                    return Row(children: [
                      Expanded(child: cards[0]),
                      const SizedBox(width: 16),
                      Expanded(child: cards[1]),
                    ]);
                  }
                  return Column(children: [
                    cards[0],
                    const SizedBox(height: 16),
                    cards[1],
                  ]);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundColor: scheme.primaryContainer,
                child: Icon(icon, size: 44, color: scheme.primary),
              ),
              const SizedBox(height: 16),
              Text(title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700)),
              const SizedBox(height: 6),
              Text(subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: scheme.onSurfaceVariant)),
            ],
          ),
        ),
      ),
    );
  }
}
