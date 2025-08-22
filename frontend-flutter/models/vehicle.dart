class Vehicle {
final int id;
final String plate;
final String owner;
final String model;
final String status;
final String? notes;
final String createdAt;
final String updatedAt;

Vehicle({
required this.id,
required this.plate,
required this.owner,
required this.model,
required this.status,
this.notes,
required this.createdAt,
required this.updatedAt,
});

factory Vehicle.fromJson(Map<String, dynamic> json) {
return Vehicle(
id: json['id'] as int,
plate: json['plate'] as String,
owner: json['owner'] as String,
model: json['model'] as String,
status: json['status'] as String,
notes: json['notes'] as String?,
createdAt: json['created_at'] as String,
updatedAt: json['updated_at'] as String,
);
}

Map<String, dynamic> toJson() {
return {
'id': id,
'plate': plate,
'owner': owner,
'model': model,
'status': status,
'notes': notes,
'created_at': createdAt,
'updated_at': updatedAt,
};
}
}

const allowedStatuses = <String>{
'NOT_SERVICED',
'IN_SERVICE',
'SERVICED',
};