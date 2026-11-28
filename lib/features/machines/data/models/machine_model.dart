import '../../domain/entities/machine.dart';

class MachineModel extends Machine {
  const MachineModel({
    required super.id,
    required super.name,
    required super.code,
    required super.type,
    required super.status,
    required super.efficiency,
    required super.location,
    super.lastServiced,
  });

  factory MachineModel.fromJson(Map<String, dynamic> json) {
    return MachineModel(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      type: json['type'] as String,
      status: json['status'] as String,
      efficiency: (json['efficiency'] as num).toDouble(),
      location: json['location'] as String,
      lastServiced: json['last_serviced'] != null
          ? DateTime.tryParse(json['last_serviced'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'type': type,
      'status': status,
      'efficiency': efficiency,
      'location': location,
      'last_serviced': lastServiced?.toIso8601String(),
    };
  }
}
