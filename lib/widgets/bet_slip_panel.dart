import 'package:flutter/material.dart';

import '../models/bet_models.dart';

class BetSlipPanel extends StatelessWidget {
  const BetSlipPanel({
    super.key,
    required this.picks,
    required this.stake,
    required this.onStakeChanged,
    required this.onRemovePick,
    required this.onClear,
    required this.onSubmit,
  });

  final List<BetPick> picks;
  final double stake;
  final ValueChanged<double> onStakeChanged;
  final ValueChanged<String> onRemovePick;
  final VoidCallback onClear;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    final combined = combinedDecimalOdds(picks);
    final payout = stake * combined;

    return DraggableScrollableSheet(
      initialChildSize: 0.55,
      minChildSize: 0.35,
      maxChildSize: 0.9,
      expand: false,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1D24),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            children: [
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
                child: Row(
                  children: [
                    Text(
                      'Ticket · ${picks.length}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: picks.isEmpty ? null : onClear,
                      child: const Text('Limpiar'),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: picks.length,
                  itemBuilder: (context, index) {
                    final pick = picks[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF242933),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pick.displayLine,
                                  style: const TextStyle(
                                    color: Color(0xFF53D769),
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  pick.gameTitle,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                                Text(
                                  pick.marketTitle,
                                  style: const TextStyle(
                                    color: Colors.white38,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                formatAmericanOdds(pick.decimalOdds),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              IconButton(
                                onPressed: () => onRemovePick(pick.id),
                                icon: const Icon(
                                  Icons.close,
                                  size: 18,
                                  color: Colors.white54,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xFF12151B),
                  border: Border(top: BorderSide(color: Colors.white12)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Apuesta',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const Spacer(),
                        SizedBox(
                          width: 110,
                          child: TextFormField(
                            initialValue: stake.toStringAsFixed(0),
                            keyboardType: TextInputType.number,
                            style: const TextStyle(color: Colors.white),
                            decoration: InputDecoration(
                              isDense: true,
                              prefixText: '\$ ',
                              prefixStyle: const TextStyle(color: Colors.white),
                              filled: true,
                              fillColor: const Color(0xFF242933),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onChanged: (value) {
                              final parsed = double.tryParse(value);
                              if (parsed != null && parsed >= 0) {
                                onStakeChanged(parsed);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _SummaryChip(
                          label: 'Cuota',
                          value: combined.toStringAsFixed(2),
                        ),
                        const SizedBox(width: 8),
                        _SummaryChip(
                          label: 'Ganancia',
                          value: '\$${(payout - stake).toStringAsFixed(2)}',
                        ),
                        const SizedBox(width: 8),
                        _SummaryChip(
                          label: 'Pago',
                          value: '\$${payout.toStringAsFixed(2)}',
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: picks.isEmpty || stake <= 0
                            ? null
                            : onSubmit,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF53D769),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text(
                          'Confirmar ticket',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryChip extends StatelessWidget {
  const _SummaryChip({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF242933),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: Colors.white38, fontSize: 11),
            ),
            Text(
              value,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BetSlipBar extends StatelessWidget {
  const BetSlipBar({
    super.key,
    required this.pickCount,
    required this.totalOdds,
    required this.onTap,
  });

  final int pickCount;
  final double totalOdds;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF53D769),
      elevation: 8,
      child: InkWell(
        onTap: onTap,
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$pickCount',
                    style: const TextStyle(
                      color: Color(0xFF53D769),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Text(
                    'Ver ticket',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                Text(
                  totalOdds.toStringAsFixed(2),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const Icon(Icons.keyboard_arrow_up, color: Colors.black),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
