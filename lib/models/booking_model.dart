class BookingModel {
  final int id;

  // relation id (WAJIB untuk admin screen)
  final int? userId;
  final int? roomId;

  final String checkIn;
  final String checkOut;

  final String bookingStatus;
  final String paymentStatus;

  final double totalPrice;

  BookingModel({
    required this.id,
    this.userId,
    this.roomId,
    required this.checkIn,
    required this.checkOut,
    required this.bookingStatus,
    required this.paymentStatus,
    required this.totalPrice,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? 0,

      // penting: nullable biar tidak crash
      userId: json['user_id'],
      roomId: json['room_id'],

      checkIn: json['check_in'] ?? '',
      checkOut: json['check_out'] ?? '',

      bookingStatus: json['booking_status'] ?? 'pending',
      paymentStatus: json['payment_status'] ?? 'pending',

      totalPrice: double.tryParse(
            json['total_price'].toString(),
          ) ??
          0.0,
    );
  }
}