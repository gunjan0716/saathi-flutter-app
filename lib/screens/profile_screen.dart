import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final isParent = s.role == Role.parent;
    final name = isParent ? s.parentName : '${s.familyName} Sharma';

    return PageFrame(
      title: s.t('profile'),
      children: [
        SectionCard(
          child: Row(
            children: [
              CircleAvatar(
                radius: 34,
                backgroundColor: scheme.primaryContainer,
                child: Icon(
                    isParent
                        ? Icons.elderly_rounded
                        : Icons.family_restroom_rounded,
                    size: 36,
                    color: scheme.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name,
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    Text(s.phone.isEmpty ? '+91 —' : '+91 ${s.phone}',
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                    const SizedBox(height: 6),
                    StatusPill(
                      label: isParent ? s.t('roleParent') : s.t('roleFamily'),
                      color: scheme.primary,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        TwoColumn(
          left: [
            SectionCard(
              title: s.t('settings'),
              child: Column(
                children: [
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.translate_rounded),
                    title: Text(s.t('language')),
                    trailing: const LangToggle(),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary: const Icon(Icons.text_increase_rounded),
                    title: Text(s.t('largeText')),
                    subtitle: Text(s.t('largeTextSub')),
                    value: s.largeText,
                    onChanged: (_) => s.toggleLargeText(),
                  ),
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.alarm_rounded),
                    title: Text(s.t('checkInBy')),
                    trailing: Text(fmtTod(s.checkInBy),
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    onTap: () async {
                      final t = await showTimePicker(
                          context: context, initialTime: s.checkInBy);
                      if (t != null) s.setCheckInBy(t);
                    },
                  ),
                ],
              ),
            ),
          ],
          right: [
            SectionCard(
              title: s.t('emergencyContacts'),
              child: Column(
                children: [
                  for (final c in MockData.contacts)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: CircleAvatar(
                        backgroundColor: AppTheme.danger.withAlpha(28),
                        child: Icon(c.icon, color: AppTheme.danger),
                      ),
                      title: Text(c.name,
                          style: const TextStyle(fontWeight: FontWeight.w600)),
                      subtitle: Text('${c.relation} • ${c.phone}'),
                      trailing: IconButton(
                        icon: const Icon(Icons.call_rounded),
                        tooltip: s.t('call'),
                        onPressed: () =>
                            toast(context, '${s.t('calling')} ${c.name}…'),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        SectionCard(
          child: Row(
            children: [
              Icon(Icons.lock_rounded, color: scheme.primary),
              const SizedBox(width: 12),
              Expanded(child: Text(s.t('privacy'))),
            ],
          ),
        ),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            OutlinedButton.icon(
              icon: const Icon(Icons.swap_horiz_rounded),
              label: Text(s.t('switchRole')),
              onPressed: () =>
                  s.setRole(isParent ? Role.family : Role.parent),
            ),
            TextButton.icon(
              icon: const Icon(Icons.logout_rounded),
              label: Text(s.t('logout')),
              onPressed: s.logout,
            ),
          ],
        ),
      ],
    );
  }
}
