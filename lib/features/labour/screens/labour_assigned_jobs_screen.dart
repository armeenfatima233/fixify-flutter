import 'package:flutter/material.dart';

import '../../../core/routing.dart';
import '../theme/labour_colors.dart';
import '../theme/labour_text_styles.dart';
import '../widgets/labour_card.dart';

class LabourAssignedJobsScreen extends StatelessWidget {
  const LabourAssignedJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('My Jobs Today', style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark)),
                        const SizedBox(height: 4),
                        Text(
                          'Ali Raza · ${_formatDate(DateTime.now())}',
                          style: LabourTextStyles.body.copyWith(color: LabourColors.textGray),
                        ),
                      ],
                    ),
                  ),
                  const _ProfileButton(),
                ],
              ),
              const SizedBox(height: 24),
              Text(
                '${_dummyJobs.length} jobs assigned',
                style: LabourTextStyles.heading.copyWith(color: LabourColors.textDark),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.separated(
                  itemCount: _dummyJobs.length,
                  separatorBuilder: (context, index) => const SizedBox(height: 14),
                  itemBuilder: (context, index) => _JobCard(job: _dummyJobs[index]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProfileButton extends StatelessWidget {
  const _ProfileButton();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.labourProfile),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(color: LabourColors.tealLight, borderRadius: BorderRadius.circular(14)),
        child: Icon(Icons.person_rounded, size: 20, color: LabourColors.primaryTeal),
      ),
    );
  }
}

String _formatDate(DateTime date) {
  const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  const months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return '${weekdays[date.weekday - 1]}, ${date.day} ${months[date.month - 1]}';
}

class _Job {
  const _Job({
    required this.category,
    required this.icon,
    required this.location,
    required this.status,
    required this.statusColor,
    required this.statusBg,
  });

  final String category;
  final IconData icon;
  final String location;
  final String status;
  final Color statusColor;
  final Color statusBg;
}

const _dummyJobs = [
  _Job(
    category: 'Water Supply',
    icon: Icons.water_drop_rounded,
    location: 'Block A, Unit A-12',
    status: 'Pending',
    statusColor: LabourColors.statusPendingText,
    statusBg: LabourColors.statusPendingBg,
  ),
  _Job(
    category: 'Electrical',
    icon: Icons.bolt_rounded,
    location: 'Block C, Unit C-04',
    status: 'In Progress',
    statusColor: LabourColors.statusInProgressText,
    statusBg: LabourColors.statusInProgressBg,
  ),
  _Job(
    category: 'Garbage Collection',
    icon: Icons.delete_rounded,
    location: 'Block B, Unit B-07',
    status: 'Done',
    statusColor: LabourColors.statusCompletedText,
    statusBg: LabourColors.statusCompletedBg,
  ),
];

class _JobCard extends StatelessWidget {
  const _JobCard({required this.job});

  final _Job job;

  @override
  Widget build(BuildContext context) {
    return LabourCard(
      onTap: () => Navigator.of(context).pushNamed(AppRoutes.labourTaskDetail),
      child: Row(
        children: [
          Container(
            width: 64,
            height: 64,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: LabourColors.tealLight, borderRadius: BorderRadius.circular(20)),
            child: Icon(job.icon, size: 34, color: LabourColors.primaryTeal),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.category,
                  style: LabourTextStyles.subheading.copyWith(fontWeight: FontWeight.bold, color: LabourColors.textDark),
                ),
                const SizedBox(height: 6),
                Text(job.location, style: LabourTextStyles.body.copyWith(color: LabourColors.textGray)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(color: job.statusBg, borderRadius: BorderRadius.circular(12)),
            child: Text(job.status, style: LabourTextStyles.label.copyWith(color: job.statusColor)),
          ),
        ],
      ),
    );
  }
}
