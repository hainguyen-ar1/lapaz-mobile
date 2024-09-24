import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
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
import 'package:lapaz/presentation/share_widget/simp_button.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/conversation_page/widget_conversation_global/web_check.dart';

class LoginAdminPage extends StatelessWidget {
  const LoginAdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    // if (storage.getToken() == null) {
    //   buildType = TypeUserLogin.admin;
    //   print('---set buildType on route admin: $buildType');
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
                        Container(
                          height: 452.height,
                          width: 400.width,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(32),
                          ),
                          child: Column(
                            children: [
                              Padding(
                                padding:
                                    EdgeInsets.symmetric(vertical: 32.height),
                                child: SizedBox(
                                    height: 48.height,
                                    child: Image.asset(AssetPath().icLogin)),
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
                                    .copyWith(color: MyColor.neutral500),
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
                                    bottom: 16.height),
                                child: PasswordInput(
                                  hintText: StringContent.hintPassLogin.text,
                                ),
                              ),
                              SizedBox(
                                height: 32.height,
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
                                          context.showLoadingDialog(
                                              callback: (dContext) async {
                                            if (state.validLogin) {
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
                                            }
                                          });
                                        },
                                        width: double.infinity,
                                        height: 52),
                                  );
                                },
                              ),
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
