class Machine {
  final String id;
  final String name;
  final String code;
  final String type;
  final String status; // 'Running', 'Idle', 'Maintenance', 'Offline'
  final double efficiency;
  final String location;
  final DateTime? lastServiced;

  const Machine({
    required this.id,
    required this.name,
    required this.code,
    required this.type,
    required this.status,
    required this.efficiency,
    required this.location,
    this.lastServiced,
  });
}
