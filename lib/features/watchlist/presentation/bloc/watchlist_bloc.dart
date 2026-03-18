import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';

part 'watchlist_event.dart';
part 'watchlist_state.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc({required WatchlistRepository repository})
      : _repository = repository,
        super(const WatchlistState()) {
    on<WatchlistStarted>(_onStarted);
    on<WatchlistReordered>(_onReordered);
    on<WatchlistStockRemoved>(_onRemoved);
    on<WatchlistRenamed>(_onRenamed);
  }

  final WatchlistRepository _repository;

  Future<void> _onStarted(WatchlistStarted event, Emitter<WatchlistState> emit) async {
    emit(state.copyWith(status: WatchlistStatus.loading));
    final items = await _repository.fetchWatchlist();
    emit(state.copyWith(status: WatchlistStatus.ready, stocks: items));
  }

  void _onReordered(WatchlistReordered event, Emitter<WatchlistState> emit) {
    final current = List<Stock>.from(state.stocks);
    if (current.isEmpty) return;

    var newIndex = event.newIndex;
    if (event.oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (event.oldIndex < 0 ||
        event.oldIndex >= current.length ||
        newIndex < 0 ||
        newIndex >= current.length) {
      return;
    }

    final item = current.removeAt(event.oldIndex);
    current.insert(newIndex, item);
    emit(state.copyWith(stocks: current));
  }

  void _onRemoved(WatchlistStockRemoved event, Emitter<WatchlistState> emit) {
    emit(state.copyWith(stocks: state.stocks.where((s) => s.id != event.stockId).toList()));
  }

  void _onRenamed(WatchlistRenamed event, Emitter<WatchlistState> emit) {
    emit(state.copyWith(watchlistName: event.name.trim().isEmpty ? state.watchlistName : event.name));
  }
}

