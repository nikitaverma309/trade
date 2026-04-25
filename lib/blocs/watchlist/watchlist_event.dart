import 'package:equatable/equatable.dart';

class DeleteStockFromWatchlist extends WatchlistEvent {
  final String stockId;
  const DeleteStockFromWatchlist(this.stockId);

  @override
  List<Object?> get props => [stockId];
}


abstract class WatchlistEvent extends Equatable {
  const WatchlistEvent();

  @override
  List<Object?> get props => [];
}

class LoadWatchlist extends WatchlistEvent {}

class ReorderWatchlist extends WatchlistEvent {
  final int oldIndex;
  final int newIndex;

  const ReorderWatchlist({required this.oldIndex, required this.newIndex});

  @override
  List<Object?> get props => [oldIndex, newIndex];
}
