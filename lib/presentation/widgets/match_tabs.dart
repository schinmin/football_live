import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class MatchTabs extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onTabSelected;
  final int liveCount;
  final int todayCount;
  final int tomorrowCount;

  const MatchTabs({
    Key? key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.liveCount,
    required this.todayCount,
    required this.tomorrowCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _buildTab(
            index: 0,
            label: 'LIVE',
            count: liveCount,
            color: AppTheme.liveColor,
          ),
          _buildTab(
            index: 1,
            label: 'TODAY',
            count: todayCount,
          ),
          _buildTab(
            index: 2,
            label: 'TOMORROW',
            count: tomorrowCount,
          ),
        ],
      ),
    );
  }

  Widget _buildTab({
    required int index,
    required String label,
    required int count,
    Color? color,
  }) {
    final isSelected = selectedIndex == index;
    
    return Expanded(
      child: GestureDetector(
        onTap: () => onTabSelected(index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? (color ?? AppTheme.primaryColor).withOpacity(0.2)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? (color ?? AppTheme.primaryColor)
                      : Colors.white60,
                  fontSize: 14,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: (color ?? AppTheme.primaryColor).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  count.toString(),
                  style: TextStyle(
                    color: color ?? AppTheme.primaryColor,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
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