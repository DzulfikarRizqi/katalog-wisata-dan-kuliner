import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Map<String, dynamic>> wisata = [
    {
      "name": "Jatim Park",
      "image": "images/jatim_park.jpeg",
      "rating": 4.6,
      "ticketPrice": "Rp 140.000",
    },
    {
      "name": "Coban Rondo",
      "image": "images/jatim_park.jpeg",
      "rating": 5.0,
      "ticketPrice": "Rp 30.000",
    },
    {
      "name": "Museum Angkut",
      "image": "images/jatim_park.jpeg",
      "rating": 4.7,
      "ticketPrice": "Rp 110.000",
    },
    {
      "name": "Batu Night Spectacular",
      "image": "images/jatim_park.jpeg",
      "rating": 4.5,
      "ticketPrice": "Rp 45.000",
    },
    {
      "name": "BALOGA (Batu Love Garden)",
      "image": "images/jatim_park.jpeg",
      "rating": 4.6,
      "ticketPrice": "Rp 90.000",
    },
  ];

  final List<Map<String, dynamic>> kuliner = [
    {
      "name": "Wisata Warung Wareg",
      // "image": "assets/pantai.jpg",
      "rating": 4.5,
      "priceRange": "Rp 20.000 - Rp 50.000",
    },
    {
      "name": "Warung Bethania Batu",
      // "image": "assets/pantai.jpg",
      "rating": 4.7,
      "priceRange": "Rp 30.000 - Rp 60.000",
    },
    {
      "name": "Mesir Restaurant",
      // "image": "assets/pantai.jpg",
      "rating": 4.6,
      "priceRange": "Rp 15.000 - Rp 40.000",
    },
    {
      "name": "Pondok Desa Traditional Restoran Batu",
      // "image": "assets/pantai.jpg",
      "rating": 4.8,
      "priceRange": "Rp 25.000 - Rp 55.000",
    },
    {
      "name": "Wisata Kuliner Alun Alun Batu",
      // "image": "assets/pantai.jpg",
      "rating": 4.5,
      "priceRange": "Rp 10.000 - Rp 30.000",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: DefaultTabController(
        length: 2,
        child: Scaffold(
          appBar: AppBar(
            title: Text(
              'Aplikasi Katalog Wisata dan Kuliner',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w400,
                color: Colors.white,
              ),
            ),
            centerTitle: true,
            backgroundColor: Colors.blue,
            bottom: TabBar(
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,

              indicatorColor: Colors.white,
              indicatorWeight: 3,

              tabs: [
                Tab(text: 'Wisata', icon: Icon(Icons.place_outlined)),
                Tab(text: 'Kuliner', icon: Icon(Icons.restaurant)),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              ListView.builder(
                itemCount: wisata.length,
                itemBuilder: (context, index) {
                  final item = wisata[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar
                        Container(
                          width: double.infinity,
                          height: 200,
                          color: Colors.grey[300],
                          child: Image.asset(
                            item['image'], // Mengambil value dari key "image" di list wisata
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                ),
                              );
                            },
                          ),
                        ),
                        // Konten
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text('Rating: ⭐ ${item['rating']}'),
                              Text('Harga Tiket: ${item['ticketPrice']}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              ListView.builder(
                itemCount: kuliner.length,
                itemBuilder: (context, index) {
                  final item = kuliner[index];
                  return Card(
                    margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Gambar
                        Container(
                          width: double.infinity,
                          height: 200,
                          color: Colors.grey[300],
                          child: Image.network(
                            'https://picsum.photos/400/200?random=${index + 10}',
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Center(
                                child: Icon(
                                  Icons.image_not_supported,
                                  size: 50,
                                ),
                              );
                            },
                          ),
                        ),
                        // Konten
                        Padding(
                          padding: EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item['name'],
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 8),
                              Text('Rating: ⭐ ${item['rating']}'),
                              Text('Harga: ${item['priceRange']}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
