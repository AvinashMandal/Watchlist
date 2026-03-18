import 'package:equatable/equatable.dart';

enum Exchange { nse, bse }

enum Segment { equity, marketIndex, optionMonthly }

class Stock extends Equatable {
  const Stock({
    required this.id,
    required this.displayName,
    required this.exchange,
    required this.segment,
    required this.lastPrice,
    required this.change,
    required this.changePercent,
  });

  final String id;
  final String displayName;
  final Exchange exchange;
  final Segment segment;
  final double lastPrice;
  final double change;
  final double changePercent;

  bool get isUp => change > 0;

  String get exchangeLabel => exchange == Exchange.nse ? 'NSE' : 'BSE';

  String get segmentLabel {
    switch (segment) {
      case Segment.equity:
        return 'EQ';
      case Segment.marketIndex:
        return 'IDX';
      case Segment.optionMonthly:
        return 'Monthly';
    }
  }

  @override
  List<Object?> get props => [
        id,
        displayName,
        exchange,
        segment,
        lastPrice,
        change,
        changePercent,
      ];
}

