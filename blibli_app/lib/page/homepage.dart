import 'package:flutter/material.dart';
import 'loginpage.dart';

class BlibliHomePage extends StatefulWidget {
  const BlibliHomePage({super.key});

  @override
  State<BlibliHomePage> createState() => _BlibliHomePageState();
}

class _BlibliHomePageState extends State<BlibliHomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const _BerandaPage(),
          const _BonusPage(),
          const _BagPage(),
          _AkunPage(
            onBackToHome: () {
              setState(() {
                _currentIndex = 0;
              });
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.card_giftcard_outlined),
            activeIcon: Icon(Icons.card_giftcard),
            label: 'Blibli Bonus',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            activeIcon: Icon(Icons.shopping_bag),
            label: 'Bag',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Akun',
          ),
        ],
      ),
    );
  }
}

class _BerandaPage extends StatelessWidget {
  const _BerandaPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Beranda (Kosong)')));
  }
}

class _BonusPage extends StatelessWidget {
  const _BonusPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Blibli Bonus (Kosong)')));
  }
}

class _BagPage extends StatelessWidget {
  const _BagPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: Text('Bag (Kosong)')));
  }
}

class _AkunPage extends StatelessWidget {
  final VoidCallback onBackToHome;

  const _AkunPage({required this.onBackToHome});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, size: 18, color: Colors.black),
          onPressed: onBackToHome,
        ),
        title: const Text(
          'Akun',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: ListView(
        children: [
          _profileSection(),
          const SizedBox(height: 8),
          _section([
            _menu(Icons.favorite_border, 'Wishlist'),
            _menu(Icons.location_on_outlined, 'Alamat'),
            _menu(Icons.receipt_long_outlined, 'Kelola tagihan & isi ulang'),
          ]),
          const SizedBox(height: 8),
          _section([
            _menu(Icons.store_outlined, 'Seller favorit'),
            _menu(Icons.credit_card, 'Metode pembayaran'),
            _menu(Icons.swap_horiz, 'Tukar ke saldo'),
          ]),
          const SizedBox(height: 8),
          _section([
            _menu(Icons.assignment_return_outlined, 'Retur produk'),
            _menu(Icons.verified_user_outlined, 'Asuransi produk'),
            _menu(Icons.headset_mic_outlined, 'Bantuan BlibliCare'),
          ]),
          const SizedBox(height: 12),
          _logout(context),
        ],
      ),
    );
  }

  // ================= PROFILE =================
  Widget _profileSection() {
    return Container(
      color: const Color(0xFFEAF4FF), // background biru muda
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        children: [
          // ===== AVATAR =====
          const CircleAvatar(
            radius: 32,
            backgroundColor: Color(0xFF0072FF),
            child: Icon(Icons.person, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 8),

          // ===== NAMA + UBAH =====
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Text(
                'Hafizh Nouval',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              SizedBox(width: 6),
              Text(
                'Ubah',
                style: TextStyle(fontSize: 13, color: Color(0xFF0072FF)),
              ),
              SizedBox(width: 4),
              Icon(Icons.circle, size: 6, color: Colors.red),
            ],
          ),

          const SizedBox(height: 4),

          // ===== NO HP =====
          const Text(
            '08118102504',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),

          const SizedBox(height: 16),

          // ===== INFO CARD =====
          Container(
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _infoItem(
                  icon: Icons.star_border,
                  title: 'Tier',
                  value: 'Silver',
                ),
                _dividerVertical(),
                _infoItem(
                  icon: Icons.monetization_on_outlined,
                  title: 'Poin',
                  value: '0 poin',
                ),
                _dividerVertical(),
                _infoItem(
                  icon: Icons.account_balance_wallet_outlined,
                  title: 'BlibliPay',
                  value: 'Rp0',
                ),
                _dividerVertical(),
                _infoItem(
                  icon: Icons.credit_card,
                  title: 'PayLater',
                  value: 'Ajukan',
                  isLink: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ================= SECTION =================
  Widget _section(List<Widget> children) {
    return Container(
      color: Colors.white,
      child: Column(
        children: List.generate(
          children.length * 2 - 1,
          (i) => i.isEven ? children[i ~/ 2] : const Divider(height: 1),
        ),
      ),
    );
  }

  // ================= MENU =================
  Widget _menu(IconData icon, String title) {
    return ListTile(
      dense: true,
      visualDensity: const VisualDensity(vertical: -1),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(icon, size: 20, color: Colors.grey[700]),
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: const Icon(Icons.chevron_right, size: 18),
      onTap: () {},
    );
  }

  // ================= LOGOUT =================
  Widget _logout(BuildContext context) {
    return Container(
      color: Colors.white,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: const Icon(Icons.logout, color: Colors.red, size: 20),
        title: const Text(
          'Keluar',
          style: TextStyle(
            color: Colors.red,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const BlibliLoginPage()),
          );
        },
      ),
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String title,
    required String value,
    bool isLink = false,
  }) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20, color: Colors.grey[700]),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: isLink ? const Color(0xFF0072FF) : Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _dividerVertical() {
    return Container(height: 36, width: 1, color: Colors.grey.shade300);
  }
}
