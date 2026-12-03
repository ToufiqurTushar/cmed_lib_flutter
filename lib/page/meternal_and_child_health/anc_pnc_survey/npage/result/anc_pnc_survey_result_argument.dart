import 'package:cmed_lib_flutter/survey/dto/survey_dto.dart';
import 'package:cmed_lib_flutter/survey/dto/survey_item_dto.dart';

class AncPncSurveyResultArgument {
  AncPncSurveyResultArgument({
    this.isFromHistory,
    this.selectedSurveyResult,
    this.selectedSurvey,
    this.title,
  });

  bool? isFromHistory;
  SurveyResultItemDto? selectedSurveyResult;
  SurveyDto? selectedSurvey;
  String? title;
}
