import 'package:flutter/material.dart';

import '../data/owner_data.dart';
import '../models/chalet.dart';

class OwnerDashboard extends StatefulWidget {
  static const routeName = '/owner-dashboard';

  const OwnerDashboard({super.key});

  @override
  State<OwnerDashboard> createState() => _OwnerDashboardState();
}

class _OwnerDashboardState extends State<OwnerDashboard>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Chalet Owner Dashboard'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home_work), text: 'My Chalets'),
              Tab(icon: Icon(Icons.add_box), text: 'Manual Booking'),
              Tab(icon: Icon(Icons.receipt_long), text: 'Bookings'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _MyChaletsTab(),
            _ManualBookingTab(),
            _BookingsTab(),
          ],
        ),
      ),
    );
  }
}

class _MyChaletsTab extends StatefulWidget {
  const _MyChaletsTab();

  @override
  State<_MyChaletsTab> createState() => _MyChaletsTabState();
}

class _MyChaletsTabState extends State<_MyChaletsTab> {
  void _openChaletForm({Chalet? chalet, int? index}) {
    final nameController =
        TextEditingController(text: chalet != null ? chalet.name : '');
    final locationController =
        TextEditingController(text: chalet != null ? chalet.location : '');
    final priceController = TextEditingController(
        text: chalet != null ? chalet.pricePerNight.toString() : '');
    final capacityController = TextEditingController(
        text: chalet != null ? chalet.capacity.toString() : '');
    final imageController =
        TextEditingController(text: chalet != null ? chalet.imageUrl : '');
    final descController =
        TextEditingController(text: chalet != null ? chalet.description : '');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(chalet == null ? 'Add Chalet' : 'Edit Chalet'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: locationController,
                decoration: const InputDecoration(labelText: 'Location'),
              ),
              TextField(
                controller: priceController,
                decoration: const InputDecoration(labelText: 'Price per night'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: capacityController,
                decoration: const InputDecoration(labelText: 'Capacity'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: imageController,
                decoration:
                    const InputDecoration(labelText: 'Image URL (optional)'),
              ),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'Description'),
                maxLines: 2,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              final name = nameController.text.trim();
              if (name.isEmpty) return;
              final loc = locationController.text.trim();
              final price = double.tryParse(priceController.text.trim()) ?? 0;
              final cap = int.tryParse(capacityController.text.trim()) ?? 1;
              final img = imageController.text.trim().isEmpty
                  ? 'https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg'
                  : imageController.text.trim();
              final desc = descController.text.trim().isEmpty
                  ? 'No description.'
                  : descController.text.trim();

              final newChalet = Chalet(
                id: chalet?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
                name: name,
                location: loc,
                pricePerNight: price,
                capacity: cap,
                imageUrl: img,
                description: desc,
                rating: chalet?.rating ?? 4.5,
              );

              setState(() {
                if (index != null) {
                  ownerChalets[index] = newChalet;
                } else {
                  ownerChalets.add(newChalet);
                }
              });

              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openChaletForm(),
        child: const Icon(Icons.add),
      ),
      body: ownerChalets.isEmpty
          ? const Center(
              child: Text('No chalets yet. Add one!'),
            )
          : ListView.builder(
              itemCount: ownerChalets.length,
              itemBuilder: (ctx, index) {
                final chalet = ownerChalets[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.home_work_outlined),
                    title: Text(chalet.name),
                    subtitle: Text(
                        '${chalet.location} • \$${chalet.pricePerNight.toStringAsFixed(0)} / night'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () =>
                              _openChaletForm(chalet: chalet, index: index),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () {
                            setState(() {
                              ownerChalets.removeAt(index);
                            });
                          },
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

class _ManualBookingTab extends StatefulWidget {
  const _ManualBookingTab();

  @override
  State<_ManualBookingTab> createState() => _ManualBookingTabState();
}

class _ManualBookingTabState extends State<_ManualBookingTab> {
  final _formKey = GlobalKey<FormState>();
  Chalet? _selectedChalet;
  String _customerName = '';
  String _phone = '';
  String _dateFrom = '';
  String _dateTo = '';
  String _amount = '';
  String _status = 'Pending';
  String _notes = '';

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedChalet == null) return;
      _formKey.currentState!.save();

      ownerBookings.add(
        OwnerBooking(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          chaletName: _selectedChalet!.name,
          customerName: _customerName,
          phone: _phone,
          dateFrom: _dateFrom,
          dateTo: _dateTo,
          amount: double.tryParse(_amount) ?? 0,
          status: _status,
          notes: _notes,
        ),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Manual booking added (prototype).')),
      );

      _formKey.currentState!.reset();
      setState(() {
        _selectedChalet = null;
        _status = 'Pending';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                DropdownButtonFormField<Chalet>(
                  value: _selectedChalet,
                  decoration: const InputDecoration(
                    labelText: 'Chalet',
                    prefixIcon: Icon(Icons.home_work),
                  ),
                  items: ownerChalets
                      .map(
                        (c) => DropdownMenuItem(
                          value: c,
                          child: Text(c.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedChalet = value;
                    });
                  },
                  validator: (val) {
                    if (val == null) return 'Please select a chalet';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Customer Name',
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter customer name';
                    }
                    return null;
                  },
                  onSaved: (val) => _customerName = val!.trim(),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Phone',
                    prefixIcon: Icon(Icons.phone),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter phone';
                    }
                    return null;
                  },
                  onSaved: (val) => _phone = val!.trim(),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Date From (e.g. 2025-01-10)',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter start date';
                    }
                    return null;
                  },
                  onSaved: (val) => _dateFrom = val!.trim(),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Date To (e.g. 2025-01-12)',
                    prefixIcon: Icon(Icons.calendar_today_outlined),
                  ),
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter end date';
                    }
                    return null;
                  },
                  onSaved: (val) => _dateTo = val!.trim(),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Amount',
                    prefixIcon: Icon(Icons.attach_money),
                  ),
                  keyboardType: TextInputType.number,
                  validator: (val) {
                    if (val == null || val.isEmpty) {
                      return 'Please enter amount';
                    }
                    return null;
                  },
                  onSaved: (val) => _amount = val!.trim(),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _status,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    prefixIcon: Icon(Icons.flag),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'Pending',
                      child: Text('Pending'),
                    ),
                    DropdownMenuItem(
                      value: 'Confirmed',
                      child: Text('Confirmed'),
                    ),
                    DropdownMenuItem(
                      value: 'Paid',
                      child: Text('Paid'),
                    ),
                  ],
                  onChanged: (val) {
                    setState(() {
                      _status = val ?? 'Pending';
                    });
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    prefixIcon: Icon(Icons.note),
                  ),
                  maxLines: 2,
                  onSaved: (val) => _notes = val?.trim() ?? '',
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Create Booking'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BookingsTab extends StatefulWidget {
  const _BookingsTab();

  @override
  State<_BookingsTab> createState() => _BookingsTabState();
}

class _BookingsTabState extends State<_BookingsTab> {
  @override
  Widget build(BuildContext context) {
    return ownerBookings.isEmpty
        ? const Center(
            child: Text('No manual bookings yet.'),
          )
        : ListView.builder(
            itemCount: ownerBookings.length,
            itemBuilder: (ctx, index) {
              final b = ownerBookings[index];
              return Card(
                margin:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: ListTile(
                  leading: const Icon(Icons.event_available),
                  title: Text(b.chaletName),
                  subtitle: Text(
                    '${b.customerName} • ${b.dateFrom} → ${b.dateTo}\n${b.phone}',
                  ),
                  isThreeLine: true,
                  trailing: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        b.status,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: b.status == 'Paid'
                              ? Colors.green
                              : b.status == 'Confirmed'
                                  ? Colors.blue
                                  : Colors.orange,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('\$${b.amount.toStringAsFixed(0)}'),
                    ],
                  ),
                ),
              );
            },
          );
  }
}
