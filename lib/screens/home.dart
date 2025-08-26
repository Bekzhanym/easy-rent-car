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
                children: [
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.car_crash,
                          color: Color(0xFF121212),
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const SizedBox(
                        width: 70, // фикс ширина под текст
                        child: Text(
                          'Medium Car',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 25),
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.car_rental,
                          color: Color(0xFF121212),
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Small Car',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 25),
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.local_taxi,
                          color: Color(0xFF121212),
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'Large Car',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 25),
                  Column(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.directions_car,
                          color: Color(0xFF121212),
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const SizedBox(
                        width: 70,
                        child: Text(
                          'SUVs',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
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
                child: ListView(
                  padding: const EdgeInsets.all(25),
                  scrollDirection: Axis.vertical,
                  children: <Widget>[
                    Container(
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
                                image: AssetImage('assets/toyota.png'),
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
                                'Toyota Yaris  Cross',
                                style: TextStyle(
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
                                          Icon(
                                            Icons.person,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '4 seats',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.settings,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            'Automatic',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.cases,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '2 Small Bag',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.luggage,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '1 Large Bag',
                                            style: TextStyle(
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
                    ),
                    const SizedBox(height: 25),
                    Container(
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
                                image: AssetImage('assets/corolla.png'),
                                width: 84,
                                height: 55,
                              ),
                            ],
                          ),
                          const SafeArea(child: SizedBox(width: 25)),
                          Column(
                            children: [
                              const SizedBox(height: 7),
                              Text(
                                'Toyota Yaris  Cross',
                                style: TextStyle(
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
                                          Icon(
                                            Icons.person,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '5 seats',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.settings,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            'Automatic',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.cases,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '2 Small Bag',
                                            style: TextStyle(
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
                                          Icon(
                                            Icons.luggage,
                                            size: 13,
                                            color: Color(0xFF434343),
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            '1 Large Bag',
                                            style: TextStyle(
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
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
