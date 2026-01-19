// AI-ASSISTED: ใช้ Gemini ช่วยเขียนโครงสร้างแอปทั้งหมด (Routing, State Management, UI Layout) และ Logic ของ Bonus features
import 'package:flutter/material.dart';

void main() {
  runApp(const EasyKicksApp());
}

// Model สำหรับรองเท้า
class Shoe {
  final String id;
  final String name;
  final double price;
  final String imageUrl; // ใช้ icon แทนเพื่อความง่าย

  Shoe({required this.id, required this.name, required this.price, required this.imageUrl});
}

class EasyKicksApp extends StatefulWidget {
  const EasyKicksApp({super.key});

  @override
  State<EasyKicksApp> createState() => _EasyKicksAppState();
}

class _EasyKicksAppState extends State<EasyKicksApp> {
  // AI-ASSISTED: ให้ AI ช่วยทำ Logic สลับ Theme Dark Mode
  bool isDarkMode = false;

  void toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  // ข้อมูลสมมติ (Cart State ย้ายมาไว้ตรงกลางเพื่อให้แชร์ข้อมูลได้ง่ายในข้อสอบ)
  List<Shoe> cartItems = [
    Shoe(id: '1', name: 'Nike Air Zoom', price: 4500, imageUrl: 'assets/s1.png'),
    Shoe(id: '2', name: 'Adidas Ultraboost', price: 5600, imageUrl: 'assets/s2.png'),
    Shoe(id: '3', name: 'Jordan 1 Retro', price: 7200, imageUrl: 'assets/s3.png'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'EasyKicks',
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(), // รองรับ Dark Mode
      home: HomeScreen(
        toggleTheme: toggleTheme, 
        isDarkMode: isDarkMode,
        cartItems: cartItems,
      ),
    );
  }
}

