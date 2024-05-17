import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/enum/type_simp_button.enum.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/presentation/login/widget/login_input.dart';
import 'package:lapaz/presentation/share_widget/header_timer.dart';
import 'package:lapaz/presentation/share_widget/simp_button.dart';

class LoginPage extends StatelessWidget {
  final AuthenticationRepository _authenticationRepository;
  const LoginPage(
      {super.key, required AuthenticationRepository authenticationRepository})
      : _authenticationRepository = authenticationRepository;

  @override
  Widget build(BuildContext context) {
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
                    child: GestureDetector(
                      onTap: () {
                        _authenticationRepository.logInWithToken();
                      },
                      child: Container(
                        height: 468,
                        width: 400,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(32),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 32),
                              child: SvgPicture.asset(AssetPath().icLogin),
                            ),
                            Text(
                              StringContent.login.text,
                              style: MyTextStyle.weight700With(
                                      size: 28, lineHeight: 34 / 28)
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
                                controller: TextEditingController(),
                                hintText: StringContent.hintIdLogin.text,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 24, right: 24, bottom: 16),
                              child: LoginInput(
                                controller: TextEditingController(),
                                hintText: StringContent.hintPassLogin.text,
                              ),
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                            SimpleButton(
                                type: TypeSimpButton.orange,
                                content: StringContent.btnLogin.text,
                                width: 352,
                                height: 52)
                          ],
                        ),
                      ),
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
