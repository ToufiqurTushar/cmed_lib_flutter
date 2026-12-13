import 'package:cached_network_image/cached_network_image.dart';
import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:cmed_lib_flutter/common/dto/customer_dto.dart';
import 'package:cmed_lib_flutter/common/dto/user_profile_dto.dart';
import 'package:cmed_lib_flutter/common/widget/marquee_widget.dart';
import 'package:cmed_lib_flutter/page/image/full_image_arg.dart';
import 'package:cmed_lib_flutter/page/image/full_image_view.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:flutter_rapid/logic/rapid_global_state_logic.dart';
import 'package:flutter_svg/svg.dart';
import 'package:uuid/validation.dart';
import 'package:get_storage/get_storage.dart';
import '../helper/utils.dart';

class HeaderWithBack extends StatelessWidget {
  final String? title;
  String? username;
  String? fullName;
  String? profileUrl;
  int? gender;
  final Color? color;
  final bool? hasProfile;
  final double? elevation;
  final bool? showTitleBar;
  final Widget? trailingWidget;
  // when set, its comorbidity icons are shown beside the username
  final CustomerDTO? comorbidityCustomer;
  Function? onClickAction;

  HeaderWithBack(this.title,  {this.comorbidityCustomer, this.username,this.profileUrl,this.showTitleBar, this.fullName, this.color,this.hasProfile, this.onClickAction, this.trailingWidget, this.elevation});


  @override
  Widget build(BuildContext context) {
      final globalState = Get.find<RapidGlobalStateLogic>();
      String? userPhoto;
      if(globalState.currentUser.value is CustomerDTO) {
        final customer = globalState.currentUser.value as CustomerDTO;
        username = customer.username;
        fullName = customer.getFullName();
        gender = customer.gender;
        userPhoto = customer.photo;
        bool isValid = UuidValidation.isValidUUID(fromString: username??"");
        if(isValid) {
          username = customer.parentUsername??GetStorage().read('logged_user_dto')?['username']??'';
        }
      } else if(globalState.currentUser.value is UserProfile) {
        final customer = (globalState.currentUser.value as UserProfile).toCustomer();
        username = customer.username;
        fullName = customer.getFullName();
        gender = customer.gender;
        userPhoto = customer.photo;
        bool isValid = UuidValidation.isValidUUID(fromString: username??"");
        if(isValid) {
          username = customer.parentUsername??GetStorage().read('logged_user_dto')?['username']??'';
        }
      } else {
        RLog.error(globalState.currentUser.value.runtimeType);
      }

      // photo given by the caller first, else photo of the current user
      final String? imageUrl = (profileUrl?.trim().isNotEmpty ?? false) ? profileUrl : userPhoto;
      final bool hasImage = imageUrl?.trim().isNotEmpty ?? false;

      return Card(
        color: color,
        margin: const EdgeInsets.symmetric(horizontal: 0),
        elevation: elevation,
        shadowColor: Theme.of(context).primaryColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(0.0),
        ),
        child: Row(children: [
          Expanded(
            child: Column(
              children: [
                Visibility(
                  visible: showTitleBar??true,
                  child: Row(
                    children: <Widget>[
                      IconButton(
                        icon: Icon(
                          Icons.arrow_back,
                          color: Theme.of(context).primaryColor,
                        ),
                        onPressed: () {
                          if(onClickAction == null) {
                            Get.back();
                          } else {
                            onClickAction!();
                          }
                        },
                      ),
                      MarqueeWidget(
                        child: Text(
                          title!,
                          style: TextStyle(
                            fontSize: 16.0,
                            color: Theme.of(context).primaryColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if(hasProfile??true)
                Row(
                  children: <Widget>[
                    InkWell(
                      onTap: (){
                        // only a real photo can be opened, the default icon is not tappable
                        if(!hasImage) return;
                        goToFullImageView(imageUrl);
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: hasImage
                            ? CachedNetworkImage(
                                imageUrl: imageUrl!,
                                imageBuilder: (context, imageProvider) => Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Colors.grey.shade100,
                                    image: DecorationImage(
                                        image: imageProvider, fit: BoxFit.cover),
                                  ),
                                ),
                                placeholder: (context, url) => SvgPicture.asset(Utils.getDefaultProfileAsset(gender), height: 40),
                                errorWidget: (context, url, error) => SvgPicture.asset(Utils.getDefaultProfileAsset(gender), height: 40),
                              )
                            : SvgPicture.asset(Utils.getDefaultProfileAsset(gender), height: 40),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              // a long name is shortened, so the age stays visible
                              Flexible(
                                child: Text(
                                  fullName ?? 'label_guest_login'.tr,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 14.0,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (comorbidityCustomer != null)
                                Text(
                                  ' ${comorbidityCustomer!.getAgeString()}',
                                  style: const TextStyle(fontSize: 14.0, color: Colors.black),
                                ),
                            ],
                          ),
                          Row(
                            children: [
                              Text(
                                username?? "01xxxxxxxxx",
                                style: const TextStyle(
                                  fontSize: 14.0,
                                  color: Colors.black,
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                              if (comorbidityCustomer != null) ...[
                                const SizedBox(width: 6),
                                Expanded(
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        for (final String asset in _comorbidityIcons(comorbidityCustomer!))
                                          Padding(
                                            padding: const EdgeInsets.only(right: 8.0),
                                            child: SvgPicture.asset(asset, height: 20, width: 20),
                                          ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      width: 12,
                    ),
                    Visibility(
                        visible: false,
                        child: Icon(
                          Icons.arrow_drop_down_outlined,
                          color: Theme.of(context).primaryColor,
                        )
                    ),
                    if(trailingWidget != null)
                      trailingWidget!,
                    Visibility(visible: Get.find<RapidEnvConfig>().debug,child: InkWell(onTap:()=>ChuckerFlutter.showChuckerScreen(),child: Text('Network ')))
                  ],
                ),
                if(hasProfile??true)
                const SizedBox(
                  height: 8,
                ),
              ],
            ),
          ),
          if(trailingWidget != null && (hasProfile == false))
            trailingWidget!,
          SizedBox(width: 12,)
        ]),
      );
  }

  // same icons/order as the customer card
  static List<String> _comorbidityIcons(CustomerDTO c) => [
        if (c.isDiabetic ?? false) 'assets/images/ic_diabetic.svg',
        if (c.isHypertensive ?? false) 'assets/images/ic_heart.svg',
        if (c.hasAsthma ?? false) 'assets/images/ic_copd.svg',
        if (c.hasCOPD ?? false) 'assets/images/ic_asthma.svg',
        if (c.hasKidneyDisease ?? false) 'assets/images/ic_ckd.svg',
        if (c.hasHeartDisease ?? false) 'assets/images/ic_heart_disease.svg',
        if (c.hasStroke ?? false) 'assets/images/ic_stroke.svg',
        if (c.hasCancer ?? false) 'assets/images/ic_cancer_dhc.svg',
        if (c.hasDisability ?? false) 'assets/images/ic_disable_dhc.svg',
        if (c.hasAnemia ?? false) 'assets/images/ic_anemia.svg',
      ];

  static void goToFullImageView(String? imageUrl,{bool? isFile = false}){
    Get.toNamed(FullImageView.routeName,arguments: FullImageArg(image: imageUrl!, isLocalFile: isFile??false));
  }
}