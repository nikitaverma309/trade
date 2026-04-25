import 'package:flutter_bloc/flutter_bloc.dart';
import 'watchlist_event.dart';
import 'watchlist_state.dart';
import '../../utils/mock_data.dart';
import '../../models/stock.dart';

class WatchlistBloc extends Bloc<WatchlistEvent, WatchlistState> {
  WatchlistBloc() : super(WatchlistInitial()) {
    on<LoadWatchlist>(_onLoadWatchlist);
    on<ReorderWatchlist>(_onReorderWatchlist);
    on<DeleteStockFromWatchlist>(_onDeleteStockFromWatchlist);
  }

  void _onDeleteStockFromWatchlist(
      DeleteStockFromWatchlist event, Emitter<WatchlistState> emit) {
    if (state is WatchlistLoaded) {
      final currentList = List<Stock>.from((state as WatchlistLoaded).stocks);
      currentList.removeWhere((stock) => stock.id == event.stockId);
      emit(WatchlistLoaded(currentList));
    }
  }

  void _onLoadWatchlist(
      LoadWatchlist event, Emitter<WatchlistState> emit) async {
    emit(WatchlistLoading());
    await Future.delayed(const Duration(milliseconds: 300));
    emit(WatchlistLoaded(List<Stock>.from(mockStocks)));
  }

  void _onReorderWatchlist(
      ReorderWatchlist event, Emitter<WatchlistState> emit) {
    if (state is WatchlistLoaded) {
      final currentList = List<Stock>.from((state as WatchlistLoaded).stocks);
      final stock = currentList.removeAt(event.oldIndex);
      int insertIndex = event.newIndex;
      if (event.oldIndex < event.newIndex) {
        insertIndex -= 1;
      }
      currentList.insert(insertIndex, stock);
      emit(WatchlistLoaded(currentList));
    }
  }
}
