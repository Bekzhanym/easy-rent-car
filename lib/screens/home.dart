import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF451DA0),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Location',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Montserrat',
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          radius: 18,
                          child: Icon(
                            Icons.person,
                            color: const Color(0xFF121212),
                            size: 18,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 11),
                    Row(
                      children: const [
                        Icon(Icons.location_on, color: Colors.white, size: 18),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Kazakhstan, Almaty',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Montserrat',
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    Row(
                      children: [
                        Expanded(
                          child: SearchBar(
                            backgroundColor: const WidgetStatePropertyAll(
                              Colors.white,
                            ),
                            hintText: 'Search',
                            leading: const Icon(
                              Icons.search,
                              color: Colors.black,
                            ),
                            shape: WidgetStatePropertyAll(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  25,
                                ), // радиус
                              ),
                            ),
                            textStyle: const WidgetStatePropertyAll(
                              TextStyle(fontSize: 12, color: Colors.black),
                            ),
                          ),
                        ),
                        const SizedBox(width: 9),
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Icon(
                            Icons.filter_list,
                            color: Color(0xFF451DA0),
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 13),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: const [
                  CategoryItem(icon: Icons.car_crash, label: 'Medium Car'),
                  SizedBox(width: 25),
                  CategoryItem(icon: Icons.car_rental, label: 'Small Car'),
                  SizedBox(width: 25),
                  CategoryItem(icon: Icons.local_taxi, label: 'Large Car'),
                  SizedBox(width: 25),
                  CategoryItem(icon: Icons.directions_car, label: 'SUVs'),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  '136 cars available',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Montserrat',
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 25),
                  itemCount: _cars.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 25),
                  itemBuilder: (context, index) {
                    final car = _cars[index];
                    return CarCard(
                      imagePath: car.imagePath,
                      title: car.title,
                      seats: car.seats,
                      transmission: car.transmission,
                      smallBags: car.smallBags,
                      largeBags: car.largeBags,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryItem extends StatelessWidget {
  const CategoryItem({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: const Color(0xFF121212),
            size: 22,
          ),
        ),
        const SizedBox(height: 5),
        SizedBox(
          width: 70,
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class CarCard extends StatelessWidget {
  const CarCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.seats,
    required this.transmission,
    required this.smallBags,
    required this.largeBags,
  });

  final String imagePath;
  final String title;
  final int seats;
  final String transmission;
  final int smallBags;
  final int largeBags;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 398,
      height: 97,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image(
                image: AssetImage(imagePath),
                width: 84,
                height: 55,
              ),
            ],
          ),
          const SafeArea(child: SizedBox(width: 23)),
          Column(
            children: [
              const SizedBox(height: 7),
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF434343),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            size: 13,
                            color: Color(0xFF434343),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$seats seats',
                            style: const TextStyle(
                              color: Color(0xFF434343),
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Row(
                        children: [
                          const Icon(
                            Icons.settings,
                            size: 13,
                            color: Color(0xFF434343),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            transmission,
                            style: const TextStyle(
                              color: Color(0xFF434343),
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(width: 23),
                  Column(
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.cases,
                            size: 13,
                            color: Color(0xFF434343),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$smallBags Small Bag',
                            style: const TextStyle(
                              color: Color(0xFF434343),
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Row(
                        children: [
                          const Icon(
                            Icons.luggage,
                            size: 13,
                            color: Color(0xFF434343),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            '$largeBags Large Bag',
                            style: const TextStyle(
                              color: Color(0xFF434343),
                              fontSize: 8,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CarItemData {
  const _CarItemData({
    required this.imagePath,
    required this.title,
    required this.seats,
    required this.transmission,
    required this.smallBags,
    required this.largeBags,
  });

  final String imagePath;
  final String title;
  final int seats;
  final String transmission;
  final int smallBags;
  final int largeBags;
}

const List<_CarItemData> _cars = [
  _CarItemData(
    imagePath: 'assets/toyota.png',
    title: 'Toyota Yaris Cross',
    seats: 4,
    transmission: 'Automatic',
    smallBags: 2,
    largeBags: 1,
  ),
  _CarItemData(
    imagePath: 'assets/corolla.png',
    title: 'Toyota Corolla',
    seats: 5,
    transmission: 'Automatic',
    smallBags: 2,
    largeBags: 1,
  ),
];
