import 'package:flutter/material.dart';

import '../models/bet_models.dart';

class GameBetCard extends StatelessWidget {
  const GameBetCard({
    super.key,
    required this.game,
    required this.selectedOptionIds,
    required this.onOptionTap,
  });

  final GameEvent game;
  final Set<String> selectedOptionIds;
  final void Function(GameEvent game, BetMarket market, BetOption option)
  onOptionTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1A1D24),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF242933),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    game.league,
                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                  ),
                ),
                const Spacer(),
                Text(
                  game.startTime,
                  style: const TextStyle(color: Colors.white38, fontSize: 12),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            child: Column(
              children: [
                _TeamRow(name: game.awayTeam, isAway: true),
                const SizedBox(height: 6),
                _TeamRow(name: game.homeTeam, isAway: false),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ...game.markets.map((market) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    market.title,
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      for (var i = 0; i < market.options.length; i++) ...[
                        if (i > 0) const SizedBox(width: 8),
                        Expanded(
                          child: _OddsCell(
                            option: market.options[i],
                            selected: selectedOptionIds.contains(
                              market.options[i].id,
                            ),
                            onTap: () =>
                                onOptionTap(game, market, market.options[i]),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _TeamRow extends StatelessWidget {
  const _TeamRow({required this.name, required this.isAway});

  final String name;
  final bool isAway;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (!isAway)
          const Padding(
            padding: EdgeInsets.only(right: 8),
            child: Text(
              'vs',
              style: TextStyle(color: Colors.white24, fontSize: 11),
            ),
          ),
        Expanded(
          child: Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 15,
            ),
          ),
        ),
      ],
    );
  }
}

class _OddsCell extends StatelessWidget {
  const _OddsCell({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final BetOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final lineText = option.line.isEmpty
        ? option.label
        : '${option.label} ${option.line}';

    return Material(
      color: selected ? const Color(0xFF53D769) : const Color(0xFF242933),
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
          child: Column(
            children: [
              Text(
                lineText,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: selected ? Colors.black : Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                formatAmericanOdds(option.odds),
                style: TextStyle(
                  color: selected ? Colors.black : const Color(0xFF53D769),
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
