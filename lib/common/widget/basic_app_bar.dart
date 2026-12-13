import 'package:cmed_lib_flutter/common/dto/customer_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'header_with_back.dart';

class BasicAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(100);

  BasicAppBar(
      this.title, {
        super.key,
        this.trailingWidget,
        this.onClickAction,
        this.color,
        this.hasProfile,
        this.showTitleBar,
        this.elevation,
        this.comorbidityCustomer,
      }
      );

  final String title;
  final Widget? trailingWidget;
  // show this customer's comorbidity icons beside the username
  final CustomerDTO? comorbidityCustomer;
  Function? onClickAction;
  Color? color;
  bool? hasProfile;
  bool? showTitleBar;
  double? elevation;


  @override
  Widget build(BuildContext context) {
    return SafeArea(child: HeaderWithBack(title, trailingWidget: trailingWidget, comorbidityCustomer: comorbidityCustomer, onClickAction: onClickAction, color: color, hasProfile: hasProfile, showTitleBar: showTitleBar,elevation:elevation));
  }
}


class BasicAppBarV2 extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => Size.fromHeight(52);

  BasicAppBarV2(
      this.title, {
        super.key,
        this.trailingWidget,
        this.onClickAction,
        this.color,
        this.showTitleBar,
        this.elevation,
      });

  final String title;
  final Widget? trailingWidget;
  Function? onClickAction;
  Color? color;
  bool? showTitleBar;
  double? elevation;


  @override
  Widget build(BuildContext context) {
    return SafeArea(child: HeaderWithBack(title, trailingWidget: trailingWidget, onClickAction: onClickAction, color: color, hasProfile: false, showTitleBar: showTitleBar,elevation:0));
  }
}