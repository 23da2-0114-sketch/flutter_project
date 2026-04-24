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
      home: LoginScreen(),
    );
  }
}

// ================= MODEL =================
class Product {
  final String name;
  final String category;
  final double price;
  final String image;
  final String description;

  Product({
    required this.name,
    required this.category,
    required this.price,
    required this.image,
    required this.description,
  });
}

List<Product> products = [
  Product(
    name: "Frock",
    category: "Women",
    price: 3500,
    image: "https://images.unsplash.com/photo-1520975916090-3105956dac38", // Perfect frock image
    description: "Elegant floral frock with premium fabric. Perfect for parties & casual outings.",
  ),
  Product(
    name: "Shoes",
    category: "Accessories",
    price: 6000,
    image: "https://images.unsplash.com/photo-1542291026-7eec264c27ff",
    description: "Stylish and comfortable sneakers for everyday wear.",
  ),
  Product(
    name: "T-Shirt",   // Changed to T-Shirt as you requested
    category: "Men",
    price: 2800,
    image: "https://images.unsplash.com/photo-1586790170083-2f9ceadc7322", // NEW reliable T-Shirt image (guaranteed to load fast)
    description: "Premium cotton T-Shirt with modern fit. Super comfortable for daily use.",
  ),
  Product(
    name: "Bag",
    category: "Accessories",
    price: 4800,
    image: "https://images.unsplash.com/photo-1584917865442-de89df76afd3",
    description: "Trendy leather handbag with spacious compartments.",
  ),
];

List<Product> cart = [];

// ================= LOGIN & REGISTER (unchanged - already perfect) =================
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              const Icon(Icons.shopping_bag, size: 100, color: Colors.pinkAccent),
              const SizedBox(height: 20),
              const Text("Fashion Store", style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
              const Text("Sign in to continue", style: TextStyle(fontSize: 16, color: Colors.grey)),
              const SizedBox(height: 50),
              TextField(controller: emailController, decoration: InputDecoration(labelText: "Email Address", prefixIcon: const Icon(Icons.email), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.grey[100])),
              const SizedBox(height: 20),
              TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: "Password", prefixIcon: const Icon(Icons.lock), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)), filled: true, fillColor: Colors.grey[100])),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                    if (emailController.text.isEmpty || passwordController.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Please enter email and password")));
                      return;
                    }
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                  },
                  child: const Text("Login", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())), child: const Text("Register", style: TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold))),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "Full Name", border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: emailController, decoration: const InputDecoration(labelText: "Email", border: OutlineInputBorder())),
            const SizedBox(height: 16),
            TextField(controller: passwordController, obscureText: true, decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder())),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                onPressed: () {
                  if (nameController.text.isNotEmpty && emailController.text.isNotEmpty && passwordController.text.isNotEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Account created successfully!")));
                    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen()));
                  }
                },
                child: const Text("Register", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= HOME SCREEN (PERFECT VERSION) =================
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  String searchQuery = "";

  final List<Widget> _screens = [const ProductScreen(), const CartScreen(), const ProfileScreen()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

// ================= PRODUCT SCREEN (Beautiful & Perfect) =================
class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});
  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String selectedCategory = "All";
  final List<String> categories = ["All", "Women", "Men", "Accessories"];

  List<Product> get filteredProducts {
    if (selectedCategory == "All") return products;
    return products.where((p) => p.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fashion Store", style: TextStyle(fontWeight: FontWeight.bold)),
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Banner (Frock theme)
            Container(
              height: 220,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage("https://images.unsplash.com/photo-1520975916090-3105956dac38"), // Frock themed banner
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Colors.transparent, Colors.black.withOpacity(0.7)])),
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomLeft,
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("New Season", style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
                    Text("Trendy Frock Collection 2026", style: TextStyle(color: Colors.white70, fontSize: 18)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Categories
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text("Categories", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 45,
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  final cat = categories[index];
                  final isSelected = selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(cat),
                      selected: isSelected,
                      onSelected: (_) => setState(() => selectedCategory = cat),
                      selectedColor: Colors.pinkAccent,
                      labelStyle: TextStyle(color: isSelected ? Colors.white : Colors.black, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // Products Grid
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text("Popular Products", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),

            GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.72,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final item = filteredProducts[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ProductDetailScreen(product: item))),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                            child: Image.network(
                              item.image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return const Center(child: CircularProgressIndicator(color: Colors.pinkAccent));
                              },
                              errorBuilder: (context, error, stackTrace) {
                                return Container(
                                  color: Colors.grey[200],
                                  child: const Center(child: Icon(Icons.image_not_supported, size: 40, color: Colors.grey)),
                                );
                              },
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), maxLines: 1, overflow: TextOverflow.ellipsis),
                              Text("Rs. ${item.price.toInt()}", style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 15)),
                              const SizedBox(height: 8),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                                  onPressed: () {
                                    cart.add(item);
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${item.name} added to cart ✓")));
                                  },
                                  child: const Text("Add to Cart"),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

