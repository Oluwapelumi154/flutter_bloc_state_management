import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_state_management/features/cart/bloc/cart_bloc.dart';
import 'package:flutter_bloc_state_management/features/cart/ui/cart_type.dart';

class Cart extends StatefulWidget {
  const Cart({super.key});

  @override
  State<Cart> createState() => _CartState();
}

class _CartState extends State<Cart> {
  final CartBloc cartBloc = CartBloc();
  @override
  void initState() {
    super.initState();
    cartBloc.add(CartInitialEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          iconTheme: IconThemeData(
            color: Colors.white, // 👈 set your back arrow color here
          ),
          title: Text("Cart Items",
              style:
                  TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
          backgroundColor: Colors.teal,
        ),
        body: BlocConsumer<CartBloc, CartState>(
          bloc: cartBloc,
          listener: (context, state) {
            if (state is CartRemoveItemSuccess) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text('Cart Item Removed')));
            }
          },
          listenWhen: (previous, current) => current is CartActionState,
          // buildWhen: (previous, current) => current is! CartActionState,
          builder: (context, state) {
            switch (state.runtimeType) {
              case CartSuccessState:
                final successState = state as CartSuccessState;
                return ListView.builder(
                    itemCount: successState.cartItems.length,
                    itemBuilder: (context, index) => CartTileWidget(
                        productDataModel: successState.cartItems[index],
                        cartbloc: cartBloc));
              default:
                SizedBox();
            }
            return Container();
          },
        ));
  }
}
