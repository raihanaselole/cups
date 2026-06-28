import 'package:flutter/material.dart';
import '../../models/room_model.dart';
import '../../services/booking_service.dart';

class BookingScreen extends StatefulWidget {
  final RoomModel room;

  const BookingScreen({
    super.key,
    required this.room,
  });

  @override
  State<BookingScreen> createState() =>
      _BookingScreenState();
}

class _BookingScreenState
    extends State<BookingScreen> {

  DateTime? checkIn;
  DateTime? checkOut;

  bool isLoading = false;

  Future<void> createBooking() async {

    if (checkIn == null ||
        checkOut == null) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Pilih tanggal terlebih dahulu",
          ),
        ),
      );

      return;
    }

    try {

      setState(() {
        isLoading = true;
      });

      await BookingService().createBooking(
        roomId: widget.room.id,
        checkIn:
            checkIn!.toIso8601String(),
        checkOut:
            checkOut!.toIso8601String(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Booking berhasil",
          ),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(e.toString()),
        ),
      );

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> pickCheckIn() async {

    DateTime? picked =
        await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate: DateTime(2030),
      initialDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        checkIn = picked;
      });
    }
  }

  Future<void> pickCheckOut() async {

    DateTime? picked =
        await showDatePicker(
      context: context,
      firstDate:
          checkIn ?? DateTime.now(),
      lastDate: DateTime(2030),
      initialDate:
          checkIn ?? DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        checkOut = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text("Booking"),
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Text(
              widget.room.roomName,
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ListTile(
              title: Text(
                checkIn == null
                    ? "Pilih Check In"
                    : checkIn!
                        .toString()
                        .split(' ')[0],
              ),
              trailing: const Icon(
                  Icons.calendar_month),
              onTap: pickCheckIn,
            ),

            const Divider(),

            ListTile(
              title: Text(
                checkOut == null
                    ? "Pilih Check Out"
                    : checkOut!
                        .toString()
                        .split(' ')[0],
              ),
              trailing: const Icon(
                  Icons.calendar_month),
              onTap: pickCheckOut,
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed:
                    isLoading
                        ? null
                        : createBooking,
                child: isLoading
                    ? const CircularProgressIndicator()
                    : const Text(
                        "Booking Sekarang",
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}