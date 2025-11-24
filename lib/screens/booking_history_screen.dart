import 'package:flutter/material.dart';

class BookingHistoryScreen extends StatelessWidget {
  static const routeName = '/booking-history';

  const BookingHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookings = [
      {
        'chalet': 'Sea View Chalet',
        'date': '2025-01-10 → 2025-01-12',
        'status': 'Paid',
        'amount': 240,
      },
      {
        'chalet': 'Mountain Escape',
        'date': '2025-02-01 → 2025-02-03',
        'status': 'Cancelled',
        'amount': 0,
      },
      {
        'chalet': 'Family Getaway',
        'date': '2025-03-05 → 2025-03-06',
        'status': 'Pending Payment',
        'amount': 150,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Booking History'),
      ),
      body: bookings.isEmpty
          ? const Center(
              child: Text('No History Available (prototype data).'),
            )
          : ListView.builder(
              itemCount: bookings.length,
              itemBuilder: (ctx, index) {
                final b = bookings[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.receipt_long),
                    title: Text(b['chalet'].toString()),
                    subtitle: Text(b['date'].toString()),
                    trailing: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          b['status'].toString(),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: b['status'] == 'Paid'
                                ? Colors.green
                                : b['status'] == 'Cancelled'
                                    ? Colors.red
                                    : Colors.orange,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text('\$${b['amount']}'),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
