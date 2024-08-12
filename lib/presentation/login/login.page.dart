import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/component/error/error.cubit.dart';
import 'package:lapaz/const/component/loading/loading.cubit.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/base/res.enum.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/presentation/login/login_cubit/login_cubit.dart';
import 'package:lapaz/presentation/login/widget/login_input.dart';
import 'package:lapaz/presentation/login/widget/password_input.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: Center(
            child: Container(
              height: double.infinity,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(
                    AssetPath().bgrSplash,
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: SingleChildScrollView(
                child: Column(
                  // mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // const HeaderAppbar(),
                    SizedBox(
                      height: 181.height,
                    ),
                    Center(
                      child: Container(
                        width: 400.width,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32.height),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding:
                                  EdgeInsets.symmetric(vertical: 32.height),
                              child: SvgPicture.asset(
                                AssetPath().icLogin,
                                height: 48.height,
                              ),
                            ),
                            Text(
                              StringContent.login.text,
                              style: MyTextStyle.weight700With(
                                      size: 28.height, lineHeight: 34.height)
                                  .copyWith(color: MyColor.neutral900),
                            ),
                            SizedBox(
                              height: 8.height,
                            ),
                            Text(
                              StringContent.hintLogin.text,
                              style: MyTextStyle.weight500With(
                                      size: 14.height, lineHeight: 18.height)
                                  .copyWith(color: MyColor.neutral400),
                            ),
                            SizedBox(
                              height: 32.height,
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  left: 24.width,
                                  right: 24.width,
                                  bottom: 16.height),
                              child: LoginInput(
                                hintText: StringContent.hintIdLogin.text,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  left: 24.width,
                                  right: 24.width,
                                  bottom: 32.height),
                              child: PasswordInput(
                                hintText: StringContent.hintPassLogin.text,
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                  left: 24.width, right: 24.width),
                              child: BlocBuilder<LoginCubit, LoginState>(
                                buildWhen: (previous, current) =>
                                    previous.validLogin != current.validLogin,
                                builder: (context, state) {
                                  return SimpleButton(
                                      type: state.validLogin
                                          ? TypeSimpButton.orange
                                          : TypeSimpButton.grey,
                                      content: StringContent.btnLogin.text,
                                      onTap: () async {
                                        print('---login2');
                                        if (state.validLogin) {
                                          context.read<LoadingCubit>().makeLoading(seconds:  20);
                                          var res = await context
                                              .read<LoginCubit>()
                                              .login();
                                           context.read<LoadingCubit>().makeNoneLoading();
                                          if (res.statusResponse.status !=
                                              StatusRes.success.text) {
                                            // ignore: use_build_context_synchronously
                                            context
                                                .read<ErrorCubit>()
                                                .showDialog(
                                                    messageErr: res
                                                            .statusResponse
                                                            .content ??
                                                        '');
                                          }
                                        }
                                      },
                                      width: double.infinity,
                                      height: 52.height);
                                },
                              ),
                            ),
                            SizedBox(
                              height: 32.height,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
