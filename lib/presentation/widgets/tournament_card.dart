import 'package:flutter/material.dart';
import '../../../domain/entities/tournament_entity.dart';
import '../../core/constants/app_theme.dart';

class TournamentCard extends StatelessWidget {
  final TournamentEntity tournament;
  final bool isJoined;
  final double walletBalance;
  final VoidCallback onJoin;

  const TournamentCard({
    super.key,
    required this.tournament,
    required this.isJoined,
    required this.walletBalance,
    required this.onJoin,
  });

  Color get _gameColor {
    switch (tournament.game.toLowerCase()) {
      case 'bgmi':
        return const Color(0xFFF59E0B);
      case 'valorant':
        return const Color(0xFFFF4655);
      case 'free fire':
        return const Color(0xFF10B981);
      case 'cod mobile':
        return const Color(0xFF6366F1);
      case 'pubg mobile':
        return const Color(0xFFF97316);
      default:
        return AppColors.primary;
    }
  }

  bool get _canJoin =>
      !isJoined && !tournament.isFull && walletBalance >= tournament.entryFee;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isJoined
              ? AppColors.success.withOpacity(0.4)
              : AppColors.cardBorder,
        ),
        boxShadow: [
          if (isJoined)
            BoxShadow(
              color: AppColors.success.withOpacity(0.08),
              blurRadius: 16,
              spreadRadius: 2,
            ),
        ],
      ),
      child: Column(
        children: [
          _buildHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              children: [
                _buildStatsRow(),
                const SizedBox(height: 14),
                _buildSlotBar(),
                const SizedBox(height: 14),
                _buildJoinButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
        gradient: LinearGradient(
          colors: [_gameColor.withOpacity(0.15), Colors.transparent],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: _gameColor.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _gameColor.withOpacity(0.4)),
            ),
            child: Text(
              tournament.game,
              style: TextStyle(
                color: _gameColor,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              tournament.name,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isJoined)
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: AppColors.success.withOpacity(0.4)),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.check_circle_rounded,
                      color: AppColors.success, size: 12),
                  SizedBox(width: 4),
                  Text(
                    'Joined',
                    style: TextStyle(
                      color: AppColors.success,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: [
        _statItem(
          icon: Icons.emoji_events_rounded,
          label: 'Prize Pool',
          value: '₹${_formatAmount(tournament.prizePool)}',
          color: AppColors.accentGold,
        ),
        _divider(),
        _statItem(
          icon: Icons.account_balance_wallet_rounded,
          label: 'Entry Fee',
          value: '₹${tournament.entryFee.toStringAsFixed(0)}',
          color: AppColors.primary,
        ),
        _divider(),
        _statItem(
          icon: Icons.calendar_today_rounded,
          label: 'Starts',
          value: tournament.startDate,
          color: AppColors.textSecondary,
        ),
      ],
    );
  }

  Widget _statItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 12),
              const SizedBox(width: 4),
              Text(
                label,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _divider() => Container(
        width: 1,
        height: 36,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        color: AppColors.cardBorder,
      );

  Widget _buildSlotBar() {
    final filled = tournament.totalSlots - tournament.availableSlots;
    final progress = filled / tournament.totalSlots;
    final slotColor = tournament.isFull
        ? AppColors.error
        : tournament.availableSlots <= 10
            ? AppColors.warning
            : AppColors.success;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Slots: ${tournament.availableSlots}/${tournament.totalSlots} available',
              style: const TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
            Text(
              tournament.isFull ? 'FULL' : '${(progress * 100).toInt()}% filled',
              style: TextStyle(
                color: slotColor,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: AppColors.cardBorder,
            valueColor: AlwaysStoppedAnimation<Color>(slotColor),
            minHeight: 5,
          ),
        ),
      ],
    );
  }

  Widget _buildJoinButton() {
    String label;
    Color bgColor;
    bool enabled;

    if (isJoined) {
      label = '✓ Registered';
      bgColor = AppColors.success.withOpacity(0.15);
      enabled = false;
    } else if (tournament.isFull) {
      label = 'Tournament Full';
      bgColor = AppColors.error.withOpacity(0.15);
      enabled = false;
    } else if (walletBalance < tournament.entryFee) {
      label = 'Insufficient Balance';
      bgColor = AppColors.warning.withOpacity(0.15);
      enabled = false;
    } else {
      label = 'Join for ₹${tournament.entryFee.toStringAsFixed(0)}';
      bgColor = AppColors.primary;
      enabled = true;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: double.infinity,
      height: 44,
      child: enabled
          ? ElevatedButton(
              onPressed: onJoin,
              style: ElevatedButton.styleFrom(
                backgroundColor: bgColor,
                minimumSize: const Size(double.infinity, 44),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            )
          : Container(
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isJoined
                      ? AppColors.success.withOpacity(0.3)
                      : tournament.isFull
                          ? AppColors.error.withOpacity(0.3)
                          : AppColors.warning.withOpacity(0.3),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  color: isJoined
                      ? AppColors.success
                      : tournament.isFull
                          ? AppColors.error
                          : AppColors.warning,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
    );
  }

  String _formatAmount(double amount) {
    if (amount >= 1000) {
      return '${(amount / 1000).toStringAsFixed(0)}K';
    }
    return amount.toStringAsFixed(0);
  }
}
