import 'package:flutter/material.dart';

import '../data/mock_data.dart';
import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class SevaScreen extends StatefulWidget {
  const SevaScreen({super.key});

  @override
  State<SevaScreen> createState() => _SevaScreenState();
}

class _SevaScreenState extends State<SevaScreen> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final helpers = MockData.helpers
        .where((h) => _filter == 'all' || h.serviceKey == _filter)
        .toList();

    return PageFrame(
      title: s.t('sevaTitle'),
      subtitle: s.t('sevaSub'),
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final k in ['all', ...MockData.serviceKeys])
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(s.t(k)),
                    selected: _filter == k,
                    onSelected: (_) => setState(() => _filter = k),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth >= 980 ? 3 : (c.maxWidth >= 640 ? 2 : 1);
          final w = (c.maxWidth - (cols - 1) * 14) / cols;
          return Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              for (final h in helpers)
                SizedBox(width: w, child: _HelperCard(helper: h)),
            ],
          );
        }),
        if (s.bookings.isNotEmpty) ...[
          const SizedBox(height: 20),
          SectionCard(
            title: s.t('myBookings'),
            child: Column(
              children: [
                for (final b in s.bookings)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.event_available_rounded,
                        color: AppTheme.green),
                    title: Text(b.helper.name,
                        style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle:
                        Text('${s.t(b.helper.serviceKey)} • ${b.when}'),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _HelperCard extends StatelessWidget {
  const _HelperCard({required this.helper});

  final Helper helper;

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final h = helper;

    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: scheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 26,
                  backgroundColor: scheme.secondaryContainer,
                  child: Text(h.initials,
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(h.name,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16)),
                          ),
                          if (h.verified) ...[
                            const SizedBox(width: 4),
                            Tooltip(
                              message: s.t('verified'),
                              child: const Icon(Icons.verified_rounded,
                                  size: 18, color: Color(0xFF1E88E5)),
                            ),
                          ],
                        ],
                      ),
                      Text(s.t(h.serviceKey),
                          style: TextStyle(color: scheme.primary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 14,
              runSpacing: 6,
              children: [
                _Meta(Icons.star_rounded, '${h.rating}',
                    color: const Color(0xFFF2A100)),
                _Meta(Icons.task_alt_rounded, '${h.visits} ${s.t('jobs')}'),
                _Meta(Icons.near_me_rounded, '${h.distanceKm} ${s.t('kmAway')}'),
              ],
            ),
            const SizedBox(height: 6),
            _Meta(Icons.translate_rounded,
                '${s.t('speaks')}: ${h.languages.join(', ')}'),
            const SizedBox(height: 12),
            Row(
              children: [
                Text('₹${h.pricePerHour}',
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.w800)),
                Text(' / ${s.t('hr')}',
                    style: TextStyle(color: scheme.onSurfaceVariant)),
                const Spacer(),
                FilledButton(
                  style: FilledButton.styleFrom(minimumSize: const Size(96, 42)),
                  onPressed: () => showModalBottomSheet<void>(
                    context: context,
                    showDragHandle: true,
                    isScrollControlled: true,
                    constraints: const BoxConstraints(maxWidth: 560),
                    builder: (_) => _BookingSheet(helper: h, state: s),
                  ),
                  child: Text(s.t('book')),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta(this.icon, this.text, {this.color});

  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final muted = Theme.of(context).colorScheme.onSurfaceVariant;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color ?? muted),
        const SizedBox(width: 4),
        Flexible(
            child: Text(text,
                style: TextStyle(color: muted, fontSize: 13),
                overflow: TextOverflow.ellipsis)),
      ],
    );
  }
}

class _BookingSheet extends StatefulWidget {
  const _BookingSheet({required this.helper, required this.state});

  final Helper helper;
  final AppState state;

  @override
  State<_BookingSheet> createState() => _BookingSheetState();
}

class _BookingSheetState extends State<_BookingSheet> {
  String _day = 'today';
  String _slot = 'slotMorning';

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    final h = widget.helper;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${h.name} • ${s.t(h.serviceKey)}',
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 16),
          Text(s.t('chooseDay')),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final d in ['today', 'tomorrow', 'dayAfter'])
                ChoiceChip(
                  label: Text(s.t(d)),
                  selected: _day == d,
                  onSelected: (_) => setState(() => _day = d),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              for (final sl in ['slotMorning', 'slotEvening'])
                ChoiceChip(
                  label: Text(s.t(sl)),
                  selected: _slot == sl,
                  onSelected: (_) => setState(() => _slot = sl),
                ),
            ],
          ),
          const SizedBox(height: 22),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () {
                final messenger = ScaffoldMessenger.of(context);
                s.book(h, '${s.t(_day)}, ${s.t(_slot)}');
                Navigator.pop(context);
                messenger.showSnackBar(SnackBar(
                  content: Text(s.t('bookingConfirmed')),
                  behavior: SnackBarBehavior.floating,
                ));
              },
              child: Text('${s.t('confirmBooking')} • ₹${h.pricePerHour}'),
            ),
          ),
        ],
      ),
    );
  }
}
