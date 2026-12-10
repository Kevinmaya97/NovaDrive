import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';

import '../theme/nova_theme.dart';
import 'nova_widgets.dart';
import 'record_sheet.dart';

class NovaShell extends StatelessWidget {
  const NovaShell({super.key, required this.child});
  final Widget child;
  static const paths = ['/', '/finance', '/shifts', '/vehicle', '/more'];
  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;
    final selected = paths.indexOf(location).clamp(0, 4);
    return Scaffold(
      body: child,
      bottomNavigationBar: NovaBottomNavigation(
        selected: selected,
        onSelect: (index) => context.go(paths[index]),
      ),
    );
  }
}

class NovaBottomNavigation extends StatelessWidget {
  const NovaBottomNavigation({
    super.key,
    required this.selected,
    required this.onSelect,
  });
  final int selected;
  final ValueChanged<int> onSelect;
  static const labels = ['Inicio', 'Finanzas', 'Jornadas', 'Vehículo', 'Más'];
  static const icons = [
    Icons.home_outlined,
    Icons.bar_chart_outlined,
    Icons.calendar_month_outlined,
    Icons.directions_car_outlined,
    Icons.grid_view_outlined,
  ];
  @override
  Widget build(BuildContext context) => Stack(
    clipBehavior: Clip.none,
    alignment: Alignment.topCenter,
    children: [
      Container(
        margin: const EdgeInsets.only(top: 25),
        padding: EdgeInsets.only(
          top: 12,
          bottom: MediaQuery.paddingOf(context).bottom + 5,
        ),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF112337), Color(0xFF091522)],
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
          border: Border(top: BorderSide(color: NovaColors.border)),
        ),
        child: Row(
          children: List.generate(5, (index) {
            final active = index == selected;
            return Expanded(
              child: InkWell(
                onTap: () => onSelect(index),
                borderRadius: BorderRadius.circular(20),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  height: index == 2 ? 76 : 64,
                  margin: const EdgeInsets.symmetric(horizontal: 2),
                  padding: EdgeInsets.only(top: index == 2 ? 25 : 7),
                  decoration: BoxDecoration(
                    color: active
                        ? NovaColors.emeraldDark.withValues(alpha: .22)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        icons[index],
                        size: 24,
                        color: active
                            ? NovaColors.bright
                            : NovaColors.textSecondary,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        labels[index],
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: active
                              ? FontWeight.w700
                              : FontWeight.w500,
                          color: active
                              ? NovaColors.bright
                              : NovaColors.textSecondary,
                        ),
                        maxLines: 1,
                        softWrap: false,
                        overflow: TextOverflow.fade,
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
      Positioned(
        top: 0,
        child: NovaFloatingActionButton(
          onPressed: () => showQuickActions(context),
        ),
      ),
    ],
  );
}

class NovaFloatingActionButton extends StatelessWidget {
  const NovaFloatingActionButton({super.key, required this.onPressed});
  final VoidCallback onPressed;
  @override
  Widget build(BuildContext context) => Material(
    color: Colors.transparent,
    elevation: 9,
    shadowColor: NovaColors.emeraldDark,
    shape: const CircleBorder(),
    child: InkWell(
      customBorder: const CircleBorder(),
      onTap: onPressed,
      child: Ink(
        width: 58,
        height: 58,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: NovaTheme.actionGradient,
        ),
        child: const Icon(Icons.add, size: 31, color: NovaColors.background),
      ),
    ),
  );
}

void showQuickActions(BuildContext context) => NovaBottomSheet.show<void>(
  context,
  title: 'Registrar actividad',
  child: Column(
    children: [
      _action(
        context,
        Icons.directions_car_outlined,
        'Registrar carrera',
        NovaColors.emerald,
        RecordType.ride,
      ),
      _action(
        context,
        Icons.receipt_long_outlined,
        'Registrar gasto',
        NovaColors.cyan,
        RecordType.expense,
      ),
      _action(
        context,
        Icons.local_gas_station_outlined,
        'Registrar combustible',
        NovaColors.purple,
        RecordType.fuel,
      ),
      _action(
        context,
        Icons.build_outlined,
        'Registrar mantenimiento',
        NovaColors.warning,
        RecordType.maintenance,
      ),
    ],
  ),
);

Widget _action(
  BuildContext context,
  IconData icon,
  String title,
  Color color,
  RecordType type,
) => Padding(
  padding: const EdgeInsets.only(bottom: 10),
  child: NovaCard(
    onTap: () {
      Navigator.of(context).pop();
      showRecordSheet(context, type);
    },
    child: Row(
      children: [
        NovaIconSurface(icon: icon, color: color),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        const Icon(Icons.chevron_right, color: NovaColors.textSecondary),
      ],
    ),
  ),
);
