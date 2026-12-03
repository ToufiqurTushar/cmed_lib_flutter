import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:cmed_lib_flutter/survey/dto/survey_dto.dart';
import 'package:cmed_lib_flutter/survey/survey_manager_widget.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import '../../../common/widget/basic_app_bar.dart';
import '../../../survey/dto/tab_page.dart';
import 'anc_pnc_survey_i18n.dart';
import 'anc_pnc_survey_logic.dart';

class AncPncSurveyView extends RapidView<AncPncSurveyLogic> {
  static String routeName = "/AncPncSurveyView";

  const AncPncSurveyView({super.key});

  @override
  Widget build(BuildContext context) {
    final title = controller.ancPncSurveyArgument.title ?? controller.selectedSurvey.value?.name ?? 'ANC / PNC Survey'.tr;

    List<TabPage> tabContents = [];
    if(controller.ancPncSurveyArgument.isAnc) {
      tabContents= [
        TabPage(id: "t1", title: "1".trDigits, listOfQuestionUid: ['as9_1', 'as9_15', 'as9_16', 'as9_17']),
        TabPage(id: "t2", title: "2".trDigits, listOfQuestionUid: ['as9_18','as9_2', 'as9_3', 'as9_4', 'as9_5']),
        TabPage(id: "t2", title: "3".trDigits, listOfQuestionUid: ['as9_18','as9_2', 'as9_3', 'as9_4', 'as9_5']),
      ];
    } else if(controller.ancPncSurveyArgument.isPnc) {
      tabContents= [
        TabPage(id: "t1", title: "1".trDigits, listOfQuestionUid: ['mch_21_0_is_first_pnc', 'mch_21_1_received_pnc', 'mch_21_2_pnc_service_place', 'mch_21_3_ifa_supplements', 'mch_21_4_calcium_pills', 'mch_21_5_vitamin_a_42d', 'mch_21_6_child_loss_first_month', 'mch_21_7_breastfeeding', 'mch_21_8_complementary_feeding_6_23m', 'mch_21_9_vaccination_0_18m']),
        TabPage(id: "t2", title: "2".trDigits, listOfQuestionUid: ['mch_21_10_ps_heavy_bleeding', 'mch_21_11_ps_fever_chills', 'mch_21_12_ps_chest_pain_breathing', 'mch_21_13_ps_severe_headache_vision', 'mch_21_14_ps_leg_pain_swelling', 'mch_21_90_is_nutrition_counseling', 'mch_21_91_nutrition_counseling_medium']),
        TabPage(id: "t2", title: "3".trDigits, listOfQuestionUid: ['as9_18','as9_2', 'as9_3', 'as9_4', 'as9_5']),
      ];
    } else if(controller.ancPncSurveyArgument.isDeliceryOutcome) {
      tabContents= [
        TabPage(id: "t1", title: "1".trDigits, listOfQuestionUid: ['as9_1', 'as9_15', 'as9_16', 'as9_17']),
        TabPage(id: "t2", title: "2".trDigits, listOfQuestionUid: ['as9_18','as9_2', 'as9_3', 'as9_4', 'as9_5']),
        TabPage(id: "t2", title: "3".trDigits, listOfQuestionUid: ['as9_18','as9_2', 'as9_3', 'as9_4', 'as9_5']),
      ];
    }
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: BasicAppBar(title),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Obx(
              () => controller.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : SurveyManagerWidget(
                      surveys: controller.allSurveys,
                      showSerialNumber: false,
                      isTabStyle: true,
                      tabContents: tabContents,
                      selectedSurvey: controller.selectedSurvey.value,
                      onSelectSurvey: (SurveyDto? selectedSurvey) {
                        controller.selectedSurvey.value = selectedSurvey;
                      },
                      onSelectAnswer: (String fieldName, val) {
                        debugPrint("fieldName $fieldName: $val");
                      },
                      onSubmit: (selectedGroup, formMap) {
                        controller.submitSurvey(selectedGroup, formMap);
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  void loadDependentLogics() {
    Get.put(AncPncSurveyLogic());
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return AncPncSurveyI18N.getTranslations();
  }
}
