import '../../survey/dto/survey_dto.dart';

class MaternalAndChildHealthResponseDto {
  MaternalAndChildHealthResponseDto({
      this.userId, 
      this.memberId, 
      this.profileId, 
      this.householdId, 
      this.eligible, 
      this.ineligibleReason, 
      this.pregnant, 
      this.lactating, 
      this.eligibleForAnc, 
      this.eligibleForDelivery, 
      this.eligibleForPnc, 
      this.pregnancyCycleId, 
      this.cycleNumber, 
      this.cycleStatus, 
      this.lmpDate, 
      this.eddDate, 
      this.gestationalWeeks, 
      this.trimester, 
      this.deliveryDate, 
      this.lactationEndDate, 
      this.pncDaysRemaining, 
      this.ancVisitCount, 
      this.pncVisitCount, 
      this.isFirstPnc, 
      this.bloodGroup, 
      this.obsPara, 
      this.obsGravida, 
      this.obsAlc, 
      this.obsDeliveryType, 
      this.eligibleChildren, 
      this.ancSurveyId, 
      this.deliverySurveyId, 
      this.pncSurveyId, 
      this.ancGroup, 
      this.deliveryGroup,
      this.warnings,
      this.pncGroup,});

  MaternalAndChildHealthResponseDto.fromJson(dynamic json) {
    userId = json['user_id'];
    memberId = json['member_id'];
    profileId = json['profile_id'];
    householdId = json['household_id'];
    eligible = json['eligible'];
    ineligibleReason = json['ineligible_reason'];
    pregnant = json['pregnant'];
    lactating = json['lactating'];
    eligibleForAnc = json['eligible_for_anc'];
    eligibleForDelivery = json['eligible_for_delivery'];
    eligibleForPnc = json['eligible_for_pnc'];
    pregnancyCycleId = json['pregnancy_cycle_id'];
    cycleNumber = json['cycle_number'];
    cycleStatus = json['cycle_status'];
    lmpDate = json['lmp_date'];
    eddDate = json['edd_date'];
    gestationalWeeks = json['gestational_weeks'];
    trimester = json['trimester'];
    deliveryDate = json['delivery_date'];
    lactationEndDate = json['lactation_end_date'];
    pncDaysRemaining = json['pnc_days_remaining'];
    ancVisitCount = json['anc_visit_count'];
    pncVisitCount = json['pnc_visit_count'];
    isFirstPnc = json['is_first_pnc'];
    bloodGroup = json['blood_group'];
    obsPara = json['obs_para'];
    obsGravida = json['obs_gravida'];
    obsAlc = json['obs_alc'];
    obsDeliveryType = json['obs_delivery_type'];
    if (json['eligible_children'] != null) {
      eligibleChildren = [];
      json['eligible_children'].forEach((v) {
        //eligibleChildren?.add(Dynamic.fromJson(v));
      });
    }
    ancSurveyId = json['anc_survey_id'];
    deliverySurveyId = json['delivery_survey_id'];
    pncSurveyId = json['pnc_survey_id'];
    ancGroup = json['anc_group'] != null ? SurveyDto.fromJson(json['anc_group']) : null;
    deliveryGroup = json['delivery_group'] != null ? SurveyDto.fromJson(json['delivery_group']) : null;
    pncGroup = json['pnc_group'] != null ? SurveyDto.fromJson(json['pnc_group']) : null;
    if (json['warnings'] != null) {
      warnings = [];
      json['warnings'].forEach((v) {
        warnings?.add(Warnings.fromJson(v));
      });
    }
  }
  int? userId;
  int? memberId;
  int? profileId;
  int? householdId;
  bool? eligible;
  String? ineligibleReason;
  bool? pregnant;
  bool? lactating;
  bool? eligibleForAnc;
  bool? eligibleForDelivery;
  bool? eligibleForPnc;
  int? pregnancyCycleId;
  int? cycleNumber;
  String? cycleStatus;
  int? lmpDate;
  int? eddDate;
  dynamic gestationalWeeks;
  dynamic trimester;
  int? deliveryDate;
  int? lactationEndDate;
  int? pncDaysRemaining;
  int? ancVisitCount;
  int? pncVisitCount;
  bool? isFirstPnc;
  String? bloodGroup;
  String? obsPara;
  String? obsGravida;
  String? obsAlc;
  String? obsDeliveryType;
  List<dynamic>? eligibleChildren;
  int? ancSurveyId;
  int? deliverySurveyId;
  int? pncSurveyId;
  SurveyDto? ancGroup;
  SurveyDto? deliveryGroup;
  SurveyDto? pncGroup;
  List<Warnings>? warnings;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['user_id'] = userId;
    map['member_id'] = memberId;
    map['profile_id'] = profileId;
    map['household_id'] = householdId;
    map['eligible'] = eligible;
    map['ineligible_reason'] = ineligibleReason;
    map['pregnant'] = pregnant;
    map['lactating'] = lactating;
    map['eligible_for_anc'] = eligibleForAnc;
    map['eligible_for_delivery'] = eligibleForDelivery;
    map['eligible_for_pnc'] = eligibleForPnc;
    map['pregnancy_cycle_id'] = pregnancyCycleId;
    map['cycle_number'] = cycleNumber;
    map['cycle_status'] = cycleStatus;
    map['lmp_date'] = lmpDate;
    map['edd_date'] = eddDate;
    map['gestational_weeks'] = gestationalWeeks;
    map['trimester'] = trimester;
    map['delivery_date'] = deliveryDate;
    map['lactation_end_date'] = lactationEndDate;
    map['pnc_days_remaining'] = pncDaysRemaining;
    map['anc_visit_count'] = ancVisitCount;
    map['pnc_visit_count'] = pncVisitCount;
    map['is_first_pnc'] = isFirstPnc;
    map['blood_group'] = bloodGroup;
    map['obs_para'] = obsPara;
    map['obs_gravida'] = obsGravida;
    map['obs_alc'] = obsAlc;
    map['obs_delivery_type'] = obsDeliveryType;
    if (eligibleChildren != null) {
      map['eligible_children'] = eligibleChildren?.map((v) => v.toJson()).toList();
    }
    map['anc_survey_id'] = ancSurveyId;
    map['delivery_survey_id'] = deliverySurveyId;
    map['pnc_survey_id'] = pncSurveyId;
    map['anc_group'] = ancGroup?.toJson();
    map['delivery_group'] = deliveryGroup?.toJson();
    map['pnc_group'] = pncGroup?.toJson();
    if (warnings != null) {
      map['warnings'] = warnings?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}

class Warnings {
  Warnings({
    this.code,
    this.message,
    this.actionRequired,});

  Warnings.fromJson(dynamic json) {
    code = json['code'];
    message = json['message'];
    actionRequired = json['action_required'];
  }
  String? code;
  String? message;
  String? actionRequired;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['code'] = code;
    map['message'] = message;
    map['action_required'] = actionRequired;
    return map;
  }

}