import 'package:cmed_lib_flutter/common/helper/date_utils.dart';
import 'package:cmed_lib_flutter/common/helper/utils.dart';
import 'package:cmed_lib_flutter/survey/widget/item_survey_result.dart';
import 'package:flutter_rapid/flutter_rapid.dart';

import '../../../../../common/widget/basic_app_bar.dart';
import '../result/anc_pnc_survey_result_argument.dart';
import '../result/anc_pnc_survey_result_view.dart';
import 'anc_pnc_survey_history_list_logic.dart';

class AncPncSurveyHistoryListView extends RapidView<AncPncSurveyHistoryListLogic> {
  static const routeName = '/AncPncSurveyHistoryListView';
  final bool showAppTitle;

  const AncPncSurveyHistoryListView({super.key, this.showAppTitle = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: showAppTitle ? BasicAppBar('ANC / PNC Survey'.tr) : null,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Obx(
              () => buildListContainer(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildListContainer(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListView.builder(
            itemCount: controller.surveyResultList.length,
            itemBuilder: (context, index) {
              final surveyDto = controller.surveyResultList[index];
              final title = surveyDto.surveyName?.tr ?? '';
              final subtitle = surveyDto.result?.status?.tr ?? '';
              final date = CustomDateUtils.format(
                surveyDto.surveyOn ?? DateTime.now().millisecondsSinceEpoch,
                format: CustomDateUtils.HH_MM_A_DD_MMM_YYYY,
              ).trDigit();
              return SurveyResultItemWidget(
                context: context,
                title: title,
                subtitle: subtitle,
                color: (surveyDto.result?.colorCode ?? '#000000').toColor(),
                serverImage: surveyDto.icon ?? 'assets/images/ic_healthydays.svg',
                defaultImage: surveyDto.icon ?? 'assets/images/ic_healthydays.svg',
                date: date,
                onTap: () {
                  Get.toNamed(
                    AncPncSurveyResultView.routeName,
                    arguments: AncPncSurveyResultArgument(
                      isFromHistory: true,
                      selectedSurveyResult: surveyDto,
                    ),
                  );
                },
              );
            },
          ),
        ),
        Visibility(
          visible: !controller.globalState.isSystemBusy.value &&
              controller.surveyResultList.isEmpty,
          child: Align(
            alignment: Alignment.center,
            child: Text('Empty'.tr),
          ),
        ),
      ],
    );
  }

  @override
  Map<String, Map<String, String>> getI18n() {
    return {};
  }

  @override
  String getRouteName() {
    return routeName;
  }

  @override
  void loadDependentLogics() {
    Get.lazyPut<AncPncSurveyHistoryListLogic>(() => AncPncSurveyHistoryListLogic());
  }
}
