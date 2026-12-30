import 'package:flutter/material.dart';
import '../data/learning_checklist_data.dart';
import '../services/learning_stats_manager.dart';
import '../theme/etiqora_theme.dart';
import 'notifications_screen.dart';

enum _ChecklistFilter { all, remaining, completed }

class LearningChecklistScreen extends StatefulWidget {
  const LearningChecklistScreen({super.key});

  @override
  State<LearningChecklistScreen> createState() =>
      _LearningChecklistScreenState();
}

class _LearningChecklistScreenState extends State<LearningChecklistScreen> {
  final LearningStatsManager _stats = LearningStatsManager.instance;
  _ChecklistFilter _filter = _ChecklistFilter.all;

  Set<String> get _completedIds => _stats.completedTopicIds;
  int get _totalCount => learningChecklistTopics.length;
  int get _completedCount => _completedIds.length;
  double get _progress => _totalCount == 0 ? 0 : _completedCount / _totalCount;

  String get _milestoneLabel {
    final pct = (_progress * 100).round();
    if (pct == 100) return 'Master Explorer!';
    if (pct >= 65) return 'Cultural Scholar';
    if (pct >= 30) return 'Making Progress';
    if (pct > 0) return 'Great Start';
    return 'Ready to Begin';
  }

  List<ChecklistTopic> get _visibleTopics {
    switch (_filter) {
      case _ChecklistFilter.all:
        return learningChecklistTopics;
      case _ChecklistFilter.remaining:
        return learningChecklistTopics
            .where((t) => !_completedIds.contains(t.id))
            .toList();
      case _ChecklistFilter.completed:
        return learningChecklistTopics
            .where((t) => _completedIds.contains(t.id))
            .toList();
    }
  }

  List<ChecklistTopic> get _completedTopics => learningChecklistTopics
      .where((t) => _completedIds.contains(t.id))
      .toList();

  void _toggleTopic(String id) {
    setState(() => _stats.toggleTopic(id));
  }

  void _resetAll() {
    setState(_stats.resetChecklist);
  }

  @override
  Widget build(BuildContext context) {
    final topics = _visibleTopics;
    final completed = _completedTopics;
    final percent = (_progress * 100).round();

    return Scaffold(
      backgroundColor: EtiqoraColors.ivory,
      appBar: AppBar(
        title: const Text('Learning Checklist'),
        actions: [
          IconButton(
            tooltip: 'Checklist Reminders',
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen(),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_outlined,
              color: EtiqoraColors.midnightInk,
            ),
          ),
          if (_completedIds.isNotEmpty)
            TextButton(
              onPressed: _resetAll,
              child: const Text(
                'Reset',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: EtiqoraColors.terracotta,
                ),
              ),
            ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Progress Hero Card
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            sliver: SliverToBoxAdapter(
              child: Container(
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: EtiqoraColors.heritageGold
                                .withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            _milestoneLabel.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.0,
                              color: Color(0xFFF3C892),
                            ),
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '$percent%',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '$_completedCount of $_totalCount topics completed',
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: LinearProgressIndicator(
                        value: _progress,
                        minHeight: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.16),
                        valueColor: const AlwaysStoppedAnimation<Color>(
                          Color(0xFFF3C892),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Filter chips
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 14),
            sliver: SliverToBoxAdapter(
              child: Row(
                children: [
                  _FilterChipButton(
                    label: 'All ($_totalCount)',
                    selected: _filter == _ChecklistFilter.all,
                    onSelected: () =>
                        setState(() => _filter = _ChecklistFilter.all),
                  ),
                  const SizedBox(width: 8),
                  _FilterChipButton(
                    label: 'Left (${_totalCount - _completedCount})',
                    selected: _filter == _ChecklistFilter.remaining,
                    onSelected: () =>
                        setState(() => _filter = _ChecklistFilter.remaining),
                  ),
                  const SizedBox(width: 8),
                  _FilterChipButton(
                    label: 'Done ($_completedCount)',
                    selected: _filter == _ChecklistFilter.completed,
                    onSelected: () =>
                        setState(() => _filter = _ChecklistFilter.completed),
                  ),
                ],
              ),
            ),
          ),

          // Checklist items
          if (topics.isEmpty)
            const SliverPadding(
              padding: EdgeInsets.all(28),
              sliver: SliverToBoxAdapter(
                child: Text(
                  'No topics in this view yet. Tap a topic to update your progress!',
                  textAlign: TextAlign.center,
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              sliver: SliverList.separated(
                itemCount: topics.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final topic = topics[index];
                  final isDone = _completedIds.contains(topic.id);
                  return _ChecklistTile(
                    topic: topic,
                    isCompleted: isDone,
                    onToggle: () => _toggleTopic(topic.id),
                  );
                },
              ),
            ),

          // Completed Activities Summary
          if (completed.isNotEmpty)
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 36),
              sliver: SliverToBoxAdapter(
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: EtiqoraColors.deepSage.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: EtiqoraColors.deepSage.withValues(alpha: 0.25),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.task_alt_rounded,
                            color: EtiqoraColors.deepSage,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Completed Activities',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: EtiqoraColors.deepSage,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: completed
                            .map(
                              (item) => Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: EtiqoraColors.surface,
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: EtiqoraColors.deepSage
                                        .withValues(alpha: 0.25),
                                  ),
                                ),
                                child: Text(
                                  '${item.flag} ${item.title}',
                                  style: const TextStyle(
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w600,
                                    color: EtiqoraColors.midnightInk,
                                  ),
                                ),
                              ),
                            )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    required this.label,
    required this.selected,
    required this.onSelected,
  });

  final String label;
  final bool selected;
  final VoidCallback onSelected;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      showCheckmark: false,
      onSelected: (_) => onSelected(),
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({
    required this.topic,
    required this.isCompleted,
    required this.onToggle,
  });

  final ChecklistTopic topic;
  final bool isCompleted;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCompleted
          ? EtiqoraColors.deepSage.withValues(alpha: 0.06)
          : EtiqoraColors.surface,
      child: InkWell(
        onTap: onToggle,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Checkbox(
                value: isCompleted,
                onChanged: (_) => onToggle(),
                activeColor: EtiqoraColors.deepSage,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
              ),
              const SizedBox(width: 4),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            topic.flag,
                            style: const TextStyle(fontSize: 15),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            '${topic.country} · ${topic.category}',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: EtiqoraColors.heritageGold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        topic.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              decoration: isCompleted
                                  ? TextDecoration.lineThrough
                                  : TextDecoration.none,
                              color: isCompleted
                                  ? EtiqoraColors.mutedSlate
                                  : EtiqoraColors.midnightInk,
                            ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        topic.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
