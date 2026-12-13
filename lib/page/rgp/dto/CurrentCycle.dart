class CurrentCycle {
  CurrentCycle({
      this.id, 
      this.uuid, 
      this.householdHealthCardId, 
      this.householdId, 
      this.headMemberId, 
      this.headUserId, 
      this.organizationId, 
      this.surveyId, 
      this.configId, 
      this.chwUserId, 
      this.actionType, 
      this.cycleStatus, 
      this.cycleNumber, 
      this.appliedDurationDays, 
      this.inputDate, 
      this.effectiveStartDate, 
      this.expiryDate, 
      this.healthCardIssueDate, 
      this.healthCardExpireDate, 
      this.healthCardRenewal, 
      this.healthCardNumber, 
      this.healthCardCost, 
      this.daysRemaining, 
      this.activatedAt, 
      this.created,});

  CurrentCycle.fromJson(dynamic json) {
    id = json['id'];
    uuid = json['uuid'];
    householdHealthCardId = json['household_health_card_id'];
    householdId = json['household_id'];
    headMemberId = json['head_member_id'];
    headUserId = json['head_user_id'];
    organizationId = json['organization_id'];
    surveyId = json['survey_id'];
    configId = json['config_id'];
    chwUserId = json['chw_user_id'];
    actionType = json['action_type'];
    cycleStatus = json['cycle_status'];
    cycleNumber = json['cycle_number'];
    appliedDurationDays = json['applied_duration_days'];
    inputDate = json['input_date'];
    effectiveStartDate = json['effective_start_date'];
    expiryDate = json['expiry_date'];
    healthCardIssueDate = json['health_card_issue_date'];
    healthCardExpireDate = json['health_card_expire_date'];
    healthCardRenewal = json['health_card_renewal'];
    healthCardNumber = json['health_card_number'];
    healthCardCost = json['health_card_cost'];
    daysRemaining = json['days_remaining'];
    activatedAt = json['activated_at'];
    created = json['created'];
  }
  int? id;
  String? uuid;
  int? householdHealthCardId;
  int? householdId;
  int? headMemberId;
  int? headUserId;
  int? organizationId;
  int? surveyId;
  int? configId;
  int? chwUserId;
  String? actionType;
  String? cycleStatus;
  int? cycleNumber;
  int? appliedDurationDays;
  String? inputDate;
  String? effectiveStartDate;
  String? expiryDate;
  int? healthCardIssueDate;
  int? healthCardExpireDate;
  bool? healthCardRenewal;
  String? healthCardNumber;
  double? healthCardCost;
  int? daysRemaining;
  int? activatedAt;
  int? created;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['uuid'] = uuid;
    map['household_health_card_id'] = householdHealthCardId;
    map['household_id'] = householdId;
    map['head_member_id'] = headMemberId;
    map['head_user_id'] = headUserId;
    map['organization_id'] = organizationId;
    map['survey_id'] = surveyId;
    map['config_id'] = configId;
    map['chw_user_id'] = chwUserId;
    map['action_type'] = actionType;
    map['cycle_status'] = cycleStatus;
    map['cycle_number'] = cycleNumber;
    map['applied_duration_days'] = appliedDurationDays;
    map['input_date'] = inputDate;
    map['effective_start_date'] = effectiveStartDate;
    map['expiry_date'] = expiryDate;
    map['health_card_issue_date'] = healthCardIssueDate;
    map['health_card_expire_date'] = healthCardExpireDate;
    map['health_card_renewal'] = healthCardRenewal;
    map['health_card_number'] = healthCardNumber;
    map['health_card_cost'] = healthCardCost;
    map['days_remaining'] = daysRemaining;
    map['activated_at'] = activatedAt;
    map['created'] = created;
    return map;
  }

}