// ------------------------------------------
// SCREEN 1: HOME (หน้ารายการสินค้า)
// ------------------------------------------
class HomeScreen extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;
  final List<Shoe> cartItems;

  const HomeScreen({super.key, required this.toggleTheme, required this.isDarkMode, required this.cartItems});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // AI-ASSISTED: ให้ AI ช่วยคิด Logic การทำ Search Filter
  String searchText = "";
  final List<Shoe> allShoes = [
    Shoe(id: 's1', name: 'Nike Dunk Low', price: 3900, imageUrl: ''),
    Shoe(id: 's2', name: 'New Balance 530', price: 4200, imageUrl: ''),
    Shoe(id: 's3', name: 'Converse Chuck 70', price: 2800, imageUrl: ''),
    Shoe(id: 's4', name: 'Vans Old Skool', price: 2400, imageUrl: ''),
    Shoe(id: 's5', name: 'Crocs Classic', price: 1800, imageUrl: ''),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter รายการตาม Search
    final displayedShoes = allShoes.where((shoe) => 
      shoe.name.toLowerCase().contains(searchText.toLowerCase())
    ).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('EasyKicks Store'),
        actions: [
          IconButton(
            icon: Icon(widget.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CartScreen(cartItems: widget.cartItems)),
                  );
                },
              ),
              Positioned(
                right: 8, top: 8,
                child: Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(10)),
                  constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                  child: Text('${widget.cartItems.length}', style: const TextStyle(color: Colors.white, fontSize: 10), textAlign: TextAlign.center,),
                ),
              )
            ],
          )
        ],
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'ค้นหารองเท้า...',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: displayedShoes.length,
              itemBuilder: (context, index) {
                final shoe = displayedShoes[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    leading: const Icon(Icons.shopping_bag, size: 40, color: Colors.blueAccent),
                    title: Text(shoe.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('฿${shoe.price.toStringAsFixed(0)}'),
                    trailing: AnimatedButton(
                      onPressed: () {
                        setState(() {
                          widget.cartItems.add(shoe);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('เพิ่ม ${shoe.name} แล้ว')));
                      },
                      label: 'Add',
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------
// SCREEN 2: CART (ตะกร้า - Reorderable & Dismissible)
// ------------------------------------------
class CartScreen extends StatefulWidget {
  final List<Shoe> cartItems;
  const CartScreen({super.key, required this.cartItems});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    double total = widget.cartItems.fold(0, (sum, item) => sum + item.price);

    return Scaffold(
      appBar: AppBar(title: const Text('My Cart')),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text('ลากเพื่อเรียงลำดับ | ปัดซ้ายลบ | ปัดขวาเก็บไว้', style: TextStyle(color: Colors.grey)),
          ),
          Expanded(
            // AI-ASSISTED: ใช้ ReorderableListView สำหรับจัดลำดับสินค้า ตามโจทย์ 1.3
            child: ReorderableListView(
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex -= 1;
                  final item = widget.cartItems.removeAt(oldIndex);
                  widget.cartItems.insert(newIndex, item);
                });
              },
              children: [
                for (int index = 0; index < widget.cartItems.length; index++)
                  // AI-ASSISTED: ใช้ Dismissible ปัดได้ 2 ทาง ตามโจทย์ Bonus 2.2
                  Dismissible(
                    key: ValueKey('${widget.cartItems[index].id}_$index'), // Unique Key
                    background: Container(color: Colors.green, alignment: Alignment.centerLeft, padding: const EdgeInsets.only(left: 20), child: const Icon(Icons.favorite, color: Colors.white)),
                    secondaryBackground: Container(color: Colors.red, alignment: Alignment.centerRight, padding: const EdgeInsets.only(right: 20), child: const Icon(Icons.delete, color: Colors.white)),
                    confirmDismiss: (direction) async {
                      if (direction == DismissDirection.endToStart) {
                        // ปัดซ้าย = ลบ
                        return true; 
                      } else {
                        // ปัดขวา = เก็บ (ไม่ลบ แต่โชว์ SnackBar)
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ย้ายไป Wishlist แล้ว (จำลอง)')));
                        return false; 
                      }
                    },
                    onDismissed: (direction) {
                       setState(() {
                         widget.cartItems.removeAt(index);
                       });
                    },
                    child: Card(
                      child: ListTile(
                        leading: const Icon(Icons.check_circle_outline),
                        title: Text(widget.cartItems[index].name),
                        subtitle: Text('฿${widget.cartItems[index].price.toStringAsFixed(0)}'),
                        trailing: const Icon(Icons.drag_handle),
                      ),
                    ),
                  )
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              boxShadow: [const BoxShadow(blurRadius: 5, color: Colors.black12)]
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('รวม: ฿${total.toStringAsFixed(0)}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                AnimatedButton(
                  onPressed: () {
                    if (widget.cartItems.isEmpty) return;
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const CheckoutScreen()));
                  },
                  label: 'Checkout',
                  color: Colors.green,
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ------------------------------------------
// SCREEN 3: CHECKOUT (ฟอร์ม Validation)
// ------------------------------------------
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // AI-ASSISTED: สร้าง Controller สำหรับรับค่าจากฟอร์ม
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text('กรอกข้อมูลจัดส่ง', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              
              // Field 1: Name
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(labelText: 'ชื่อ-นามสกุล', border: OutlineInputBorder(), prefixIcon: Icon(Icons.person)),
                validator: (value) {
                  // AI-ASSISTED: Validation Logic ตามโจทย์
                  if (value == null || value.isEmpty) return 'กรุณากรอกชื่อ';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Field 2: Phone
              TextFormField(
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'เบอร์โทรศัพท์', border: OutlineInputBorder(), prefixIcon: Icon(Icons.phone)),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'กรุณากรอกเบอร์โทร';
                  if (value.length < 10) return 'เบอร์โทรต้องมี 10 หลัก';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Field 3: Address
              TextFormField(
                controller: _addressController,
                maxLines: 3,
                decoration: const InputDecoration(labelText: 'ที่อยู่จัดส่ง', border: OutlineInputBorder(), prefixIcon: Icon(Icons.home)),
                validator: (value) {
                  if (value == null || value.isEmpty) return 'กรุณากรอกที่อยู่';
                  if (value.length < 10) return 'ที่อยู่สั้นเกินไป';
                  return null;
                },
              ),
              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: AnimatedButton(
                  label: 'ยืนยันการสั่งซื้อ (Pay Now)',
                  color: Colors.blueAccent,
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // ผ่าน Validation
                      showDialog(
                        context: context, 
                        builder: (c) => AlertDialog(
                          title: const Text('สำเร็จ!'),
                          content: const Text('สั่งซื้อเรียบร้อยแล้ว เตรียมรอรับรองเท้าได้เลย'),
                          actions: [
                            TextButton(onPressed: () => Navigator.popUntil(context, (route) => route.isFirst), child: const Text('กลับหน้าแรก'))
                          ],
                        )
                      );
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------
// BONUS WIDGET: ANIMATED BUTTON
// ------------------------------------------
class AnimatedButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const AnimatedButton({super.key, required this.label, required this.onPressed, this.color = Colors.blue});

  @override
  State<AnimatedButton> createState() => _AnimatedButtonState();
}

class _AnimatedButtonState extends State<AnimatedButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // AI-ASSISTED: ใช้ AnimationController ทำปุ่มเด้งดึ๋ง (ScaleTransition) ตามโจทย์ Bonus
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 100));
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [const BoxShadow(color: Colors.black26, offset: Offset(2, 2), blurRadius: 4)]
          ),
          child: Text(widget.label, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}