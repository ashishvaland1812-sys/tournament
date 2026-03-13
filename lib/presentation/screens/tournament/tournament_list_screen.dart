import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_routes.dart';
import '../../../core/constants/app_theme.dart';
import '../../providers/auth_provider.dart';
import '../../providers/tournament_provider.dart';
import '../../widgets/tournament_card.dart';
import '../../widgets/wallet_chip.dart';
import '../../widgets/shimmer_card.dart';

class TournamentListScreen extends StatefulWidget {
  const TournamentListScreen({super.key});

  @override
  State<TournamentListScreen> createState() => _TournamentListScreenState();
}

class _TournamentListScreenState extends State<TournamentListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TournamentProvider>().loadTournaments();
    });
  }

  Future<void> _onRefresh() async {
    await context.read<TournamentProvider>().loadTournaments();
  }

  void _showActionSnackbar(String message, bool isSuccess) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle_outline : Icons.error_outline,
              color: Colors.white,
              size: 18,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontSize: 13),
              ),
            ),
          ],
        ),
        backgroundColor: isSuccess ? AppColors.success : AppColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Logout',
            style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('Are you sure you want to logout?',
            style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel',
                style: TextStyle(color: AppColors.textSecondary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Logout',
                style: TextStyle(color: AppColors.error)),
          ),
        ],
      ),
    );

    if (confirm == true && context.mounted) {
      await context.read<AuthProvider>().logout();
      if (context.mounted) {
        Navigator.pushReplacementNamed(context, AppRoutes.login);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer2<AuthProvider, TournamentProvider>(
        builder: (context, auth, tournament, _) {
         if (tournament.actionMessage != null) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _showActionSnackbar(
                  tournament.actionMessage!, tournament.isActionSuccess);
              tournament.clearActionMessage();
            });
          }

          return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverAppBar(
                floating: true,
                snap: true,
                backgroundColor: AppColors.background,
                expandedHeight: 130,
                flexibleSpace: FlexibleSpaceBar(
                  background: _buildHeader(auth, tournament),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.leaderboard_rounded,
                        color: AppColors.primary),
                    onPressed: () =>
                        Navigator.pushNamed(context, AppRoutes.leaderboard),
                    tooltip: 'Leaderboard',
                  ),
                  IconButton(
                    icon: const Icon(Icons.logout_rounded,
                        color: AppColors.error),
                    onPressed: () => _confirmLogout(context),
                    tooltip: 'Logout',
                  ),
                  const SizedBox(width: 4),
                ],
              ),
            ],
            body: _buildBody(tournament),
          );
        },
      ),
    );
  }

  Widget _buildHeader(AuthProvider auth, TournamentProvider tournament) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 50, 20, 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${auth.user?.firstName ?? 'Player'} 👋',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Tournaments',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 24,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  auth.user?.email ?? '',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          WalletChip(balance: tournament.walletBalance),
        ],
      ),
    );
  }

  Widget _buildBody(TournamentProvider provider) {
    switch (provider.status) {
      case TournamentStatus.loading:
      case TournamentStatus.initial:
        return _buildShimmer();
      case TournamentStatus.error:
        return _buildError(provider);
      case TournamentStatus.loaded:
        return _buildList(provider);
    }
  }

  Widget _buildShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      itemCount: 4,
      itemBuilder: (_, __) => const ShimmerCard(),
    );
  }

  Widget _buildError(TournamentProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_rounded,
                color: AppColors.error, size: 56),
            const SizedBox(height: 16),
            Text(
              provider.errorMessage ?? 'Something went wrong',
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: provider.loadTournaments,
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(TournamentProvider provider) {
    if (provider.tournaments.isEmpty) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sports_esports_rounded,
                color: AppColors.textSecondary, size: 56),
            SizedBox(height: 16),
            Text(
              'No tournaments available',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _onRefresh,
      color: AppColors.primary,
      backgroundColor: AppColors.surface,
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: provider.tournaments.length,
        itemBuilder: (context, index) {
          final tournament = provider.tournaments[index];
          return TournamentCard(
            tournament: tournament,
            isJoined: provider.isJoined(tournament.id),
            walletBalance: provider.walletBalance,
            onJoin: () => provider.joinTournament(tournament),
          );
        },
      ),
    );
  }
}
