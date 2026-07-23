import 'package:flutter/material.dart';

void main() {
  runApp(LabuanBajoApp());
}

class LabuanBajoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yuven Pantas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainTabPage(),
    );
  }
}

class MainTabPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Yuven Pantas'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          bottom: TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              //Menggunakan Icon
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.explore), text: 'Explorer'),
              Tab(icon: Icon(Icons.contact_mail), text: 'Kontak'),
            ],
          ),
        ),
        //Menggunakan TabBarView
        body: TabBarView(
          children: [HalamanPertama(), HalamanKedua(), HalamanKetiga()],
        ),
      ),
    );
  }
}

// ------------------ Halaman Home ------------------
//Menggunakan Stateles
class HalamanPertama extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Welcome to Labuan Bajo Travel Experience!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              //Bagian text
              child: Text(
                'Labuan Bajo adalah surga tersembunyi di ujung barat Flores, terkenal dengan pemandangan alam yang memukau.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
            ),
            SizedBox(height: 20),
            Image.asset(
              'assets/images/labuanbajo.jpg',
              width: 300,
              height: 180,
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------ Halaman Explorer Wisata ------------------
//Menggunakan GridView
class HalamanKedua extends StatelessWidget {
  final List<Map<String, String>> wisata = [
    {
      'nama': 'Pulau Padar',
      'gambar': 'assets/images/pulaupadar.jpg',
      'deskripsi':
          'Pulau Padar terkenal dengan perbukitan curam dan tiga pantai berbeda warna.',
    },
    {
      'nama': 'Pulau Komodo',
      'gambar': 'assets/images/pulaukomodo.jpg',
      'deskripsi':
          'Rumah bagi komodo, dengan keindahan bawah laut yang luar biasa.',
    },
    {
      'nama': 'Pink Beach',
      'gambar': 'assets/images/pinkbeach.jpeg',
      'deskripsi':
          'Pantai unik dengan pasir merah muda dari pecahan karang merah.',
    },
    {
      'nama': 'Gua Batu Cermin',
      'gambar': 'assets/images/guabatucermin.jpg',
      'deskripsi':
          'Gua dengan dinding batu kapur yang memantulkan cahaya seperti cermin.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      //Menggunakan GridView
      child: GridView.builder(
        itemCount: wisata.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 0.8,
        ),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              //Menggunakan Nvigator.Push
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder:
                      (_) => DetailPage(
                        nama: wisata[index]['nama']!,
                        gambar: wisata[index]['gambar']!,
                        deskripsi: wisata[index]['deskripsi']!,
                      ),
                ),
              );
            },
            child: Column(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      wisata[index]['gambar']!,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  wisata[index]['nama']!,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class DetailPage extends StatelessWidget {
  final String nama;
  final String gambar;
  final String deskripsi;

  DetailPage({
    required this.nama,
    required this.gambar,
    required this.deskripsi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(nama), centerTitle: true),
      body: Column(
        children: [
          Image.asset(
            gambar,
            width: double.infinity,
            height: 200,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              deskripsi,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------ Halaman Kontak ------------------

class HalamanKetiga extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Hubungi kami: info@yuventour.com',
            style: TextStyle(fontSize: 18),
          ),
          SizedBox(height: 20),
          Image.asset(
            'assets/images/email.jpg',
            width: 250,
            height: 150,
            fit: BoxFit.cover,
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              DefaultTabController.of(context)?.animateTo(1);
            },
            child: Text('Back to Explorer'),
          ),
        ],
      ),
    );
  }
}
