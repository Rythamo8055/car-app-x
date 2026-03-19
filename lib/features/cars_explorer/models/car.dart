class Car {
  final String id;
  final String title;
  final String brand;
  final String description;
  final String imagePath;
  final String price;
  final String speed;
  final String engine;

  const Car({
    required this.id,
    required this.title,
    required this.brand,
    required this.description,
    required this.imagePath,
    required this.price,
    required this.speed,
    required this.engine,
  });
}

const mockCars = [
  Car(
    id: '1',
    title: 'Continental GT',
    brand: 'Bentley',
    description: 'The Bentley Continental GT is a grand tourer providing an unparalleled blend of performance and luxury. It features a stunning design, handcrafted interior, and phenomenal power.',
    imagePath: 'https://freepngimg.com/thumb/car/1-2-car-png-picture.png', // Transparent sports car
    price: '\$240,000',
    speed: '333 km/h',
    engine: 'W12',
  ),
  Car(
    id: '2',
    title: 'F8 Tributo',
    brand: 'Ferrari',
    description: 'The Ferrari F8 Tributo represents the highest expression of the company’s classic two-seater berlinetta. It is a car with unique characteristics and pays homage to the most powerful V8 in Ferrari history.',
    imagePath: 'https://freepngimg.com/thumb/car/4-2-car-png-hd.png', // Transparent sports car
    price: '\$276,000',
    speed: '340 km/h',
    engine: 'V8 Turbo',
  ),
  Car(
    id: '3',
    title: 'Huracán EVO',
    brand: 'Lamborghini',
    description: 'The Huracán EVO is the evolution of the most successful V10-powered Lamborghini ever. It stands out for its ability to anticipate and cater to the driver\'s behavior, expectations and desires.',
    imagePath: 'https://freepngimg.com/thumb/car/3-2-car-png-file.png', // Transparent sports car
    price: '\$208,000',
    speed: '325 km/h',
    engine: 'V10',
  ),
  Car(
    id: '4',
    title: '911 Turbo S',
    brand: 'Porsche',
    description: 'The Porsche 911 Turbo S is the perfect sports car for everyday driving. In addition to a high level of performance, it offers outstanding daily usability.',
    imagePath: 'https://freepngimg.com/thumb/car/2-2-car-transparent.png', // Transparent sports car
    price: '\$216,000',
    speed: '330 km/h',
    engine: 'Flat 6',
  ),
];
