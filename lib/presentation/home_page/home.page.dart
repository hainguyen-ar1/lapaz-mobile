import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:go_router/go_router.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/helper/not_click_multi.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/data/model/enum/conversation.type.dart';
import 'package:lapaz/data/repositories/authen_repo.dart';
import 'package:lapaz/data/repositories/call_repo.dart';
import 'package:lapaz/presentation/call_page/center_view_call.dart';
import 'package:lapaz/presentation/chat/tablet_conversation_cubit/tablet_conversation_cubit.dart';
import 'package:lapaz/presentation/chat/wrap_stack_message.dart';
import 'package:lapaz/presentation/cubit/firebase_single_cubit/firebase_single_cubit.dart';
import 'package:lapaz/presentation/cubit/listen.background.image.cubit.dart';
import 'package:lapaz/presentation/home_page/navbar_cubit/navbar_cubit.dart';
import 'package:lapaz/presentation/home_page/widget/center_view_home_page.dart';
import 'package:lapaz/presentation/home_page/widget/navbar.dart';
import 'package:lapaz/presentation/order/payment_dialog_cubit/payment_dialog_cubit.dart';
import 'package:lapaz/presentation/order/reception_cubit/reception_cubit.dart';
import 'package:lapaz/presentation/order/wrap_stack_order.dart';
import 'package:lapaz/presentation/private_page/center_view_private.dart';
import 'package:lapaz/presentation/qr/qr_scan.view.dart';
import 'package:lapaz/presentation/qr/qr_scan_cubit/qr_scan_cubit.dart';
import 'package:lapaz/presentation/order/widget/reception/history_reception.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/chat/all_cubit_chat/record_input_global_cubit/record_input_global_cubit.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: SafeArea(
        child: Scaffold(
          body: BlocProvider(
            lazy: false,
            create: (context) => ReceptionCubit(
              currentUser:
                  context.read<AuthenticationRepository>().currentUser?.id ?? 0,
              paymentReq: (paymentReq) {
                print('---on call back paymentReq in homepage $paymentReq');
              },
            ),
            child: MultiBlocProvider(
              providers: [
                BlocProvider(
                  lazy: false,
                  create: (context) => PaymentDialogCubit(
                    currentUser: context
                            .read<AuthenticationRepository>()
                            .currentUser
                            ?.id ??
                        0,
                    receptionCubit: context.read<ReceptionCubit>(),
                    onPaymentReq: (total) {
                      showPopupConfirmPayment(context: context, total: total);
                    },
                    cancelPaymentReq: () {
                      context.pop();
                    },
                  ),
                ),
                BlocProvider(
                  create: (context) =>
                      RecordInputGlobalCubit(type: ConversationType.customer),
                ),
              ],
              child: Stack(
                children: [
                  Positioned.fill(child:
                      BlocBuilder<ListenBlackgroundImageCubit, String?>(
                          builder: (context, state) {
                    return (state != null && state != "")
                        ? CachedNetworkImage(
                            imageUrl: state,
                            fit: BoxFit.cover,
                            placeholder: (context, url) => Image.asset(
                                  AssetPath().bgrSplash,
                                  fit: BoxFit.cover,
                                ),
                            errorWidget: (context, error, stackTrace) =>
                                Image.asset(
                                  AssetPath().bgrSplash,
                                  fit: BoxFit.cover,
                                ))
                        : Image.asset(
                            AssetPath().bgrSplash,
                            fit: BoxFit.cover,
                          );
                  })),
                  Positioned.fill(
                    child: WrapStackOrder(
                      child: Stack(
                        children: [
                          BlocBuilder<NavbarCubit, NavbarState>(
                            buildWhen: (previous, current) =>
                                previous != current &&
                                previous.currentPageView !=
                                    current.currentPageView,
                            builder: (context, state) {
                              return BlocListener<TabletConversationCubit,
                                  TabletConversationState>(
                                listenWhen: (previous, current) =>
                                    previous.conversations !=
                                    current.conversations,
                                listener: (context, stateConversation) {
                                  if (state.currentPageView != 2) {
                                    context.read<NavbarCubit>().openMessage();
                                    context.read<NavbarCubit>().resetTimer();
                                  }
                                },
                                child: Column(
                                  children: [
                                    Expanded(
                                      child: WrapStackMessage(
                                        child: PageView(
                                          controller: context
                                              .read<NavbarCubit>()
                                              .pageController,
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          children: const [
                                            CenterViewHomePage(),
                                            CenterViewCall(),
                                            CenterViewPrivate(),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          Column(
                            children: [
                              const Spacer(),
                              BlocBuilder<NavbarCubit, NavbarState>(
                                buildWhen: (previous, current) =>
                                    previous != current &&
                                    previous.indexSelected !=
                                        current.indexSelected,
                                builder: (context, state) {
                                  return NavBar(
                                    typeNavBar: state.indexSelected,
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    right: 30,
                    top: 25,
                    child: GestureDetector(
                      onTap: () {},
                      child: BlocBuilder<NavbarCubit, NavbarState>(
                        buildWhen: (previous, current) =>
                            previous.showOrderStack != current.showOrderStack,
                        builder: (context, state) {
                          return state.showOrderStack
                              ? const SizedBox()
                              : WrapDisableMultiClick(
                                  onTap: () async {
                                    var receptionCubit =
                                        context.read<ReceptionCubit>();
                                    context
                                        .read<CallRepo>()
                                        .changeCamera(cameraOn: false);
                                    await showDialog(
                                        context: context,
                                        builder: (dcontext) =>
                                            MultiBlocProvider(
                                              providers: [
                                                BlocProvider(
                                                  lazy: false,
                                                  create: (dcontext) =>
                                                      QrScanCubit(
                                                          idolCallSessionStream: context
                                                              .read<
                                                                  FirebaseSingleCubit>()
                                                              .idolCallSessionStream,
                                                          callBackPopQr: () {
                                                            // Navigator.pop(
                                                            //     dcontext);
                                                          }),
                                                ),
                                                BlocProvider.value(
                                                    value: receptionCubit),
                                              ],
                                              // child: const BarcodeScannerWithZoom(),
                                              child: const QrScanView(
                                                outsideOrder: true,
                                              ),
                                            ));

                                    Future.delayed(const Duration(seconds: 1),
                                        () {
                                      context
                                          .read<CallRepo>()
                                          .changeCamera(cameraOn: true);
                                    });

                                    // });
                                  },
                                  child: Image.asset(
                                    AssetPath().imageQR,
                                    width: 45.0.width,
                                  ),
                                );
                        },
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
