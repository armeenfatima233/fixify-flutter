import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_button.dart';

const double _maxContentWidth = 480;

const double _gridSpacing = 32;
const double _gridLineOpacity = 0.25;

const double _markerIconSize = 32;
const double _markerImageIconSize = 20;
const double _markerLabelSpacing = 6;
const double _markerPillRadius = 12;

const double _overlayRadius = 28;
const double _overlayShadowOpacity = 0.15;

/// Describes where a marker sits on the map and how it looks, so wiring in
/// real coordinates later is a single, obvious change point.
class _MarkerSpec {
  const _MarkerSpec({
    required this.icon,
    required this.color,
    required this.label,
    required this.alignment,
    this.showImagePlaceholder = false,
  });

  final IconData icon;
  final Color color;
  final String label;
  final Alignment alignment;
  final bool showImagePlaceholder;
}

const _youMarker = _MarkerSpec(
  icon: Icons.circle,
  color: LabourColors.primaryTeal,
  label: 'You',
  alignment: Alignment(-0.5, -0.5),
);

const _taskMarker = _MarkerSpec(
  icon: Icons.location_on,
  color: LabourColors.dangerRed,
  label: 'Task',
  alignment: Alignment(0.1, 0.3),
  showImagePlaceholder: true,
);

class LabourMapScreen extends StatelessWidget {
  const LabourMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LabourColors.white,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _maxContentWidth),
            child: SizedBox.expand(
              child: Stack(
                children: [
                  const Positioned.fill(child: _MapPlaceholder()),
                  Positioned(left: 0, right: 0, bottom: 0, child: _DistanceOverlayCard()),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The entire map visual, isolated behind one widget. When real map
/// integration (e.g. google_maps_flutter) is added, only this widget needs
/// to be replaced — it takes no external map data today.
class _MapPlaceholder extends StatelessWidget {
  const _MapPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [LabourColors.tealPale, LabourColors.border],
        ),
      ),
      child: Stack(
        children: [
          const Positioned.fill(child: CustomPaint(painter: _MapGridPainter())),
          Align(alignment: _youMarker.alignment, child: const _MapMarker(spec: _youMarker)),
          Align(alignment: _taskMarker.alignment, child: const _MapMarker(spec: _taskMarker)),
        ],
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  const _MapGridPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = LabourColors.textLightGray.withValues(alpha: _gridLineOpacity)
      ..strokeWidth = 1;

    for (var x = 0.0; x < size.width; x += _gridSpacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (var y = 0.0; y < size.height; y += _gridSpacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _MapGridPainter oldDelegate) => false;
}

class _MapMarker extends StatelessWidget {
  const _MapMarker({required this.spec});

  final _MarkerSpec spec;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (spec.showImagePlaceholder) ...[
          Icon(Icons.image_rounded, size: _markerImageIconSize, color: LabourColors.textGray),
          const SizedBox(height: 4),
        ],
        Icon(spec.icon, size: _markerIconSize, color: spec.color),
        const SizedBox(height: _markerLabelSpacing),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: LabourColors.textDark,
            borderRadius: BorderRadius.circular(_markerPillRadius),
          ),
          child: Text(spec.label, style: LabourTextStyles.label.copyWith(color: LabourColors.white)),
        ),
      ],
    );
  }
}

class _DistanceOverlayCard extends StatelessWidget {
  const _DistanceOverlayCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
      decoration: BoxDecoration(
        color: LabourColors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(_overlayRadius)),
        boxShadow: [
          BoxShadow(
            color: LabourColors.textDark.withValues(alpha: _overlayShadowOpacity),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('2.4 km away', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
          const SizedBox(height: 16),
          LabourButton(
            label: 'Start Navigation',
            fullWidth: true,
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.labourUpdateStatus),
          ),
        ],
      ),
    );
  }
}
