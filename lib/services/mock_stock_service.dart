import '../models/stock.dart';

class MockStockService {
  static List<Stock> getMockStocks() {
    return [
      const Stock(
        symbol: 'AAPL',
        name: 'Apple Inc.',
        price: 175.43,
        changePercent: 2.34,
      ),
      const Stock(
        symbol: 'MSFT',
        name: 'Microsoft Corporation',
        price: 338.11,
        changePercent: -1.25,
      ),
      const Stock(
        symbol: 'GOOGL',
        name: 'Alphabet Inc.',
        price: 132.45,
        changePercent: 0.87,
      ),
      const Stock(
        symbol: 'AMZN',
        name: 'Amazon.com Inc.',
        price: 145.80,
        changePercent: 3.12,
      ),
      const Stock(
        symbol: 'TSLA',
        name: 'Tesla Inc.',
        price: 242.54,
        changePercent: -2.78,
      ),
      const Stock(
        symbol: 'META',
        name: 'Meta Platforms Inc.',
        price: 312.67,
        changePercent: 1.45,
      ),
      const Stock(
        symbol: 'NVDA',
        name: 'NVIDIA Corporation',
        price: 485.09,
        changePercent: 4.23,
      ),
      const Stock(
        symbol: 'BRK.A',
        name: 'Berkshire Hathaway Inc.',
        price: 523000.00,
        changePercent: 0.12,
      ),
      const Stock(
        symbol: 'JPM',
        name: 'JPMorgan Chase & Co.',
        price: 156.78,
        changePercent: -0.89,
      ),
      const Stock(
        symbol: 'JNJ',
        name: 'Johnson & Johnson',
        price: 167.23,
        changePercent: 0.56,
      ),
      const Stock(
        symbol: 'V',
        name: 'Visa Inc.',
        price: 245.67,
        changePercent: 1.78,
      ),
      const Stock(
        symbol: 'WMT',
        name: 'Walmart Inc.',
        price: 67.89,
        changePercent: -0.34,
      ),
    ];
  }
}
