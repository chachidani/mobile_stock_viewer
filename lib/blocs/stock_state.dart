import 'package:equatable/equatable.dart';
import '../models/stock.dart';

abstract class StockState extends Equatable {
  const StockState();

  @override
  List<Object?> get props => [];
}

class StockInitial extends StockState {}

class StockLoading extends StockState {}

class StockLoaded extends StockState {
  final List<Stock> stocks;
  final String? sortBy;
  final bool ascending;

  const StockLoaded({required this.stocks, this.sortBy, this.ascending = true});

  @override
  List<Object?> get props => [stocks, sortBy, ascending];

  StockLoaded copyWith({List<Stock>? stocks, String? sortBy, bool? ascending}) {
    return StockLoaded(
      stocks: stocks ?? this.stocks,
      sortBy: sortBy ?? this.sortBy,
      ascending: ascending ?? this.ascending,
    );
  }
}

class StockError extends StockState {
  final String message;

  const StockError(this.message);

  @override
  List<Object?> get props => [message];
}
