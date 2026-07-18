import '../models/bet_models.dart';

const _nba = 'NBA';
const _nfl = 'NFL';
const _mlb = 'MLB';
const _soccer = 'Liga MX';

final List<String> sportFilters = [_nba, _nfl, _mlb, _soccer];

final List<GameEvent> mockGames = [
  GameEvent(
    id: 'g1',
    league: _nba,
    homeTeam: 'Lakers',
    awayTeam: 'Celtics',
    startTime: 'Hoy · 7:30 PM',
    markets: [
      BetMarket(
        title: 'Spread',
        options: [
          BetOption(id: 'g1-sp-h', label: 'LAL', line: '-3.5', odds: 1.91),
          BetOption(id: 'g1-sp-a', label: 'BOS', line: '+3.5', odds: 1.91),
        ],
      ),
      BetMarket(
        title: 'Moneyline',
        options: [
          BetOption(id: 'g1-ml-h', label: 'LAL', line: '', odds: 1.74),
          BetOption(id: 'g1-ml-a', label: 'BOS', line: '', odds: 2.10),
        ],
      ),
      BetMarket(
        title: 'Total',
        options: [
          BetOption(id: 'g1-t-o', label: 'O', line: '224.5', odds: 1.87),
          BetOption(id: 'g1-t-u', label: 'U', line: '224.5', odds: 1.95),
        ],
      ),
    ],
  ),
  GameEvent(
    id: 'g2',
    league: _nba,
    homeTeam: 'Warriors',
    awayTeam: 'Suns',
    startTime: 'Hoy · 9:00 PM',
    markets: [
      BetMarket(
        title: 'Spread',
        options: [
          BetOption(id: 'g2-sp-h', label: 'GSW', line: '-1.5', odds: 1.93),
          BetOption(id: 'g2-sp-a', label: 'PHX', line: '+1.5', odds: 1.89),
        ],
      ),
      BetMarket(
        title: 'Moneyline',
        options: [
          BetOption(id: 'g2-ml-h', label: 'GSW', line: '', odds: 1.82),
          BetOption(id: 'g2-ml-a', label: 'PHX', line: '', odds: 2.02),
        ],
      ),
      BetMarket(
        title: 'Total',
        options: [
          BetOption(id: 'g2-t-o', label: 'O', line: '231.5', odds: 1.90),
          BetOption(id: 'g2-t-u', label: 'U', line: '231.5', odds: 1.92),
        ],
      ),
    ],
  ),
  GameEvent(
    id: 'g3',
    league: _nfl,
    homeTeam: 'Chiefs',
    awayTeam: 'Bills',
    startTime: 'Dom · 3:25 PM',
    markets: [
      BetMarket(
        title: 'Spread',
        options: [
          BetOption(id: 'g3-sp-h', label: 'KC', line: '-2.5', odds: 1.91),
          BetOption(id: 'g3-sp-a', label: 'BUF', line: '+2.5', odds: 1.91),
        ],
      ),
      BetMarket(
        title: 'Moneyline',
        options: [
          BetOption(id: 'g3-ml-h', label: 'KC', line: '', odds: 1.68),
          BetOption(id: 'g3-ml-a', label: 'BUF', line: '', odds: 2.25),
        ],
      ),
      BetMarket(
        title: 'Total',
        options: [
          BetOption(id: 'g3-t-o', label: 'O', line: '48.5', odds: 1.88),
          BetOption(id: 'g3-t-u', label: 'U', line: '48.5', odds: 1.94),
        ],
      ),
    ],
  ),
  GameEvent(
    id: 'g4',
    league: _soccer,
    homeTeam: 'América',
    awayTeam: 'Chivas',
    startTime: 'Sáb · 8:00 PM',
    markets: [
      BetMarket(
        title: 'Moneyline',
        options: [
          BetOption(id: 'g4-ml-h', label: 'AME', line: '', odds: 2.05),
          BetOption(id: 'g4-ml-d', label: 'Empate', line: '', odds: 3.20),
          BetOption(id: 'g4-ml-a', label: 'CHI', line: '', odds: 3.45),
        ],
      ),
      BetMarket(
        title: 'Total',
        options: [
          BetOption(id: 'g4-t-o', label: 'O', line: '2.5', odds: 1.85),
          BetOption(id: 'g4-t-u', label: 'U', line: '2.5', odds: 1.98),
        ],
      ),
    ],
  ),
];
