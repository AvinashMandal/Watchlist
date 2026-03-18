import '../entities/stock.dart';

abstract class WatchlistRepository {
  Future<List<Stock>> fetchWatchlist();
}

