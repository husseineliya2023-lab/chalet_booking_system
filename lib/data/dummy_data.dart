import '../models/chalet.dart';

final List<Chalet> dummyChalets = [
  Chalet(
    id: 'c1',
    name: 'Sea View Chalet',
    location: 'Byblos, Lebanon',
    pricePerNight: 120,
    capacity: 4,
    imageUrl:
        'https://images.pexels.com/photos/261102/pexels-photo-261102.jpeg',
    description:
        'Modern chalet with amazing sea view, 2 bedrooms, Wi-Fi, and parking.',
    rating: 4.6,
  ),
  Chalet(
    id: 'c2',
    name: 'Mountain Escape',
    location: 'Faraya, Lebanon',
    pricePerNight: 200,
    capacity: 6,
    imageUrl:
        'https://images.pexels.com/photos/276724/pexels-photo-276724.jpeg',
    description:
        'Cozy chalet in the mountains, fireplace included, perfect for winter.',
    rating: 4.9,
  ),
  Chalet(
    id: 'c3',
    name: 'Family Getaway',
    location: 'Jounieh, Lebanon',
    pricePerNight: 150,
    capacity: 5,
    imageUrl:
        'https://images.pexels.com/photos/462235/pexels-photo-462235.jpeg',
    description:
        'Family-friendly chalet near the coast with garden and BBQ area.',
    rating: 4.3,
  ),
];
