import 'package:flutter/material.dart';

import 'features/task_manager/task_database.dart';
import 'features/task_manager/task_manager_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// Null while loading, or when the database cannot be read.
  int? _taskCount;

  @override
  void initState() {
    super.initState();
    _loadTaskCount();
  }

  Future<void> _loadTaskCount() async {
    int? count;
    try {
      count = await TaskDatabase().count();
    } catch (error) {
      debugPrint('Could not count tasks: $error');
    }
    if (mounted) setState(() => _taskCount = count);
  }

  Future<void> _openTasks() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const TaskManagerScreen()));
    await _loadTaskCount();
  }

  @override
  Widget build(BuildContext context) {
    final modules = [
      _Module(
        'Task Manager',
        Icons.checklist,
        const [Color(0xFFF59E0B), Color(0xFFEA580C)],
        count: _taskCount,
        onTap: _openTasks,
      ),
      const _Module('Sites & Projects', Icons.location_on_outlined, [
        Color(0xFF0EA5E9),
        Color(0xFF2563EB),
      ]),
      const _Module('Workers', Icons.people_outline, [
        Color(0xFF8B5CF6),
        Color(0xFF6366F1),
      ]),
      const _Module('Attendance', Icons.event_available_outlined, [
        Color(0xFF10B981),
        Color(0xFF059669),
      ]),
      const _Module('Daily Reports', Icons.assignment_outlined, [
        Color(0xFF06B6D4),
        Color(0xFF0891B2),
      ]),
      const _Module('Area Photo Guide', Icons.image_outlined, [
        Color(0xFFEC4899),
        Color(0xFFDB2777),
      ]),
      const _Module('Material & Stock', Icons.inventory_2_outlined, [
        Color(0xFFA16207),
        Color(0xFFCA8A04),
      ]),
      const _Module(
        'Ledger & Payments',
        Icons.account_balance_wallet_outlined,
        [Color(0xFF22C55E), Color(0xFF16A34A)],
      ),
      const _Module('Invoices', Icons.receipt_long_outlined, [
        Color(0xFFEF4444),
        Color(0xFFE11D48),
      ]),
      const _Module('Notifications', Icons.notifications_outlined, [
        Color(0xFF64748B),
        Color(0xFF334155),
      ], unit: 'reminder'),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('PoleTrack')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 180,
          // Grow with the user's text size so labels do not overflow.
          mainAxisExtent: 90 + MediaQuery.textScalerOf(context).scale(64),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: modules.length,
        itemBuilder: (context, index) {
          final module = modules[index];
          return _ModuleTile(module: module, onTap: module.onTap);
        },
      ),
    );
  }
}

class _Module {
  const _Module(
    this.title,
    this.icon,
    this.colors, {
    this.count = 0,
    this.unit = 'record',
    this.onTap,
  });

  final String title;
  final IconData icon;
  final List<Color> colors;
  final int? count;
  final String unit;
  final VoidCallback? onTap;
}

class _ModuleTile extends StatelessWidget {
  const _ModuleTile({required this.module, this.onTap});

  final _Module module;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Opacity(
      opacity: onTap == null ? 0.55 : 1,
      child: Material(
        color: colors.surfaceContainer,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: colors.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: module.colors,
                    ),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(module.icon, color: Colors.white),
                ),
                const SizedBox(height: 12),
                Text(
                  module.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${module.count ?? '-'} ${module.unit}${module.count == 1 ? '' : 's'}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
