part of 'watchlist_bloc.dart';

abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class WatchlistStarted extends WatchlistEvent {
  const WatchlistStarted();
}

class WatchlistReordered extends WatchlistEvent {
  const WatchlistReordered({required this.oldIndex, required this.newIndex});

  final int oldIndex;
  final int newIndex;

  @override
  List<Object?> get props => [oldIndex, newIndex];
}

class WatchlistStockRemoved extends WatchlistEvent {
  const WatchlistStockRemoved({required this.stockId});

  final String stockId;

  @override
  List<Object?> get props => [stockId];
}

class WatchlistRenamed extends WatchlistEvent {
  const WatchlistRenamed({required this.name});

  final String name;

  @override
  List<Object?> get props => [name];
}

