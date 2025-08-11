import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/stock.dart';
import '../services/mock_stock_service.dart';
import 'stock_event.dart';
import 'stock_state.dart';

class StockBloc extends Bloc<StockEvent, StockState> {
  StockBloc() : super(StockInitial()) {
    on<LoadStocks>(_onLoadStocks);
    on<SortStocksByPrice>(_onSortStocksByPrice);
    on<SortStocksByChangePercent>(_onSortStocksByChangePercent);
    on<ResetSort>(_onResetSort);
  }

  void _onLoadStocks(LoadStocks event, Emitter<StockState> emit) async {
    emit(StockLoading());
    try {
      final stocks = MockStockService.getMockStocks();
      emit(StockLoaded(stocks: stocks));
    } catch (e) {
      emit(StockError('Failed to load stocks: $e'));
    }
  }

  void _onSortStocksByPrice(SortStocksByPrice event, Emitter<StockState> emit) {
    if (state is StockLoaded) {
      final currentState = state as StockLoaded;
      final sortedStocks = List<Stock>.from(currentState.stocks);

      if (event.ascending) {
        sortedStocks.sort((a, b) => a.price.compareTo(b.price));
      } else {
        sortedStocks.sort((a, b) => b.price.compareTo(a.price));
      }

      emit(
        currentState.copyWith(
          stocks: sortedStocks,
          sortBy: 'Price',
          ascending: event.ascending,
        ),
      );
    }
  }

  void _onSortStocksByChangePercent(
    SortStocksByChangePercent event,
    Emitter<StockState> emit,
  ) {
    if (state is StockLoaded) {
      final currentState = state as StockLoaded;
      final sortedStocks = List<Stock>.from(currentState.stocks);

      if (event.ascending) {
        sortedStocks.sort((a, b) => a.changePercent.compareTo(b.changePercent));
      } else {
        sortedStocks.sort((a, b) => b.changePercent.compareTo(a.changePercent));
      }

      emit(
        currentState.copyWith(
          stocks: sortedStocks,
          sortBy: 'Change %',
          ascending: event.ascending,
        ),
      );
    }
  }

  void _onResetSort(ResetSort event, Emitter<StockState> emit) {
    if (state is StockLoaded) {
      final currentState = state as StockLoaded;
      final originalStocks = MockStockService.getMockStocks();
      emit(
        currentState.copyWith(
          stocks: originalStocks,
          sortBy: null,
          ascending: true,
        ),
      );
    }
  }
}
