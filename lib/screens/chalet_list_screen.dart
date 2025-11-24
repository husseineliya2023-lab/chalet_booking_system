import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/chalet.dart';
import 'chalet_details_screen.dart';
import 'booking_history_screen.dart';

class ChaletListScreen extends StatefulWidget {
  static const routeName = '/chalets';

  const ChaletListScreen({super.key});

  @override
  State<ChaletListScreen> createState() => _ChaletListScreenState();
}

class _ChaletListScreenState extends State<ChaletListScreen> {
  String _searchText = '';

  @override
  Widget build(BuildContext context) {
    final filtered = dummyChalets.where((chalet) {
      if (_searchText.isEmpty) return true;
      final lower = _searchText.toLowerCase();
      return chalet.name.toLowerCase().contains(lower) ||
          chalet.location.toLowerCase().contains(lower);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Available Chalets'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'My Bookings',
            onPressed: () {
              Navigator.pushNamed(context, BookingHistoryScreen.routeName);
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Search by name or location',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                setState(() {
                  _searchText = val;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filtered.length,
              itemBuilder: (ctx, index) {
                final chalet = filtered[index];
                return ChaletListItem(chalet: chalet);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ChaletListItem extends StatelessWidget {
  final Chalet chalet;

  const ChaletListItem({super.key, required this.chalet});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            ChaletDetailsScreen.routeName,
            arguments: chalet,
          );
        },
        child: Row(
          children: [
            SizedBox(
              width: 120,
              height: 100,
              child: Image.network(
                chalet.imageUrl,
                fit: BoxFit.cover,
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      chalet.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.place, size: 16),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            chalet.location,
                            style: const TextStyle(fontSize: 13),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '\$${chalet.pricePerNight.toStringAsFixed(0)} / night',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.group, size: 16),
                        const SizedBox(width: 4),
                        Text('Up to ${chalet.capacity} guests'),
                        const Spacer(),
                        const Icon(Icons.star, size: 16, color: Colors.amber),
                        Text(chalet.rating.toStringAsFixed(1)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
