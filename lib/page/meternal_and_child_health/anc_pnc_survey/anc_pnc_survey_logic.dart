import 'package:cmed_lib_flutter/common/api/api_url.dart';
import 'package:cmed_lib_flutter/common/api/app_http.dart';
import 'package:cmed_lib_flutter/common/helper/toast_utils.dart';
import 'package:cmed_lib_flutter/survey/dto/survey_dto.dart';
import 'package:cmed_lib_flutter/survey/dto/survey_item_dto.dart';
import 'package:flutter_rapid/flutter_rapid.dart';
import '../../../common/base/base_logic.dart';
import 'anc_pnc_survey_argument.dart';
import 'npage/result/anc_pnc_survey_result_argument.dart';
import 'npage/result/anc_pnc_survey_result_view.dart';

class AncPncSurveyLogic extends BaseLogic {
  var allSurveys = <SurveyDto>[].obs;
  var selectedSurvey = Rxn<SurveyDto>();
  var ancPncSurveyArgument = AncPncSurveyArgument();

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is AncPncSurveyArgument) {
      ancPncSurveyArgument = args;
      selectedSurvey.value = ancPncSurveyArgument.selectedSurvey;
    } else if (args is SurveyDto) {
      selectedSurvey.value = args;
      ancPncSurveyArgument = AncPncSurveyArgument(selectedSurvey: args);
    }

    if (selectedSurvey.value != null) {
      allSurveys.assignAll([selectedSurvey.value!]);
    }
  }

  void submitSurvey(SurveyDto selectedSurveyDto, Map<String, dynamic> formMap) {
    final surveyResultData = SurveyResultItemDto(
      surveyId: selectedSurveyDto.id,
      userId: customer.value.userId,
      surveyName: selectedSurveyDto.name,
      surveyOn: DateTime.now().millisecondsSinceEpoch,
      inputs: formMap,
    );
    globalState.showBusy();
    Get.find<HttpProvider>().POST(ApiUrl.postSurveyUrl(), surveyResultData.toJson()).then((response) {
      globalState.hideBusy();
      isLoading.value = false;
      if (response.isOk) {
        final surveyResultItemDto = SurveyResultItemDto.fromJson(response.body);
        Future.delayed(Duration.zero, () async {
          Get.offNamed(
            AncPncSurveyResultView.routeName,
            arguments: AncPncSurveyResultArgument(
              isFromHistory: false,
              selectedSurveyResult: surveyResultItemDto,
              selectedSurvey: selectedSurveyDto,
              title: ancPncSurveyArgument.title,
            ),
          );
        });
      } else if (response.statusCode == 400) {
        ShowToast.error(response.body.toString().tr);
      }
    });
  }
}
