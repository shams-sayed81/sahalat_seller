class MaintenanceTicket {
  final String id;
  final String equipmentName;
  final String clientName;
  final String assignedTech;
  final String priority; // عاجل, عالي, عادي
  final String status; // جديد, معين, قيد التنفيذ, مكتمل
  final String requestDate;
  final String description;

  const MaintenanceTicket({
    required this.id,
    required this.equipmentName,
    required this.clientName,
    required this.assignedTech,
    required this.priority,
    required this.status,
    required this.requestDate,
    required this.description,
  });

  MaintenanceTicket copyWith({
    String? id,
    String? equipmentName,
    String? clientName,
    String? assignedTech,
    String? priority,
    String? status,
    String? requestDate,
    String? description,
  }) {
    return MaintenanceTicket(
      id: id ?? this.id,
      equipmentName: equipmentName ?? this.equipmentName,
      clientName: clientName ?? this.clientName,
      assignedTech: assignedTech ?? this.assignedTech,
      priority: priority ?? this.priority,
      status: status ?? this.status,
      requestDate: requestDate ?? this.requestDate,
      description: description ?? this.description,
    );
  }
}

class MaintenanceContract {
  final String id;
  final String clientName;
  final String equipmentName;
  final double contractValue;
  final String startDate;
  final String endDate;
  final String status; // نشط, منتهي

  const MaintenanceContract({
    required this.id,
    required this.clientName,
    required this.equipmentName,
    required this.contractValue,
    required this.startDate,
    required this.endDate,
    required this.status,
  });
}
