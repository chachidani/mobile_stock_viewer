import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/stock_bloc.dart';
import '../blocs/stock_event.dart';
import '../blocs/stock_state.dart';

class SortOptions extends StatelessWidget {
  const SortOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockBloc, StockState>(
      builder: (context, state) {
        if (state is! StockLoaded) return const SizedBox.shrink();

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sort Options',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  // Sort by Price
                  Expanded(
                    child: _SortButton(
                      label: 'By Price',
                      isActive: state.sortBy == 'Price',
                      isAscending: state.ascending,
                      onPressed: () {
                        final newAscending = state.sortBy == 'Price'
                            ? !state.ascending
                            : true;
                        context.read<StockBloc>().add(
                          SortStocksByPrice(ascending: newAscending),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Sort by Change %
                  Expanded(
                    child: _SortButton(
                      label: 'By Change %',
                      isActive: state.sortBy == 'Change %',
                      isAscending: state.ascending,
                      onPressed: () {
                        final newAscending = state.sortBy == 'Change %'
                            ? !state.ascending
                            : true;
                        context.read<StockBloc>().add(
                          SortStocksByChangePercent(ascending: newAscending),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Reset button
                  SizedBox(
                    height: 40,
                    child: OutlinedButton(
                      onPressed: state.sortBy != null
                          ? () => context.read<StockBloc>().add(ResetSort())
                          : null,
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                      ),
                      child: const Text('Reset'),
                    ),
                  ),
                ],
              ),
              if (state.sortBy != null) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      state.ascending
                          ? Icons.arrow_upward
                          : Icons.arrow_downward,
                      size: 16,
                      color: Colors.grey[600],
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Sorted by ${state.sortBy} (${state.ascending ? 'Low to High' : 'High to Low'})',
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SortButton extends StatelessWidget {
  final String label;
  final bool isActive;
  final bool isAscending;
  final VoidCallback onPressed;

  const _SortButton({
    required this.label,
    required this.isActive,
    required this.isAscending,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: isActive ? Theme.of(context).primaryColor : null,
          foregroundColor: isActive ? Colors.white : null,
          elevation: isActive ? 2 : 1,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(label),
            if (isActive) ...[
              const SizedBox(width: 4),
              Icon(
                isAscending ? Icons.arrow_upward : Icons.arrow_downward,
                size: 16,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
