import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/modules/bloc/OrderCreateCubit.dart';
import 'package:maezum/modules/bloc/OrderCreateState.dart';

class OrderCreateScreen extends StatelessWidget {
  const OrderCreateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<OrderCreateCubit, OrderCreateState>(
      builder: (context, state) {
        return SafeArea(child: Column(children: [Text("Order Created")]));
      },
      listener: (context, state) {},
    );
  }
}
