import 'package:equatable/equatable.dart';
import '../../models/stock.dart';

abstract class WatchlistState extends Equatable {
  const WatchlistState();

  @override
  List<Object?> get props => [];
}

class WatchlistInitial extends WatchlistState {}

class WatchlistLoading extends WatchlistState {}

class WatchlistError extends WatchlistState {
  final String message;
  const WatchlistError(this.message);

  @override
  List<Object?> get props => [message];
}

class WatchlistLoaded extends WatchlistState {
  final List<Stock> stocks;
  const WatchlistLoaded(this.stocks);

  @override
  List<Object?> get props => [stocks];
}
