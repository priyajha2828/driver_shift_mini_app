import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../bloc/shift/shift_bloc.dart';
import '../../bloc/shift/shift_event.dart';
import '../theme/app_theme.dart';

class StatusCard extends StatelessWidget {
  const StatusCard({super.key, required this.isOnline});

  final bool isOnline;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isOnline ? AppTheme.onlineGreen : AppTheme.surfaceTint,
        borderRadius: BorderRadius.circular(24),
      ),
      child: isOnline ? const _OnlineContent() : const _OfflineContent(),
    );
  }
}

class _OfflineContent extends StatelessWidget {
  const _OfflineContent();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        const CircleAvatar(
          radius: 40,
          backgroundColor: AppTheme.border,
          child: Icon(Icons.power_settings_new,
              size: 40, color: AppTheme.textSecondary),
        ),
        const SizedBox(height: 16),
        Text('Status: Offline',
            style: textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600, color: AppTheme.textPrimary)),
        const SizedBox(height: 8),
        Text('Go online to start receiving ride requests',
            textAlign: TextAlign.center,
            style: textTheme.bodyLarge
                ?.copyWith(color: AppTheme.textPrimary)),
        const SizedBox(height: 16),
        const _SurgeTile(),
      ],
    );
  }
}

class _OnlineContent extends StatelessWidget {
  const _OnlineContent();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 36,
          backgroundColor: Colors.white.withValues(alpha: 0.2),
          child: const Icon(Icons.check_circle_outline,
              size: 40, color: Colors.white),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                const Icon(Icons.circle, size: 10, color: AppTheme.onlineMint),
                const SizedBox(width: 6),
                Text('DUTY ACTIVE',
                    style: textTheme.labelLarge?.copyWith(
                        color: AppTheme.onlineMint, letterSpacing: 1.2)),
              ]),
              const SizedBox(height: 4),
              Text('Status: Online & Ready for Rides',
                  style: textTheme.titleLarge?.copyWith(
                      color: Colors.white, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Searching for nearby rider requests...',
                  style: textTheme.bodyMedium
                      ?.copyWith(color: AppTheme.onlineMint)),
            ],
          ),
        ),
      ],
    );
  }
}

class _SurgeTile extends StatelessWidget {
  const _SurgeTile();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Row(
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.border,
            child: Icon(Icons.local_fire_department_outlined,
                color: AppTheme.textSecondary),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('High demand near Connaught Pl...',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary)),
                Text('Surge multiplier 1.4x active',
                    style: TextStyle(
                        fontSize: 13, color: AppTheme.textSecondary)),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: AppTheme.textSecondary),
        ],
      ),
    );
  }
}

class EarningsCard extends StatelessWidget {
  const EarningsCard({
    super.key,
    required this.isOnline,
    required this.trips,
    required this.earnings,
  });

  final bool isOnline;
  final int trips;
  final int earnings;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final accent = isOnline ? AppTheme.primary : AppTheme.textSecondary;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: isOnline ? 1 : 0.5,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isOnline ? AppTheme.card : AppTheme.surfaceTint,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
              color: isOnline ? AppTheme.card : AppTheme.surfaceTint),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.circle, size: 10, color: accent),
                const SizedBox(width: 8),
                Expanded(
                  child: Text("Today's Earnings",
                      style: textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.textPrimary)),
                ),
                Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: isOnline
                        ? AppTheme.onlineChipBg
                        : AppTheme.pausedChipBg,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isOnline ? 'Shift in Progress' : 'Paused',
                    style: textTheme.labelMedium?.copyWith(
                      color: isOnline
                          ? AppTheme.onlineChipText
                          : AppTheme.pausedChipText,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _StatRow(
              icon: Icons.directions_car_outlined,
              label: 'Trips Completed',
              value: '$trips',
              unit: trips == 1 ? 'trip' : 'trips',
            ),
            const SizedBox(height: 12),
            _StatRow(
              icon: Icons.currency_rupee,
              label: 'Total Earnings',
              value: 'Rs. $earnings',
              large: true,
              valueColor: accent,
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton.icon(
                style: FilledButton.styleFrom(
                  backgroundColor: AppTheme.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: AppTheme.skipBg,
                  disabledForegroundColor: AppTheme.pausedChipText,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: isOnline
                    ? () => context.read<ShiftBloc>().add(const RideCompleted())
                    : null,
                icon: const Icon(Icons.add_circle_outline),
                label: Text(
                    'Simulate Ride Completed (+Rs. ${ShiftBloc.farePerRide})'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  backgroundColor: isOnline ? AppTheme.skipBg : Colors.transparent,
                  foregroundColor: isOnline
                      ? AppTheme.skipText
                      : AppTheme.pausedChipText,
                  disabledForegroundColor: AppTheme.pausedChipText,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: isOnline
                    ? () => context.read<ShiftBloc>().add(const ShiftReset())
                    : null,
                icon: const Icon(Icons.restart_alt),
                label: const Text("Reset Today's Shift"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
    this.unit,
    this.large = false,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final String? unit;
  final bool large;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.infoBanner,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: valueColor ?? AppTheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: textTheme.titleMedium
                    ?.copyWith(color: AppTheme.textPrimary)),
          ),
          Text(
            value,
            style: (large ? textTheme.headlineMedium : textTheme.titleLarge)
                ?.copyWith(
                fontWeight: FontWeight.bold,
                color: valueColor ?? AppTheme.textPrimary),
          ),
          if (unit != null) ...[
            const SizedBox(width: 4),
            Text(unit!,
                style: textTheme.bodyMedium
                    ?.copyWith(color: AppTheme.textSecondary)),
          ],
        ],
      ),
    );
  }
}