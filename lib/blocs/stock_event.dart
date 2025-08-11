import 'package:equatable/equatable.dart';

abstract class StockEvent extends Equatable {
  const StockEvent();

  @override
  List<Object?> get props => [];
}

class LoadStocks extends StockEvent {}

class SortStocksByPrice extends StockEvent {
  final bool ascending;

  const SortStocksByPrice({this.ascending = true});

  @override
  List<Object?> get props => [ascending];
}

class SortStocksByChangePercent extends StockEvent {
  final bool ascending;

  const SortStocksByChangePercent({this.ascending = true});

  @override
  List<Object?> get props => [ascending];
}

class ResetSort extends StockEvent {}