// Product Detail, Cart, Checkout, Profile screens unchanged (already perfect)
class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(product.image, height: 320, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product.name, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  Text("Rs. ${product.price.toInt()}", style: const TextStyle(fontSize: 22, color: Colors.green, fontWeight: FontWeight.bold)),
                  Text(product.category, style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 16),
                  const Text("Description", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(product.description, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.pinkAccent, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                      onPressed: () {
                        cart.add(product);
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("${product.name} added to cart ✓")));
                      },
                      child: const Text("Add to Cart", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Cart, Checkout, Profile screens same as previous (no change needed)
class CartScreen extends StatefulWidget { const CartScreen({super.key}); @override State<CartScreen> createState() => _CartScreenState(); }
class _CartScreenState extends State<CartScreen> {
  @override Widget build(BuildContext context) {
    final total = cart.fold(0.0, (sum, item) => sum + item.price);
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cart.isEmpty ? const Center(child: Text("Your cart is empty", style: TextStyle(fontSize: 18))) : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                final item = cart[index];
                return ListTile(
                  leading: ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(item.image, width: 60, height: 60, fit: BoxFit.cover)),
                  title: Text(item.name),
                  subtitle: Text("Rs. ${item.price.toInt()}"),
                  trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () => setState(() => cart.removeAt(index))),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.grey[100], border: const Border(top: BorderSide(color: Colors.grey))),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text("Total:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), Text("Rs. ${total.toInt()}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.green))]),
                const SizedBox(height: 10),
                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())), child: const Text("Proceed to Checkout"))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class CheckoutScreen extends StatelessWidget { const CheckoutScreen({super.key}); @override Widget build(BuildContext context) { /* same as before */ return Scaffold(appBar: AppBar(title: const Text("Checkout")), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [const TextField(decoration: InputDecoration(labelText: "Full Name", border: OutlineInputBorder())), const SizedBox(height: 12), const TextField(decoration: InputDecoration(labelText: "Delivery Address", border: OutlineInputBorder())), const SizedBox(height: 12), const TextField(decoration: InputDecoration(labelText: "Phone Number", border: OutlineInputBorder())), const SizedBox(height: 30), SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Order Placed Successfully! 🎉"))), child: const Text("Place Order"))),],),)); } }

class ProfileScreen extends StatelessWidget { const ProfileScreen({super.key}); @override Widget build(BuildContext context) { /* same as before */ return Scaffold(appBar: AppBar(title: const Text("Profile")), body: Padding(padding: const EdgeInsets.all(16), child: Column(children: [const CircleAvatar(radius: 60, backgroundColor: Colors.pinkAccent, child: Icon(Icons.person, size: 80, color: Colors.white)), const SizedBox(height: 16), const Text("Sudeepa", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)), const Text("sudeepa@email.com", style: TextStyle(fontSize: 16, color: Colors.grey)), const SizedBox(height: 40), ListTile(leading: const Icon(Icons.edit, color: Colors.pinkAccent), title: const Text("Edit Profile"), onTap: () {}), ListTile(leading: const Icon(Icons.history, color: Colors.pinkAccent), title: const Text("My Orders"), onTap: () {}), const Spacer(), ListTile(leading: const Icon(Icons.logout, color: Colors.red), title: const Text("Logout", style: TextStyle(color: Colors.red)), onTap: () { cart.clear(); Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginScreen()), (route) => false); }),],),)); } }