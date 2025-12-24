import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Praktikum2Gabungan(),
    );
  }
}

class Praktikum2Gabungan extends StatelessWidget {
  const Praktikum2Gabungan({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 2 - Responsive & Adaptive UI'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ================= PRAKTIKUM 2.1 =================
            sectionTitle("2.1 MediaQuery (Ukuran Layar)"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Lebar layar: ${width.toInt()} px',
                  style: const TextStyle(fontSize: 18),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= PRAKTIKUM 2.2 =================
            sectionTitle("2.2 Responsif Dasar (Column ↔ Row)"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: width < 600
                    ? Column(children: buildBoxes())
                    : Row(children: buildBoxes()),
              ),
            ),

            const SizedBox(height: 24),

            // ================= PRAKTIKUM 2.3 =================
            sectionTitle("2.3 LayoutBuilder (Responsif Lokal)"),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 500) {
                      return Column(children: buildLocalItems());
                    } else {
                      return Row(children: buildLocalItems());
                    }
                  },
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= PRAKTIKUM 2.4 =================
            sectionTitle("2.4 Grid Adaptif"),
            SizedBox(
              height: 300,
              child: GridView.extent(
                maxCrossAxisExtent: 200,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: List.generate(
                  6,
                  (index) => Card(
                    child: Center(
                      child: Text(
                        'Item $index',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ================= PRAKTIKUM 2.5 =================
            sectionTitle("2.5 Mini Project Responsif"),
            SizedBox(
              height: 350,
              child: width < 600
                  ? ListView(children: buildMiniItems())
                  : GridView.extent(
                      maxCrossAxisExtent: 250,
                      mainAxisSpacing: 16,
                      crossAxisSpacing: 16,
                      children: buildMiniItems(),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= WIDGET BANTU =================

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  List<Widget> buildBoxes() {
    return [
      Expanded(child: Container(height: 100, color: Colors.red)),
      const SizedBox(width: 16, height: 16),
      Expanded(child: Container(height: 100, color: Colors.green)),
    ];
  }

  List<Widget> buildLocalItems() {
    return [
      Expanded(child: Container(height: 100, color: Colors.blue)),
      const SizedBox(width: 16, height: 16),
      Expanded(child: Container(height: 100, color: Colors.orange)),
    ];
  }

  List<Widget> buildMiniItems() {
    return List.generate(
      8,
      (index) => Card(
        child: Center(
          child: Text(
            'Item $index',
            style: const TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}
