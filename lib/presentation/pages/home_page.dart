import 'package:flutter/material.dart';
import 'package:football_live/core/theme/app_theme.dart';
import 'package:football_live/domain/entities/match_entities.dart';
import 'package:football_live/presentation/widgets/error_widget.dart';
import 'package:provider/provider.dart';
import '../providers/match_provider.dart';
import '../widgets/match_card.dart';
import '../widgets/loading_widget.dart';
import '../widgets/match_tabs.dart';
import 'stream_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<MatchProvider>().loadMatches();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Live Football'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => context.read<MatchProvider>().loadMatches(),
          ),
        ],
      ),
      body: Consumer<MatchProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const LoadingWidget();
          }

          if (provider.errorMessage != null) {
            return CusErrorWidget(
              message: provider.errorMessage!,
              onRetry: provider.loadMatches,
            );
          }

          return Column(
            children: [
              const SizedBox(height: 16),
              MatchTabs(
                selectedIndex: provider.selectedTabIndex,
                onTabSelected: (index) => provider.selectedTabIndex = index,
                liveCount: provider.liveMatches.length,
                todayCount: provider.todayMatches.length,
                tomorrowCount: provider.tomorrowMatches.length,
              ),
              const SizedBox(height: 16),
              Expanded(
                child: _buildMatchList(provider),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildMatchList(MatchProvider provider) {
    List<MatchEntity> matches;
    
    switch (provider.selectedTabIndex) {
      case 0:
        matches = provider.liveMatches;
        break;
      case 1:
        matches = provider.todayMatches;
        break;
      case 2:
        matches = provider.tomorrowMatches;
        break;
      default:
        matches = [];
    }

    if (matches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.sports_soccer,
              size: 64,
              color: Colors.white.withOpacity(0.2),
            ),
            const SizedBox(height: 16),
            Text(
              'No matches found',
              style: TextStyle(
                color: Colors.white.withOpacity(0.5),
                fontSize: 18,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (context, index) {
        final match = matches[index];
        return MatchCard(
          match: match,
          onTap: () {
            if (match.servers.isNotEmpty) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => StreamPage(match: match),
                ),
              );
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('No streams available for this match'),
                  backgroundColor: AppTheme.errorColor,
                ),
              );
            }
          },
        );
      },
    );
  }
}