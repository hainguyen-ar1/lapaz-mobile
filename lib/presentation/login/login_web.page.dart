import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/config.dart';
import 'package:lapaz/const/dialog/extension.dialog.dart';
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
import 'package:lapaz/presentation/share_widget/header_timer.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginIdolPage extends StatelessWidget {
  const LoginIdolPage({super.key});

  @override
  Widget build(BuildContext context) {
    // if (PrefUtil.getToken() == null) {
    //   buildType = TypeUserLogin.talent;
    //   print('---set buildType on route loginIdol: $buildType');
    // } else {
    //   context.pop();
    // }
    setTitleWeb(title: StringContent.loginTitle.text);
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  AssetPath().bgrSplash,
                ),
                fit: BoxFit.cover,
              ),
            ),
            child: Column(
              children: [
                const HeaderAppbar(),
                Expanded(
                  child: Center(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          AssetPath().idolHome,
                          // width: 764,
                          // height: 1024,
                        ),
                        SizedBox(
                          width: 260.width,
                        ),
                        Container(
                          height: 654,
                          width: 608,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 64),
                                child: Image.asset(
                                  AssetPath().icLogin,
                                  height: 48.height,
                                ),
                              ),
                              Text(
                                StringContent.login.text,
                                style: MyTextStyle.weight700With(
                                        size: 32, lineHeight: 40 / 32)
                                    .copyWith(color: MyColor.neutral900),
                              ),
                              const SizedBox(
                                height: 34,
                              ),
                              Text(
                                StringContent.hintLogin.text,
                                style: MyTextStyle.weight500With(
                                        size: 16, lineHeight: 20 / 16)
                                    .copyWith(color: MyColor.neutral500),
                              ),
                              const SizedBox(
                                height: 32,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 24, right: 24, bottom: 16),
                                child: LoginInput(
                                  hintText: StringContent.hintIdLogin.text,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 24, right: 24, bottom: 16),
                                child: PasswordInput(
                                  hintText: StringContent.hintPassLogin.text,
                                ),
                              ),
                              const SizedBox(
                                height: 58,
                              ),
                              BlocBuilder<LoginCubit, LoginState>(
                                buildWhen: (previous, current) =>
                                    previous.validLogin != current.validLogin,
                                builder: (context, state) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 32),
                                    child: SimpleButton(
                                        type: state.validLogin
                                            ? TypeSimpButton.orange
                                            : TypeSimpButton.grey,
                                        content: StringContent.btnLogin.text,
                                        onTap: () async {
                                          if (state.validLogin) {
                                            context.showLoadingDialog(
                                                callback: (dContext) async {
                                              print('---login2');
                                              if (state.validLogin) {
                                                var res = await context
                                                    .read<LoginCubit>()
                                                    .login();
                                                // ignore: use_build_context_synchronously
                                                dContext.pop();

                                                if (res.statusResponse.status !=
                                                    StatusRes.success.text) {
                                                  // ignore: use_build_context_synchronously
                                                  context.showErrorDialog(
                                                      title: res.statusResponse
                                                              .status ??
                                                          '',
                                                      content: res
                                                              .statusResponse
                                                              .content ??
                                                          '');
                                                }
                                              }
                                            });
                                          }
                                        },
                                        width: double.infinity,
                                        height: 52),
                                  );
                                },
                              ),
                              const SizedBox(
                                height: 64,
                              ),
                              GestureDetector(
                                onTap: () {
                                  _launchUrl();
                                },
                                child: Text(
                                  StringContent.goLandingPage.text,
                                  style: MyTextStyle.weight700With(
                                          size: 16, lineHeight: 24 / 16)
                                      .copyWith(color: MyColor.secondary500),
                                ),
                              )
                            ],
                          ),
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
    );
  }
}

Future<void> _launchUrl() async {
  if (!await launchUrl(homePageUrl)) {
    throw Exception('Could not launch $homePageUrl');
  }
}
