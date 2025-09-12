import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_state_management/data/wishlist_items.dart';
import 'package:flutter_bloc_state_management/features/home/models/home_product_data.dart';
import 'package:meta/meta.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial()) {
    on<WishlistEvent>(wishlistEvent);
  }

  FutureOr<void> wishlistEvent(
      WishlistEvent event, Emitter<WishlistState> emit) {
    emit(WishlistSuccessState(wishlistItems: wishlistItems));
  }
}
