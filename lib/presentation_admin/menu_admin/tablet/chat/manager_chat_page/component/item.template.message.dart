import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lapaz/const/helper/helper.dart';
import 'package:lapaz/const/strings/asset_path.dart';
import 'package:lapaz/const/strings/string.content.dart';
import 'package:lapaz/const/style/color.asset.dart';
import 'package:lapaz/const/style/text.style.asset.dart';
import 'package:lapaz/data/model/chat/template.message.model.dart';

class ItemTemplateMessage extends StatefulWidget {
  final TemplateMessageModel item;
  final Function() onSend;
  final Function() onEdit;
  final Function() onDelete;
  const ItemTemplateMessage(
      {super.key,
      required this.item,
      required this.onSend,
      required this.onEdit,
      required this.onDelete});

  @override
  State<ItemTemplateMessage> createState() => _ItemTemplateMessageState();
}

class _ItemTemplateMessageState extends State<ItemTemplateMessage> {
  bool openMenu = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50.height,
      margin: EdgeInsets.only(bottom: 20.height),
      child: Row(
        children: [
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(
                  widget.item.name ?? "",
                  style: MyTextStyle.heading5.copyWith(fontSize: 16.height),
                    overflow: TextOverflow.ellipsis,
                ),
                Text(
                  widget.item.content ?? "",
                  style: MyTextStyle.heading5.copyWith(
                      color: MyColor.colorTextTitleTable,
                      fontSize: 16.height,
                      fontWeight: FontWeight.w400),
                  overflow: TextOverflow.ellipsis,
                )
              ])),
          GestureDetector(
            onTap: widget.onSend,
            child: Container(
              height: 40.height,
              width: 80.width,
              decoration: BoxDecoration(
                color: MyColor.primary500,
                border: Border.all(color: MyColor.primary300, width: 3.width),
                borderRadius: BorderRadius.circular(16.height),
              ),
              child: Center(
                child: Text(StringContent.send.text,
                    textAlign: TextAlign.center,
                    style: MyTextStyle.weight700With(
                            size: 14.height, lineHeight: 23.height)
                        .copyWith(color: Colors.white)),
              ),
            ),
          ),
          openMenu
              ? Row(
                  children: [
                    GestureDetector(
                      onTap: widget.onEdit,
                      child: Container(
                        margin: EdgeInsets.all(4.height),
                        padding: EdgeInsets.all(4.height),
                        child: SvgPicture.asset(
                          AssetPath().icEdit,
                          width: 24.width,
                          height: 24.height,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: widget.onDelete,
                      child: Container(
                        margin: EdgeInsets.all(4.height),
                        padding: EdgeInsets.all(4.height),
                        child: SvgPicture.asset(
                          AssetPath().icDelete,
                          width: 24.width,
                          height: 24.height,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                )
              : const SizedBox.shrink(),
          GestureDetector(
            onTap: () {
              setState(() {
                openMenu = !openMenu;
              });
            },
            child: SizedBox(
              height: 40.height,
              width: 30,
              child: Center(
                child: Icon(
                  Icons.more_vert,
                  size: 30.height,
                ),
              ),
            ),
          ),
          SizedBox(width: 5.width,)
        ],
      ),
    );
  }
}
