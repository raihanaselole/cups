class RoomModel {
  final int id;
  final String roomName;
  final String roomNumber;
  final double price;
  final int capacity;
  final String description;
  final String? image;
  final String status;

  RoomModel({
    required this.id,
    required this.roomName,
    required this.roomNumber,
    required this.price,
    required this.capacity,
    required this.description,
    this.image,
    required this.status,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'],
      roomName: json['room_name'],
      roomNumber: json['room_number'],
      price: double.parse(json['price'].toString()),
      capacity: json['capacity'],
      description: json['description'] ?? '',
      image: json['image'],
      status: json['status'],
    );
  }
}