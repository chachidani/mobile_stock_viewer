import 'package:equatable/equatable.dart';

class Stock extends Equatable {
  final String symbol;
  final String name;
  final double price;
  final double changePercent;

  const Stock({
    required this.symbol,
    required this.name,
    required this.price,
    required this.changePercent,
  });

  @override
  List<Object?> get props => [symbol, name, price, changePercent];

  // Factory constructor to create stock from JSON
  factory Stock.fromJson(Map<String, dynamic> json) {
    return Stock(
      symbol: json['symbol'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      changePercent: (json['changePercent'] as num).toDouble(),
    );
  }

  // Convert stock to JSON
  Map<String, dynamic> toJson() {
    return {
      'symbol': symbol,
      'name': name,
      'price': price,
      'changePercent': changePercent,
    };
  }

  // Copy with method for immutability
  Stock copyWith({
    String? symbol,
    String? name,
    double? price,
    double? changePercent,
  }) {
    return Stock(
      symbol: symbol ?? this.symbol,
      name: name ?? this.name,
      price: price ?? this.price,
      changePercent: changePercent ?? this.changePercent,
    );
  }
}
