import 'package:flutter/material.dart';
import '../services/notification_service.dart';
import '../theme/etiqora_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _iconForReminder(int id) {
    switch (id) {
      case NotificationService.dailyTipId:
        return Icons.lightbulb_outline_rounded;
      case NotificationService.checklistId:
        return Icons.checklist_rounded;
      case NotificationService.newGuidesId:
        return Icons.explore_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  Color _colorForReminder(int id) {
    switch (id) {
      case NotificationService.dailyTipId:
        return EtiqoraColors.heritageGold;
      case NotificationService.checklistId:
        return EtiqoraColors.deepSage;
      case NotificationService.newGuidesId:
        return EtiqoraColors.terracotta;
      default:
        return EtiqoraColors.midnightInk;
    }
  }

  Future<void> _pickTime(
    BuildContext context,
    ReminderPreference reminder,
  ) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: reminder.time,
    );
    if (picked == null) return;
    await NotificationService.instance.updateTime(reminder.id, picked);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${reminder.title} updated to ${picked.format(context)}.',
        ),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Future<void> _preview(
    BuildContext context,
    ReminderPreference reminder,
  ) async {
    final body =
        await NotificationService.instance.sendPreviewNotification(reminder.id);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Reminder preview: $body'),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = NotificationService.instance;

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Reminders & Notifications'),
      ),
      body: AnimatedBuilder(
        animation: service,
        builder: (context, _) {
          final reminders = service.reminders;

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
            children: [
              // Summary Hero Card
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      EtiqoraColors.midnightInk,
                      Color(0xFF2D3E52),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color:
                            EtiqoraColors.heritageGold.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.notifications_active_outlined,
                        color: Color(0xFFF3C892),
                        size: 26,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${service.activeCount} of ${reminders.length} active',
                            style: const TextStyle(
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Stay consistent with gentle nudges for daily tips, your checklist, and new cultural guides.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.white.withValues(alpha: 0.84),
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              Text(
                'Learning Reminders',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 12),

              ...reminders.map((reminder) {
                final color = _colorForReminder(reminder.id);
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Icon(
                                  _iconForReminder(reminder.id),
                                  color: color,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      reminder.title,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      reminder.subtitle,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              Switch(
                                value: reminder.enabled,
                                activeColor: color,
                                onChanged: (value) {
                                  service.toggleReminder(reminder.id, value);
                                },
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              OutlinedButton.icon(
                                onPressed: reminder.enabled
                                    ? () => _pickTime(context, reminder)
                                    : null,
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  side: const BorderSide(
                                    color: EtiqoraColors.hairline,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.schedule_rounded,
                                  size: 16,
                                ),
                                label: Text(
                                  '${reminder.cadence} · ${reminder.time.format(context)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              TextButton(
                                onPressed: () => _preview(context, reminder),
                                child: Text(
                                  'Preview',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: color,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ],
          );
        },
      ),
    );
  }
}
