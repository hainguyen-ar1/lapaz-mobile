import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/call_page/customer_call_cubit/customer_call_cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class CenterViewHomePage extends StatelessWidget {
  const CenterViewHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          const SizedBox(
            width: 100,
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Row(
                children: [
                  SimpleButton(
                      onTap: () {
                        context
                            .read<NavbarCubit>()
                            .changePageView(type: PageViewType.call);
                        context.read<CustomerCallCubit>().startCall(
                            onError: (errMessage) {
                          context
                              .read<ErrorCubit>()
                              .showDialog(messageErr: errMessage);
                        });
                        // context.read<CustomerCallCubit>().call();
                      },
                      // context.push(MainRouterPath.routerCalPage),
                      type: TypeSimpButton.orange,
                      content: StringContent.callIdol.text,
                      width: 240,
                      height: 72),
                  const SizedBox(
                    width: 16,
                  ),
                  SimpleButton(
                      onTap: () {
                        context
                            .read<NavbarCubit>()
                            .changePageView(type: PageViewType.private);
                      },
                      type: TypeSimpButton.red,
                      content: StringContent.privacyMode.text,
                      width: 240,
                      height: 72),
                ],
              ),
              const SizedBox(
                height: 45,
              )
            ],
          ),
          const Spacer(),
          Image.asset(AssetPath().banner),
        ],
      ),
    );
  }
}
