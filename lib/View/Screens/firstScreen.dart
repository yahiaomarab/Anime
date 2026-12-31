import 'package:anime/View_Model/api_Cubit/api_Cubit.dart';
import 'package:anime/View_Model/api_Cubit/api_States.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../Widgets/Widgets.dart';

class GettingTenQuoteBytitle extends StatelessWidget {
  const GettingTenQuoteBytitle({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => Api_Cubit()..getRequest(context),
      child: BlocConsumer<Api_Cubit, api_States>(
        listener: (context, state) {},
        builder: (context, state) {
          final cubit = Api_Cubit.get(context);
          return Scaffold(
            body: cubit.quotes.isEmpty
                ? Center(
                    child: state is GettingRandomTitleDataErorrState
                        ? const Padding(
                            padding: EdgeInsets.all(24),
                            child: Text(
                              'Could not load quotes. The 2023 quotes API may no longer be available.',
                              textAlign: TextAlign.center,
                            ),
                          )
                        : const Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(),
                              SizedBox(height: 16),
                              Text('Loading quotes…'),
                            ],
                          ),
                  )
                : ListView.separated(
                 physics: const BouncingScrollPhysics(),
                 itemBuilder: (context, index) {
                 return Item(context, Api_Cubit.get(context).quotes[index]);
              },
              separatorBuilder: (context, index) => const SizedBox(
                height: 7,
              ),
              itemCount: Api_Cubit.get(context).quotes.length,
            ),

          );
        },
      ),
    );
  }
}
