import 'CurrentCycle.dart';

class HealthCard {
  final int? id;
  final String? uuid;
  final int? householdId;
  final String? householdNumber;
  final int? headMemberId;
  final String? headMemberUuid;
  final int? headUserId;
  final String? headName;
  final String? headPhone;
  final int? organizationId;
  final String? organizationName;
  final String? status;
  final bool? serviceEnabled;
  final bool? canIssue;
  final bool? canRenew;
  final bool? cardReadOnly;
  final String? firstIssuedDate;
  final int? currentCycleNumber;
  final CurrentCycle? currentCycle;
  final bool? hasQueuedRenewal;
  final int? queuedCyclesCount;
  final dynamic queuedCycle;
  final String? healthCardNumber;
  final double? healthCardCost;
  final int? configuredDurationDays;
  final String? policySource;
  final String? allowedInputDateMin;
  final String? allowedInputDateMax;
  final String? serverDate;

  HealthCard({
    this.id,
    this.uuid,
    this.householdId,
    this.householdNumber,
    this.headMemberId,
    this.headMemberUuid,
    this.headUserId,
    this.headName,
    this.headPhone,
    this.organizationId,
    this.organizationName,
    this.status,
    this.serviceEnabled,
    this.canIssue,
    this.canRenew,
    this.cardReadOnly,
    this.firstIssuedDate,
    this.currentCycleNumber,
    this.currentCycle,
    this.hasQueuedRenewal,
    this.queuedCyclesCount,
    this.queuedCycle,
    this.healthCardNumber,
    this.healthCardCost,
    this.configuredDurationDays,
    this.policySource,
    this.allowedInputDateMin,
    this.allowedInputDateMax,
    this.serverDate,
  });

  factory HealthCard.fromJson(Map<String, dynamic> json) {
    return HealthCard(
      id: json['id'] as int?,
      uuid: json['uuid'] as String?,
      householdId: json['household_id'] as int?,
      householdNumber: json['household_number'] as String?,
      headMemberId: json['head_member_id'] as int?,
      headMemberUuid: json['head_member_uuid'] as String?,
      headUserId: json['head_user_id'] as int?,
      headName: json['head_name'] as String?,
      headPhone: json['head_phone'] as String?,
      organizationId: json['organization_id'] as int?,
      organizationName: json['organization_name'] as String?,
      status: json['status'] as String?,
      serviceEnabled: json['service_enabled'] as bool?,
      canIssue: json['can_issue'] as bool?,
      canRenew: json['can_renew'] as bool?,
      cardReadOnly: json['card_read_only'] as bool?,
      firstIssuedDate: json['first_issued_date'] as String?,
      currentCycleNumber: json['current_cycle_number'] as int?,
      hasQueuedRenewal: json['has_queued_renewal'] as bool?,
      queuedCyclesCount: json['queued_cycles_count'] as int?,
      queuedCycle: json['queued_cycle'],
      healthCardNumber: json['health_card_number'] as String?,
      healthCardCost: (json['health_card_cost'] as num?)?.toDouble(),
      configuredDurationDays: json['configured_duration_days'] as int?,
      policySource: json['policy_source'] as String?,
      allowedInputDateMin: json['allowed_input_date_min'] as String?,
      allowedInputDateMax: json['allowed_input_date_max'] as String?,
      serverDate: json['server_date'] as String?,
      currentCycle: json['current_cycle'] != null ? CurrentCycle.fromJson(json['current_cycle']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'uuid': uuid,
      'household_id': householdId,
      'household_number': householdNumber,
      'head_member_id': headMemberId,
      'head_member_uuid': headMemberUuid,
      'head_user_id': headUserId,
      'head_name': headName,
      'head_phone': headPhone,
      'organization_id': organizationId,
      'organization_name': organizationName,
      'status': status,
      'service_enabled': serviceEnabled,
      'can_issue': canIssue,
      'can_renew': canRenew,
      'card_read_only': cardReadOnly,
      'first_issued_date': firstIssuedDate,
      'current_cycle_number': currentCycleNumber,
      'current_cycle': currentCycle?.toJson(),
      'has_queued_renewal': hasQueuedRenewal,
      'queued_cycles_count': queuedCyclesCount,
      'queued_cycle': queuedCycle,
      'health_card_number': healthCardNumber,
      'health_card_cost': healthCardCost,
      'configured_duration_days': configuredDurationDays,
      'policy_source': policySource,
      'allowed_input_date_min': allowedInputDateMin,
      'allowed_input_date_max': allowedInputDateMax,
      'server_date': serverDate,
    };
  }
}
