import '../models/chalet.dart';
import 'dummy_data.dart';

// List of chalets managed by the owner (start with dummy data)
final List<Chalet> ownerChalets = [...dummyChalets];

class OwnerBooking {
  final String id;
  final String chaletName;
  final String customerName;
  final String phone;
  final String dateFrom;
  final String dateTo;
  final double amount;
  final String status;
  final String notes;

  OwnerBooking({
    required this.id,
    required this.chaletName,
    required this.customerName,
    required this.phone,
    required this.dateFrom,
    required this.dateTo,
    required this.amount,
    required this.status,
    required this.notes,
  });
}

final List<OwnerBooking> ownerBookings = [];
