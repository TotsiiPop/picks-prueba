import 'package:flutter/material.dart';

import '../../data/mock_games.dart';
import '../../models/bet_models.dart';
import '../../widgets/bet_slip_panel.dart';
import '../../widgets/game_bet_card.dart';

class PrincipalPage extends StatefulWidget {
  const PrincipalPage({
    super.key,
    required this.picks,
    required this.onPicksChanged,
  });

  final List<BetPick> picks;
  final ValueChanged<List<BetPick>> onPicksChanged;

  @override
  State<PrincipalPage> createState() => _PrincipalPageState();
}

class _PrincipalPageState extends State<PrincipalPage> {
  String _selectedSport = sportFilters.first;
  double _stake = 100;

  Set<String> get _selectedIds => widget.picks.map((p) => p.option.id).toSet();

  List<GameEvent> get _filteredGames => mockGames
      .where((game) => game.league == _selectedSport)
      .toList();

  void _togglePick(GameEvent game, BetMarket market, BetOption option) {
    final updated = List<BetPick>.from(widget.picks);
    final existingIndex = updated.indexWhere((p) => p.option.id == option.id);

    if (existingIndex >= 0) {
      updated.removeAt(existingIndex);
    } else {
      updated.removeWhere(
        (p) => p.gameId == game.id && p.marketTitle == market.title,
      );
      updated.add(
        BetPick(
          id: option.id,
          gameId: game.id,
          gameTitle: '${game.awayTeam} @ ${game.homeTeam}',
          marketTitle: market.title,
          option: option,
        ),
      );
    }
    widget.onPicksChanged(updated);
  }

  void _openBetSlip() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BetSlipPanel(
        picks: widget.picks,
        stake: _stake,
        onStakeChanged: (value) => setState(() => _stake = value),
        onRemovePick: (id) {
          widget.onPicksChanged(widget.picks.where((p) => p.id != id).toList());
        },
        onClear: () => widget.onPicksChanged([]),
        onSubmit: () {
          Navigator.pop(context);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Ticket enviado · ${widget.picks.length} selecciones · \$${_stake.toStringAsFixed(0)}',
              ),
              backgroundColor: const Color(0xFF53D769),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final combined = combinedDecimalOdds(widget.picks);

    return Scaffold(
      backgroundColor: const Color(0xFF0E1014),
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Row(
                children: [
                  const Text(
                    'Principal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF242933),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 16,
                          color: Color(0xFF53D769),
                        ),
                        SizedBox(width: 6),
                        Text(
                          '\$1,250.00',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: sportFilters.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final sport = sportFilters[index];
                  final selected = sport == _selectedSport;
                  return FilterChip(
                    label: Text(sport),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedSport = sport),
                    backgroundColor: const Color(0xFF1A1D24),
                    selectedColor: const Color(0xFF53D769),
                    labelStyle: TextStyle(
                      color: selected ? Colors.black : Colors.white70,
                      fontWeight: FontWeight.w600,
                    ),
                    side: BorderSide(
                      color: selected ? Colors.transparent : Colors.white12,
                    ),
                    showCheckmark: false,
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Selecciona tus picks del partido',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.45),
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: _filteredGames.isEmpty
                  ? Center(
                      child: Text(
                        'No hay eventos en $_selectedSport',
                        style: const TextStyle(color: Colors.white38),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.only(top: 4, bottom: 100),
                      itemCount: _filteredGames.length,
                      itemBuilder: (context, index) {
                        final game = _filteredGames[index];
                        return GameBetCard(
                          game: game,
                          selectedOptionIds: _selectedIds,
                          onOptionTap: _togglePick,
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.picks.isEmpty
          ? null
          : BetSlipBar(
              pickCount: widget.picks.length,
              totalOdds: combined,
              onTap: _openBetSlip,
            ),
    );
  }
}
