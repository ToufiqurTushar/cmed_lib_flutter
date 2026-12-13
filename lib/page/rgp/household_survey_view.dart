import 'package:cmed_lib_flutter/page/rgp/household_survey_i18n.dart';
import 'package:cmed_lib_flutter/page/rgp/household_survey_logic.dart';
import 'package:cmed_lib_flutter/page/rgp/npage/history/household_survey_history_list_view.dart';
import 'package:cmed_lib_flutter/survey/dto/survey_dto.dart';
import 'package:cmed_lib_flutter/survey/dto/tab_page.dart';
import 'package:cmed_lib_flutter/survey/survey_manager_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:cmed_lib_flutter/common/dto/customer_dto.dart';
import 'package:cmed_lib_flutter/common/helper/digit_converter.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../common/widget/basic_app_bar.dart';
import '../../survey/dto/Condition.dart';
import '../../survey/survey_manager_logic.dart';

class HouseholdSurveyView extends RapidView<HouseholdSurveyLogic> {
  static String routeName = "/HouseholdSurveyView";

  const HouseholdSurveyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: BasicAppBar(
        controller.householdSurveyArg.isFromHistory
            ? "Household Survey Details".tr
            : "Household Survey".tr,
        trailingWidget: controller.householdSurveyArg.isFromHistory
            ? null
            : InkWell(
                onTap: () {
                  Get.offNamed(HouseholdSurveyHistoryListView.routeName);
                },
                child: Visibility(
                  visible: controller.selectedSurvey.value == null,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: Row(
                      children: [
                        Icon(Icons.history, color: Theme.of(context).primaryColor, size: 26,),
                        const SizedBox(width: 8,),
                        Text('History'.tr)
                      ],
                    ),
                  ),
                ),
              ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _CustomerHeader(item: controller.householdSurveyArg.customer),
          Expanded(
            child: Obx(
              ()=> controller.isLoading.value?
              const Center(child: CircularProgressIndicator()):
              SurveyManagerWidget(
                  hideSubmit: controller.householdSurveyArg.isFromHistory,
                  surveys: controller.allSurveys,
                  showSerialNumber: false,
                  isTabStyle: true,
                  hideTabView: false,
                  tabContents: [
                    TabPage(id: "t1", title: "Household".tr, listOfQuestionUid: ['hs_18_survey_date', 'hs_18_1_safe_water', 'hs_18_2_sanitary_latrine', 'hs_18_3_bondhu_chula', 'hs_18_4_solar_panel', 'hs_18_5_electricity', 'hs_18_6_backyard_vegetables', 'hs_18_7_iodized_salt', 'hs_18_8_nid', 'hs_18_10_bcn', 'hs_18_12_health_card','hs_18_13_health_card_issue_date', 'hs_18_14_monthly_income', 'hs_18_15_monthly_health_expense', 'hs_18_16_pregnant']),
                    TabPage(id: "t2", title: "Health".tr, listOfQuestionUid: ['hs_18_18_diabetes', 'hs_18_20_high_bp', 'hs_18_22_kidney', 'hs_18_24_cancer', 'hs_18_26_low_bp', 'hs_18_28_malnutrition_u5', 'hs_18_30_eye', 'hs_18_32_ear', 'hs_18_34_pneumonia', 'hs_18_36_diarrhea', 'hs_18_38_hepatitis', 'hs_18_40_paralysis', 'hs_18_42_other_complicated']),
                    TabPage(id: "t3", title: "Overview".tr, listOfQuestionUid: [...controller.fakeHouseholdSurveyCountKeys, 'hs_18_44_total_patient']),
                  ],
                  selectedSurvey: controller.selectedSurvey.value,
                  onSelectSurvey: (SurveyDto? selectedSurvey){
                    controller.selectedSurvey.value = selectedSurvey;
                  },
                  onSelectAnswer: (String fieldName, val){
                    print("fieldName $fieldName: $val");
                  },
                  beforeNext: (answers) async {
                    if (Get.isRegistered<SurveyManagerLogic>()) {
                      final logic = Get.find<SurveyManagerLogic>();
                      final isValid = logic.formKey.currentState?.saveAndValidate() ?? true;
                      if (!isValid) {
                        return false;
                      }
                    }
                    return true;
                  },
                  onSubmit: (selectedGeoup, formMap){
                    controller.submitSurvey(selectedGeoup, formMap);
                  }
              ),
              // SurveyManagerWidget(
              //   surveys: controller.allSurveys,
              //   showSerialNumber: true,
              //   isTabStyle: false,
              //   hideTabView: true,
              //   selectedSurvey: controller.selectedSurvey.value,
              //   onSelectSurvey: (SurveyDto? selectedSurvey){
              //     controller.selectedSurvey.value = selectedSurvey;
              //   },
              //   onSelectAnswer: (String fieldName, val){
              //     print("fieldName $fieldName: $val");
              //   },
              //   // beforeNext: (answers) async {
              //   //   final result = await controller.modifyAddHouseholdSurveyQuestionOptions(answers);
              //   //   return result;
              //   // },
              //   onSubmit: (selectedGroup, formMap){
              //     print('onSubmit');
              //     controller.submitSurvey(selectedGroup, formMap);
              //   }
              // ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void loadDependentLogics() {
    Get.put(HouseholdSurveyLogic());
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return HouseholdSurveyI18N.getTranslations();
  }
}

/// Customer header: photo, name (age), username and comorbidity icons.
/// Same layout as the app's LayoutCustomerHeader (shown e.g. on Maternal & Child Health).
class _CustomerHeader extends StatelessWidget {
  const _CustomerHeader({required this.item});

  final CustomerDTO item;

  @override
  Widget build(BuildContext context) {
    final Widget fallbackPhoto = SvgPicture.asset(item.genderSvgIcon(), height: 60, width: 60);
    final String age = item.getAgeString().trim();
    final String name = item.getFullName();

    Widget icon(String asset, {double? size}) => Padding(
          padding: const EdgeInsets.only(right: 8.0),
          child: SvgPicture.asset(asset, width: size, height: size),
        );

    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(1.0),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 3,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 6, bottom: 6, right: 4),
          child: Row(
            children: [
              item.hasPhoto
                  ? CachedNetworkImage(
                      imageUrl: item.photo!,
                      imageBuilder: (context, imageProvider) => Container(
                        width: 50,
                        height: 50,
                        margin: const EdgeInsets.only(left: 4),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(image: imageProvider, fit: BoxFit.cover),
                        ),
                      ),
                      placeholder: (context, url) => fallbackPhoto,
                      errorWidget: (context, url, error) => fallbackPhoto,
                    )
                  : fallbackPhoto,
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      age.isNotEmpty ? '$name $age' : name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 16, color: Colors.black),
                    ),
                    Row(
                      children: [
                        Text(
                          DigitConverter.convertToLocalizedNumbers(item.getValidUsername()),
                          style: const TextStyle(fontSize: 13, color: Colors.black),
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                if (item.isDiabetic ?? false) icon('assets/images/ic_diabetic.svg'),
                                if (item.isHypertensive ?? false) icon('assets/images/ic_heart.svg'),
                                if (item.hasAsthma ?? false) icon('assets/images/ic_copd.svg'),
                                if (item.hasCOPD ?? false) icon('assets/images/ic_asthma.svg'),
                                if (item.hasKidneyDisease ?? false) icon('assets/images/ic_ckd.svg'),
                                if (item.hasHeartDisease ?? false) icon('assets/images/ic_heart_disease.svg'),
                                if (item.hasStroke ?? false) icon('assets/images/ic_stroke.svg'),
                                if (item.hasCancer ?? false) icon('assets/images/ic_cancer_dhc.svg'),
                                if (item.hasDisability ?? false) icon('assets/images/ic_disable_dhc.svg'),
                                if (item.hasAnemia ?? false) icon('assets/images/ic_anemia.svg', size: 24),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
