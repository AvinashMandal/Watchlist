import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist_bloc.dart';
import '../../domain/entities/stock.dart';
import '../widgets/stock_tile.dart';
import 'edit_watchlist_page.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          surfaceTintColor: Colors.transparent,
          titleSpacing: 16,
          title: const _MarketHeader(),
          actions: [
            IconButton(
              tooltip: 'Edit watchlist',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const EditWatchlistPage()),
                );
              },
              icon: const Icon(Icons.edit_outlined),
            ),
            const SizedBox(width: 4),
          ],
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(text: 'Watchlist 1'),
              Tab(text: 'Watchlist 5'),
              Tab(text: 'Watchlist 6'),
            ],
          ),
        ),
        bottomNavigationBar: const _BottomNav(),
        body: SafeArea(
          top: false,
          child: Column(
            children: [
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          hintText: 'Search for instruments',
                          filled: true,
                          fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.tune),
                    label: const Text('Sort by'),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              Expanded(
                child: BlocBuilder<WatchlistBloc, WatchlistState>(
                  builder: (context, state) {
                    if (state.status == WatchlistStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return TabBarView(
                      children: [
                        _StocksList(stocks: state.stocks),
                        _StocksList(stocks: state.stocks),
                        _StocksList(stocks: state.stocks),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StocksList extends StatelessWidget {
  const _StocksList({required this.stocks});

  final List<Stock> stocks;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.only(top: 8),
      itemCount: stocks.length,
      separatorBuilder: (_, __) => Divider(
        height: 1,
        color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.6),
      ),
      itemBuilder: (context, index) {
        return StockTile(stock: stocks[index]);
      },
    );
  }
}

class _MarketHeader extends StatelessWidget {
  const _MarketHeader();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        Expanded(
          child: _IndexCard(
            title: 'SENSEX 18TH SEP',
            venue: 'BSE',
            value: '1,225.55',
            delta: '+144.50 (13.3%)',
            deltaColor: const Color(0xFF188038),
            textStyle: theme.textTheme.labelLarge,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _IndexCard(
            title: 'NIFTY BANK',
            venue: '',
            value: '54,172.15',
            delta: '-14.75 (-0.03%)',
            deltaColor: const Color(0xFFB3261E),
            textStyle: theme.textTheme.labelLarge,
          ),
        ),
      ],
    );
  }
}

class _IndexCard extends StatelessWidget {
  const _IndexCard({
    required this.title,
    required this.venue,
    required this.value,
    required this.delta,
    required this.deltaColor,
    required this.textStyle,
  });

  final String title;
  final String venue;
  final String value;
  final String delta;
  final Color deltaColor;
  final TextStyle? textStyle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: textStyle?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (venue.isNotEmpty) ...[
                const SizedBox(width: 6),
                Text(
                  venue,
                  style: theme.textTheme.labelSmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(value, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 2),
          Text(delta, style: theme.textTheme.labelSmall?.copyWith(color: deltaColor)),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav();

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: 0,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.bookmark_border), label: 'Watchlist'),
        NavigationDestination(icon: Icon(Icons.shopping_bag_outlined), label: 'Orders'),
        NavigationDestination(icon: Icon(Icons.add_chart_outlined), label: 'GTT+'),
        NavigationDestination(icon: Icon(Icons.pie_chart_outline), label: 'Portfolio'),
        NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Funds'),
        NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
      ],
      onDestinationSelected: (_) {},
    );
  }
}

