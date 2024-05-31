import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/presentation_idol/call_idol/call_idol_cubit/call_idol_cubit.dart';
import 'package:lapaz/presentation_idol/call_idol/idol_call_view.dart';

class IdolCallPage extends StatelessWidget {
  final bool inCalling = true;
  const IdolCallPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CallIdolCubit, CallIdolState>(
      buildWhen: (previous, current) =>
          previous != current && previous.callEnd != current.callEnd,
      builder: (context, state) {
        return IdolCallView(inCalling: !state.callEnd);
        // return Container(
        //   child: Text('ido call page'),
        // );
      },
    );
  }
}
