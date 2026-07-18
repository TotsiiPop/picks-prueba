class BetOption {
  const BetOption({
    required this.id,
    required this.label,
    required this.line,
    required this.odds,
  });

  final String id;
  final String label;
  final String line;
  final double odds;
}

class BetMarket {
  const BetMarket({required this.title, required this.options});

  final String title;
  final List<BetOption> options;
}

class GameEvent {
  const GameEvent({
    required this.id,
    required this.league,
    required this.homeTeam,
    required this.awayTeam,
    required this.startTime,
    required this.markets,
  });

  final String id;
  final String league;
  final String homeTeam;
  final String awayTeam;
  final String startTime;
  final List<BetMarket> markets;
}

class BetPick {
  const BetPick({
    required this.id,
    required this.gameId,
    required this.gameTitle,
    required this.marketTitle,
    required this.option,
  });

  final String id;
  final String gameId;
  final String gameTitle;
  final String marketTitle;
  final BetOption option;

  String get displayLine => '${option.label} ${option.line}'.trim();

  double get decimalOdds => option.odds;
}

double combinedDecimalOdds(List<BetPick> picks) {
  if (picks.isEmpty) return 0;
  return picks.fold(1.0, (total, pick) => total * pick.decimalOdds);
}

String formatAmericanOdds(double decimal) {
  if (decimal >= 2) {
    return '+${((decimal - 1) * 100).round()}';
  }
  return '-${(100 / (decimal - 1)).round()}';
}
