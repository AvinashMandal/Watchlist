part of 'watchlist_bloc.dart';

enum WatchlistStatus { initial, loading, ready }

class WatchlistState extends Equatable {
  const WatchlistState({
    this.status = WatchlistStatus.initial,
    this.watchlistName = 'Watchlist 1',
    this.stocks = const [],
  });

  final WatchlistStatus status;
  final String watchlistName;
  final List<Stock> stocks;

  WatchlistState copyWith({
    WatchlistStatus? status,
    String? watchlistName,
    List<Stock>? stocks,
  }) {
    return WatchlistState(
      status: status ?? this.status,
      watchlistName: watchlistName ?? this.watchlistName,
      stocks: stocks ?? this.stocks,
    );
  }

  @override
  List<Object?> get props => [status, watchlistName, stocks];
}

