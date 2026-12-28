import 'package:material_ui/material_ui.dart';

class AdminBottomNavigation extends StatelessWidget {
  const AdminBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (Icons.dashboard_outlined, 'Dashboard'),
    (Icons.people_alt_outlined, 'Users'),
    (Icons.assignment_outlined, 'Reports'),
    (Icons.description_outlined, 'Generate'),
  ];

  @override
  Widget build(BuildContext context) {
    const brand = Color(0xFF94151D);
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE7E2DF))),
      ),
      padding: const EdgeInsets.fromLTRB(8, 7, 8, 9),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(_items.length, (index) {
            final active = selectedIndex == index;
            final item = _items[index];
            return Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () => onSelected(index),
                child: Container(
                  height: 48,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: active ? const Color(0xFFF8E6E7) : Colors.transparent,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(item.$1,
                          size: 21,
                          color: active ? brand : const Color(0xFF594E4E)),
                      const SizedBox(height: 2),
                      Text(
                        item.$2,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight:
                              active ? FontWeight.w700 : FontWeight.w500,
                          color: active ? brand : const Color(0xFF594E4E),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
