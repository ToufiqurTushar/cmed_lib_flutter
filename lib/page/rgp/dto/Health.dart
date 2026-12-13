import 'CurrentCycle.dart';

class Health {
  Health({
      this.currentCycle,});

  Health.fromJson(dynamic json) {
    currentCycle = json['current_cycle'] != null ? CurrentCycle.fromJson(json['current_cycle']) : null;
  }
  CurrentCycle? currentCycle;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (currentCycle != null) {
      map['current_cycle'] = currentCycle?.toJson();
    }
    return map;
  }

}