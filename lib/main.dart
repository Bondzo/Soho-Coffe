// ==========================================
// SOHO COFFEE - FINAL CLEAN VERSION (NO BUG)
// ==========================================

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// ================= GLOBAL STATE =================
List<Map<String, dynamic>> menu = [
  {"name": "Cappuccino", "price": 18000},
  {"name": "Latte", "price": 20000},
  {"name": "Americano", "price": 15000},
];

List<Map<String, dynamic>> cart = [];
List<Map<String, dynamic>> history = [];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        primaryColor: const Color(0xFF6F4E37),
      ),
      home: const MainPage(),
    );
  }
}

// ================= MAIN =================
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final pages = const [HomePage(), CartPage(), HistoryPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: const Color(0xFF6F4E37),
        onTap: (i) => setState(() => index = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.history), label: "History"),
        ],
      ),
    );
  }
}

// ================= HOME =================
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Soho Coffee ☕",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddProductPage()),
                );
                if (result != null) {
                  setState(() {
                    menu.add(result as Map<String, dynamic>);
                  });
                }
              },
              icon: const Icon(Icons.add),
              label: const Text("Tambah Produk"),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: menu.length,
                itemBuilder: (context, index) {
                  final item = menu[index];

                  return Card(
                    child: ListTile(
                      title: Text(item['name']),
                      subtitle: Text("Rp ${item['price']}"),
                      trailing: ElevatedButton(
                        child: const Text("Add"),
                        onPressed: () {
                          setState(() {
                            cart.add(item);
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text("${item['name']} added")),
                          );
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= ADD PRODUCT =================
class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Harga"),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              child: const Text("Simpan"),
              onPressed: () {
                Navigator.pop(context, {
                  "name": nameController.text,
                  "price": int.parse(priceController.text),
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ================= CART =================
class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  int get total =>
      cart.fold<int>(0, (sum, item) => sum + (item['price'] as int));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cart")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];

                return ListTile(
                  title: Text(item['name']),
                  subtitle: Text("Rp ${item['price']}"),
                );
              },
            ),
          ),

          Text("Total: Rp $total"),

          ElevatedButton(
            child: const Text("Bayar"),
            onPressed: () {
              if (cart.isEmpty) return;

              final int paidTotal = total; // FIX

              history.add({
                "items": List<Map<String, dynamic>>.from(cart),
                "total": paidTotal,
                "time": DateTime.now().toString(),
              });

              cart.clear();
              setState(() {});

              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: const Text("Pembayaran Berhasil"),
                  content: Text("Total bayar: Rp $paidTotal"),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ================= HISTORY =================
class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Riwayat")),
      body: ListView.builder(
        itemCount: history.length,
        itemBuilder: (context, index) {
          final item = history[index];

          return Card(
            child: ListTile(
              title: Text("Rp ${item['total']}"),
              subtitle: Text(item['time']),
            ),
          );
        },
      ),
    );
  }
}
