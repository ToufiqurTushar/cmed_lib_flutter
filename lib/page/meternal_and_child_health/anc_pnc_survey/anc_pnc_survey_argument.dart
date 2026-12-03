import 'package:cmed_lib_flutter/survey/dto/survey_dto.dart';

class AncPncSurveyArgument {
  AncPncSurveyArgument({
    this.date,
    this.selectedSurvey,
    this.title,
    this.isAnc = false,
    this.isPnc = false,
    this.isDeliceryOutcome = false,
  });

  SurveyDto? selectedSurvey;
  String? date;
  String? title;
  bool isAnc;
  bool isPnc;
  bool isDeliceryOutcome;
}
