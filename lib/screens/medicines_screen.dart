import 'package:flutter/material.dart';

import '../data/models.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';

class MedicinesScreen extends StatelessWidget {
  const MedicinesScreen({super.key});

  static const _slotIcons = {
    Slot.morning: Icons.wb_sunny_rounded,
    Slot.afternoon: Icons.light_mode_rounded,
    Slot.night: Icons.nightlight_round,
  };

  @override
  Widget build(BuildContext context) {
    final s = AppScope.of(context);
    final scheme = Theme.of(context).colorScheme;
    final isParent = s.role == Role.parent;

    return PageFrame(
      title: s.t('medicines'),
      subtitle: isParent ? s.t('medsSubParent') : s.t('medsSubFamily'),
      fab: FloatingActionButton.extended(
        icon: const Icon(Icons.add_rounded),
        label: Text(s.t('addMedicine')),
        onPressed: () => showDialog<void>(
          context: context,
          builder: (_) => AddMedicineDialog(state: s),
        ),
      ),
      children: [
        SectionCard(
          child: Row(
            children: [
              SizedBox(
                width: 72,
                height: 72,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: s.todayAdherence / 100,
                      strokeWidth: 8,
                      color: AppTheme.green,
                      backgroundColor: scheme.surfaceContainerHighest,
                    ),
                    Center(
                      child: Text('${s.todayAdherence}%',
                          style: const TextStyle(
                              fontWeight: FontWeight.w800, fontSize: 16)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(s.t('adherenceToday'),
                        style: TextStyle(color: scheme.onSurfaceVariant)),
                    Text('${s.takenCount} / ${s.medicines.length}',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ],
          ),
        ),
        for (final slot in Slot.values)
          if (s.medicines.any((m) => m.slot == slot)) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
              child: Row(
                children: [
                  Icon(_slotIcons[slot], color: scheme.primary),
                  const SizedBox(width: 8),
                  Text(s.t(slot.name),
                      style: Theme.of(context)
                          .textTheme
                          .titleMedium
                          ?.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
            ),
            for (final m in s.medicines.where((m) => m.slot == slot))
              Card(
                elevation: 0,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                      color: m.taken
                          ? AppTheme.green.withAlpha(120)
                          : scheme.outlineVariant),
                ),
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: CircleAvatar(
                    backgroundColor: m.taken
                        ? AppTheme.green.withAlpha(40)
                        : scheme.primaryContainer,
                    child: Icon(Icons.medication_rounded,
                        color: m.taken ? AppTheme.green : scheme.primary),
                  ),
                  title: Text(m.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 17)),
                  subtitle: Text('${fmtTod(m.time)} • ${m.dose}'),
                  trailing: isParent
                      ? Transform.scale(
                          scale: 1.4,
                          child: Checkbox(
                            value: m.taken,
                            activeColor: AppTheme.green,
                            onChanged: (_) => s.toggleMedicine(m),
                          ),
                        )
                      : StatusPill(
                          label: m.taken ? s.t('taken') : s.t('pending'),
                          color: m.taken ? AppTheme.green : AppTheme.amber,
                        ),
                ),
              ),
          ],
      ],
    );
  }
}

class AddMedicineDialog extends StatefulWidget {
  const AddMedicineDialog({super.key, required this.state});

  final AppState state;

  @override
  State<AddMedicineDialog> createState() => _AddMedicineDialogState();
}

class _AddMedicineDialogState extends State<AddMedicineDialog> {
  final _name = TextEditingController();
  final _dose = TextEditingController();
  TimeOfDay _time = const TimeOfDay(hour: 8, minute: 0);

  @override
  void dispose() {
    _name.dispose();
    _dose.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = widget.state;
    return AlertDialog(
      title: Text(s.t('addMedicine')),
      content: SizedBox(
        width: 380,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              autofocus: true,
              decoration: InputDecoration(labelText: s.t('name')),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _dose,
              decoration: InputDecoration(labelText: s.t('dose')),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.alarm_rounded),
                label: Text('${s.t('time')}: ${fmtTod(_time)}'),
                onPressed: () async {
                  final t =
                      await showTimePicker(context: context, initialTime: _time);
                  if (t != null) setState(() => _time = t);
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(s.t('cancel')),
        ),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
          onPressed: () {
            if (_name.text.trim().isEmpty) return;
            s.addMedicine(Medicine(
              name: _name.text.trim(),
              dose: _dose.text.trim().isEmpty ? '—' : _dose.text.trim(),
              time: _time,
            ));
            Navigator.pop(context);
          },
          child: Text(s.t('save')),
        ),
      ],
    );
  }
}
