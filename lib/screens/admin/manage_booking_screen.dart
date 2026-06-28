import 'package:flutter/material.dart';
import '../../models/booking_model.dart';
import '../../services/admin_booking_service.dart';

class ManageBookingScreen extends StatefulWidget {
  const ManageBookingScreen({super.key});

  @override
  State<ManageBookingScreen> createState() =>
      _ManageBookingScreenState();
}

class _ManageBookingScreenState extends State<ManageBookingScreen> {

  List<BookingModel> bookings = [];
  bool isLoading = true;

  Future<void> loadBookings() async {
    try {
      final response =
          await AdminBookingService().getAllBookings();

      bookings = (response.data as List)
          .map((e) => BookingModel.fromJson(e))
          .toList();

    } catch (e) {
      debugPrint(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Management Booking"),
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: bookings.length,
              itemBuilder: (context, index) {

                final b = bookings[index];

                return Card(
                  margin: const EdgeInsets.all(12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          "Booking #${b.id}",
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        Text("User ID: ${b.userId}"),
                        Text("Room ID: ${b.roomId}"),
                        Text("Check In: ${b.checkIn}"),
                        Text("Check Out: ${b.checkOut}"),

                        const SizedBox(height: 8),

                        Text(
                          "Booking Status: ${b.bookingStatus}",
                        ),

                        Text(
                          "Payment Status: ${b.paymentStatus}",
                        ),

                        const SizedBox(height: 8),

                        Text(
                          "Total: Rp ${b.totalPrice.toStringAsFixed(0)}",
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}