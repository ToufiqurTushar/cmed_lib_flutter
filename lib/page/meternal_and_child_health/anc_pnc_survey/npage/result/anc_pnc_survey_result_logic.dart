import 'package:cmed_lib_flutter/survey/dto/survey_item_dto.dart';
import 'package:flutter_rapid/flutter_rapid.dart';

import '../../../../../common/base/base_logic.dart';
import '../../anc_pnc_survey_argument.dart';
import '../../anc_pnc_survey_view.dart';
import 'anc_pnc_survey_result_argument.dart';

class AncPncSurveyResultLogic extends BaseLogic {
  final isHistoryView = false.obs;
  final selectedSurveyResult = SurveyResultItemDto().obs;
  var ancPncSurveyResultArgument = AncPncSurveyResultArgument();

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is AncPncSurveyResultArgument) {
      ancPncSurveyResultArgument = Get.arguments as AncPncSurveyResultArgument;
      isHistoryView.value = ancPncSurveyResultArgument.isFromHistory ?? false;
      selectedSurveyResult.value =
          ancPncSurveyResultArgument.selectedSurveyResult ?? SurveyResultItemDto();
    }
  }

  void remeasure() {
    Get.offNamed(
      AncPncSurveyView.routeName,
      arguments: AncPncSurveyArgument(
        selectedSurvey: ancPncSurveyResultArgument.selectedSurvey,
        title: ancPncSurveyResultArgument.title,
      ),
    );
  }
}
