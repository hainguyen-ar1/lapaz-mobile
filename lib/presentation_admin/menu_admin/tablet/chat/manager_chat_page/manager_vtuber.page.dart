import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/data/model/enum/type_button.admin.dart';
import 'package:lapaz/presentation/share_widget/simple_button.admin.dart';
import 'package:lapaz/presentation_admin/menu_admin/tablet/tablet_admin_cubit/tablet_admin_cubit.dart';

class ManagerVtuberPage extends StatelessWidget {
  const ManagerVtuberPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          Expanded(
            child: Text('manager vtuber page'),
          ),
        ],
      ),
    );
  }
}
