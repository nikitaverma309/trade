import '../models/stock.dart';

final List<Stock> mockStocks = [
  Stock(
    id: '1',
    symbol: 'RELIANCE',
    exchange: 'NSE | EQ',
    price: 2850.50,
    absoluteChange: 15.30,
    percentageChange: 0.54,
    isPositive: true,
  ),
  Stock(
    id: '2',
    symbol: 'TCS',
    exchange: 'NSE | EQ',
    price: 3550.00,
    absoluteChange: -20.10,
    percentageChange: -0.56,
    isPositive: false,
  ),
  Stock(
    id: '3',
    symbol: 'INFY',
    exchange: 'NSE | EQ',
    price: 1450.75,
    absoluteChange: 10.00,
    percentageChange: 0.69,
    isPositive: true,
  ),
  Stock(
    id: '4',
    symbol: 'HDFCBANK',
    exchange: 'NSE | EQ',
    price: 1620.20,
    absoluteChange: -5.80,
    percentageChange: -0.36,
    isPositive: false,
  ),
  Stock(
    id: '5',
    symbol: 'ITC',
    exchange: 'NSE | EQ',
    price: 420.10,
    absoluteChange: 2.50,
    percentageChange: 0.60,
    isPositive: true,
  ),
];
