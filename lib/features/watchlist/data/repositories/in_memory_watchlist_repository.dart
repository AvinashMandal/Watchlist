import '../../domain/entities/stock.dart';
import '../../domain/repositories/watchlist_repository.dart';

class InMemoryWatchlistRepository implements WatchlistRepository {
  @override
  Future<List<Stock>> fetchWatchlist() async {
    return const [
      Stock(
        id: 'reliance',
        displayName: 'RELIANCE',
        exchange: Exchange.nse,
        segment: Segment.equity,
        lastPrice: 1374.10,
        change: -4.40,
        changePercent: -0.32,
      ),
      Stock(
        id: 'hdfcbank',
        displayName: 'HDFCBANK',
        exchange: Exchange.nse,
        segment: Segment.equity,
        lastPrice: 966.95,
        change: 0.95,
        changePercent: 0.10,
      ),
      Stock(
        id: 'asianpaint',
        displayName: 'ASIANPAINT',
        exchange: Exchange.nse,
        segment: Segment.equity,
        lastPrice: 2537.40,
        change: 6.60,
        changePercent: 0.26,
      ),
      Stock(
        id: 'niftyit',
        displayName: 'NIFTY IT',
        exchange: Exchange.nse,
        segment: Segment.marketIndex,
        lastPrice: 35184.30,
        change: 873.86,
        changePercent: 2.55,
      ),
      Stock(
        id: 'reliance-sep-1880-ce',
        displayName: 'RELIANCE SEP 1880 CE',
        exchange: Exchange.nse,
        segment: Segment.optionMonthly,
        lastPrice: 0.00,
        change: 0.00,
        changePercent: 0.00,
      ),
      Stock(
        id: 'reliance-sep-1370-pe',
        displayName: 'RELIANCE SEP 1370 PE',
        exchange: Exchange.nse,
        segment: Segment.optionMonthly,
        lastPrice: 19.20,
        change: 1.00,
        changePercent: 5.49,
      ),
      Stock(
        id: 'mrf-nse',
        displayName: 'MRF',
        exchange: Exchange.nse,
        segment: Segment.equity,
        lastPrice: 147625.00,
        change: 550.00,
        changePercent: 0.37,
      ),
      Stock(
        id: 'mrf-bse',
        displayName: 'MRF',
        exchange: Exchange.bse,
        segment: Segment.equity,
        lastPrice: 147439.45,
        change: 463.00,
        changePercent: 0.32,
      ),
    ];
  }
}

