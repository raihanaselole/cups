import 'package:flutter/material.dart';
import '../../models/booking_model.dart';
import '../../services/booking_service.dart';
import '../../services/payment_service.dart';
import 'midtrans_payment_screen.dart';

class MyBookingScreen extends StatefulWidget {
  const MyBookingScreen({super.key});

  @override
  State<MyBookingScreen> createState() =>
      _MyBookingScreenState();
}

class _MyBookingScreenState
    extends State<MyBookingScreen> {

  List<BookingModel> bookings = [];

  bool isLoading = true;

  Future<void> loadBookings() async {

    try {

      final response =
          await BookingService()
              .getMyBookings();

      List data = response.data;

      bookings = data
          .map(
            (e) =>
                BookingModel.fromJson(e),
          )
          .toList();

    } catch (e) {

      debugPrint(e.toString());

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> payNow(int bookingId) async {

    try {

      final result =
          await PaymentService()
              .createPayment(bookingId);

      print(result);

      final String redirectUrl =
          result['redirect_url'];

      if (!mounted) return;

      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              MidtransPaymentScreen(
            paymentUrl: redirectUrl,
          ),
        ),
      );

      loadBookings();

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  Color getStatusColor(String status) {

    switch (status.toLowerCase()) {

      case 'approved':
        return Colors.green;

      case 'pending':
        return Colors.orange;

      case 'rejected':
        return Colors.red;

      case 'completed':
        return Colors.blue;

      default:
        return Colors.grey;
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
        title: const Text(
          "My Bookings",
        ),
      ),

      body: RefreshIndicator(

        onRefresh: loadBookings,

        child: isLoading

            ? const Center(
                child:
                    CircularProgressIndicator(),
              )

            : bookings.isEmpty

                ? ListView(
                    children: const [
                      SizedBox(
                        height: 300,
                      ),
                      Center(
                        child: Text(
                          "Belum ada booking",
                        ),
                      ),
                    ],
                  )

                : ListView.builder(
                    itemCount:
                        bookings.length,

                    itemBuilder:
                        (context, index) {

                      final booking =
                          bookings[index];

                      return Card(

                        margin:
                            const EdgeInsets
                                .all(12),

                        elevation: 4,

                        child: Padding(

                          padding:
                              const EdgeInsets
                                  .all(16),

                          child: Column(

                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                            children: [

                              Text(
                                "Booking #${booking.id}",
                                style:
                                    const TextStyle(
                                  fontSize: 18,
                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 10),

                              Text(
                                "Check In : ${booking.checkIn}",
                              ),

                              Text(
                                "Check Out : ${booking.checkOut}",
                              ),

                              const SizedBox(
                                  height: 10),

                              Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),

                                decoration:
                                    BoxDecoration(
                                  color:
                                      getStatusColor(
                                              booking
                                                  .bookingStatus)
                                          .withOpacity(
                                              0.15),

                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                              20),
                                ),

                                child: Text(
                                  booking
                                      .bookingStatus
                                      .toUpperCase(),

                                  style:
                                      TextStyle(
                                    color:
                                        getStatusColor(
                                            booking
                                                .bookingStatus),

                                    fontWeight:
                                        FontWeight
                                            .bold,
                                  ),
                                ),
                              ),

                              const SizedBox(
                                  height: 8),

                              Text(
                                "Payment : ${booking.paymentStatus}",
                              ),

                              const SizedBox(
                                  height: 12),

                              Text(
                                "Rp ${booking.totalPrice.toStringAsFixed(0)}",

                                style:
                                    const TextStyle(
                                  color:
                                      Colors.green,

                                  fontSize: 18,

                                  fontWeight:
                                      FontWeight
                                          .bold,
                                ),
                              ),

                              const SizedBox(
                                  height: 15),

                              if (booking.paymentStatus !=
                                  "paid")
                                SizedBox(
                                  width:
                                      double.infinity,

                                  child:
                                      ElevatedButton
                                          .icon(
                                    icon:
                                        const Icon(
                                      Icons.payment,
                                    ),

                                    onPressed: () {
                                      payNow(
                                          booking
                                              .id);
                                    },

                                    label:
                                        const Text(
                                      "Pay Now",
                                    ),
                                  ),
                                ),

                              if (booking.paymentStatus ==
                                  "paid")
                                SizedBox(
                                  width:
                                      double.infinity,

                                  child:
                                      ElevatedButton
                                          .icon(
                                    onPressed:
                                        null,

                                    icon:
                                        const Icon(
                                      Icons
                                          .check_circle,
                                    ),

                                    label:
                                        const Text(
                                      "Already Paid",
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}