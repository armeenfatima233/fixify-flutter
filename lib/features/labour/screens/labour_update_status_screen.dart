import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';

const double _maxContentWidth = 480;

const double _cardPadding = 16;
const double _cardRadius = 16;
const double _cardBorderWidth = 1.5;
const double _cardSpacing = 12;

const double _iconTileSize = 48;
const double _iconTileRadius = 14;
const double _iconSize = 22;
const double _selectedIconSize = 16;

/// One stage in a job's lifecycle. Adding, removing, or reordering a stage
/// is a one-line change here rather than a structural edit to the screen.
enum _JobStatus {
  onMyWay(
    label: 'On My Way',
    icon: Icons.local_shipping_outlined,
    bg: LabourColors.statusInProgressBg,
    text: LabourColors.statusInProgressText,
  ),
  startedWork(
    label: 'Started Work',
    icon: Icons.build_outlined,
    bg: LabourColors.statusPendingBg,
    text: LabourColors.statusPendingText,
  ),
  completed(
    label: 'Completed',
    icon: Icons.check_circle_outline,
    bg: LabourColors.statusCompletedBg,
    text: LabourColors.statusCompletedText,
  );

  const _JobStatus({required this.label, required this.icon, required this.bg, required this.text});

  final String label;
  final IconData icon;
  final Color bg;
  final Color text;
}

/// The one place a future developer wires this up to real complaint status data.
const _JobStatus _currentStatus = _JobStatus.onMyWay;

class LabourUpdateStatusScreen extends StatelessWidget {
  const LabourUpdateStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Update Status', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
                  const SizedBox(height: 8),
                  Text(
                    'Leaking Pipe — Block C, House 14',
                    style: LabourTextStyles.body.copyWith(color: LabourColors.textGray),
                  ),
                  const SizedBox(height: 24),
                  for (final status in _JobStatus.values) ...[
                    _StatusOptionCard(status: status, selected: status == _currentStatus),
                    if (status != _JobStatus.values.last) const SizedBox(height: _cardSpacing),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusOptionCard extends StatelessWidget {
  const _StatusOptionCard({required this.status, required this.selected});

  final _JobStatus status;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).popUntil((route) => route.settings.name == AppRoutes.labourHome),
      borderRadius: BorderRadius.circular(_cardRadius),
      child: Container(
        padding: const EdgeInsets.all(_cardPadding),
        decoration: BoxDecoration(
          color: status.bg,
          borderRadius: BorderRadius.circular(_cardRadius),
          border: Border.all(color: status.text, width: _cardBorderWidth),
        ),
        child: Row(
          children: [
            Container(
              width: _iconTileSize,
              height: _iconTileSize,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: LabourColors.white,
                borderRadius: BorderRadius.circular(_iconTileRadius),
              ),
              child: Icon(status.icon, size: _iconSize, color: status.text),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                status.label,
                style: LabourTextStyles.subheading.copyWith(fontWeight: FontWeight.bold, color: LabourColors.textDark),
              ),
            ),
            if (selected)
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle, size: _selectedIconSize, color: status.text),
                  const SizedBox(width: 4),
                  Text('Selected', style: LabourTextStyles.label.copyWith(color: status.text, fontWeight: FontWeight.w600)),
                ],
              )
            else
              Text('Tap to update', style: LabourTextStyles.label.copyWith(color: LabourColors.textGray)),
          ],
        ),
      ),
    );
  }
}
