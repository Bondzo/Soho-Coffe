import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const SohoApp());
}

class SohoApp extends StatelessWidget {
  const SohoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SOHO Coffee',
      theme: SohoTheme.theme,
      home: const MainPage(),
    );
  }
}

class SohoTheme {
  static const Color darkGreen = Color(0xFF0F3D2E);
  static const Color cream = Color(0xFFF7F1E5);
  static const Color coffee = Color(0xFFB98068);
  static const Color softBackground = Color(0xFFF4F6F5);

  static ThemeData get theme {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: darkGreen,
        primary: darkGreen,
        secondary: coffee,
      ),
      scaffoldBackgroundColor: softBackground,
    );

    return base.copyWith(
      textTheme: GoogleFonts.interTextTheme(base.textTheme),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        elevation: 1,
        color: Colors.white,
        shadowColor: Colors.black.withValues(alpha: 0.07),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  late final List<Widget> _pages = [
    const HomePage(),
    const VoucherPage(),
    const OrdersPage(),
    const AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        indicatorColor: SohoTheme.cream,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.confirmation_num_outlined),
            label: 'Voucher',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Pesanan',
          ),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Akun'),
        ],
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with AutomaticKeepAliveClientMixin<HomePage> {
  int _promoIndex = 0;

  final List<PromoBannerData> _banners = const [
    PromoBannerData(
      title: 'Creamy Latte Week',
      subtitle: 'Diskon hingga 30% untuk semua latte premium.',
      accent: SohoTheme.coffee,
      icon: Icons.local_cafe,
    ),
    PromoBannerData(
      title: 'Buy 1 Get 1',
      subtitle: 'Setiap pembelian Pick Up pukul 14:00 - 17:00.',
      accent: Color(0xFF2F6B55),
      icon: Icons.discount_rounded,
    ),
    PromoBannerData(
      title: 'Gratis Ongkir Delivery',
      subtitle: 'Maksimal 5km untuk member SOHO Lovers.',
      accent: Color(0xFF915B3C),
      icon: Icons.delivery_dining,
    ),
  ];

  final List<CoffeeMenuData> _recommendedMenus = const [
    CoffeeMenuData(
      name: 'Soho Signature Latte',
      price: 32000,
      tag: 'Best Seller',
      rating: 4.9,
    ),
    CoffeeMenuData(
      name: 'Caramel Cloud',
      price: 34000,
      tag: 'New',
      rating: 4.8,
    ),
    CoffeeMenuData(
      name: 'Pandan Oat Latte',
      price: 36000,
      tag: 'Seasonal',
      rating: 4.7,
    ),
    CoffeeMenuData(
      name: 'Cold Brew Citrus',
      price: 30000,
      tag: 'Refreshing',
      rating: 4.6,
    ),
  ];

  final List<VoucherData> _homePromos = const [
    VoucherData(
      title: 'Diskon 50% New User',
      description: 'Minimal transaksi Rp40.000, maksimal potongan Rp20.000',
      code: 'SOHO50',
      validUntil: '30 Apr 2026',
    ),
    VoucherData(
      title: 'Cashback Weekend 20%',
      description: 'Khusus pembayaran e-wallet setiap Sabtu & Minggu',
      code: 'WEEKEND20',
      validUntil: '31 Mei 2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          const SliverToBoxAdapter(child: FadeSlide(delay: 20, child: HomeHeader())),
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
          const SliverToBoxAdapter(
            child: FadeSlide(delay: 80, child: RewardCard(points: 120)),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 16)),
          SliverToBoxAdapter(
            child: FadeSlide(
              delay: 120,
              child: PromoCarousel(
                banners: _banners,
                promoIndex: _promoIndex,
                onPageChanged: (index) => setState(() => _promoIndex = index),
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 18)),
          const SliverToBoxAdapter(
            child: FadeSlide(delay: 180, child: SectionTitle(title: 'Pesan Sekarang')),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
              child: Row(
                children: [
                  Expanded(
                    child: ServiceOptionCard(
                      title: 'Pick Up',
                      subtitle: 'Ambil di store tanpa antri',
                      icon: Icons.storefront_outlined,
                      borderColor: SohoTheme.darkGreen,
                      onTap: () => _showActionToast('Menu Pick Up dibuka.'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ServiceOptionCard(
                      title: 'Delivery',
                      subtitle: 'Pesanan diantar ke lokasi',
                      icon: Icons.delivery_dining,
                      borderColor: SohoTheme.coffee,
                      onTap: () => _showActionToast('Menu Delivery dibuka.'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 20)),
          const SliverToBoxAdapter(
            child: FadeSlide(
              delay: 230,
              child: SectionTitle(title: 'Recommended Menu'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            sliver: SliverList.builder(
              itemCount: _recommendedMenus.length,
              itemBuilder: (context, index) {
                return FadeSlide(
                  delay: 250 + (index * 30),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MenuCard(
                      item: _recommendedMenus[index],
                      onAdd: () => _showActionToast(
                        '${_recommendedMenus[index].name} ditambahkan.',
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          const SliverToBoxAdapter(
            child: FadeSlide(delay: 360, child: SectionTitle(title: 'Promo / Diskon')),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList.builder(
              itemCount: _homePromos.length,
              itemBuilder: (context, index) {
                return FadeSlide(
                  delay: 380 + (index * 30),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: VoucherCard(
                      data: _homePromos[index],
                      onTap: () => _openVoucherDetail(_homePromos[index]),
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

  void _showActionToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openVoucherDetail(VoucherData voucher) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => VoucherDetailPage(voucher: voucher),
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class VoucherPage extends StatefulWidget {
  const VoucherPage({super.key});

  @override
  State<VoucherPage> createState() => _VoucherPageState();
}

class _VoucherPageState extends State<VoucherPage>
    with AutomaticKeepAliveClientMixin<VoucherPage> {
  final List<VoucherData> _vouchers = const [
    VoucherData(
      title: 'Diskon 50% New User',
      description: 'Minimal transaksi Rp40.000, maksimal potongan Rp20.000',
      code: 'SOHO50',
      validUntil: '30 Apr 2026',
    ),
    VoucherData(
      title: 'Gratis Ongkir Delivery',
      description: 'Berlaku untuk maksimal jarak 5km semua menu minuman',
      code: 'FREEDEL',
      validUntil: '15 Mei 2026',
    ),
    VoucherData(
      title: 'Payday Special 25%',
      description: 'Khusus tanggal 25-30 setiap bulan untuk member active',
      code: 'PAYDAY25',
      validUntil: '30 Jun 2026',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(child: SizedBox(height: 8)),
          const SliverToBoxAdapter(
            child: SohoPageHeader(
              title: 'Voucher Aktif',
              subtitle: 'Pilih promo terbaik untuk transaksi kamu.',
              icon: Icons.confirmation_num_outlined,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            sliver: SliverList.builder(
              itemCount: _vouchers.length,
              itemBuilder: (context, index) {
                final voucher = _vouchers[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: VoucherCard(
                    data: voucher,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => VoucherDetailPage(voucher: voucher),
                      ),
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

  @override
  bool get wantKeepAlive => true;
}

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with AutomaticKeepAliveClientMixin<OrdersPage> {
  final List<OrderData> _orders = const [
    OrderData(
      orderId: 'SOH-2026-001',
      itemSummary: '2x Soho Signature Latte',
      total: 64000,
      dateLabel: '15 Apr 2026, 10:30',
      status: OrderStatus.processing,
    ),
    OrderData(
      orderId: 'SOH-2026-002',
      itemSummary: '1x Caramel Cloud + Croissant',
      total: 52000,
      dateLabel: '14 Apr 2026, 17:10',
      status: OrderStatus.delivering,
    ),
    OrderData(
      orderId: 'SOH-2026-003',
      itemSummary: '3x Cold Brew Citrus',
      total: 90000,
      dateLabel: '12 Apr 2026, 13:20',
      status: OrderStatus.completed,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(
      child: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          const SliverToBoxAdapter(
            child: SohoPageHeader(
              title: 'Riwayat Pesanan',
              subtitle: 'Pantau status pesananmu secara real-time.',
              icon: Icons.receipt_long_outlined,
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            sliver: SliverList.builder(
              itemCount: _orders.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: OrderCard(order: _orders[index]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  bool get wantKeepAlive => true;
}

class AccountPage extends StatefulWidget {
  const AccountPage({super.key});

  @override
  State<AccountPage> createState() => _AccountPageState();
}

class _AccountPageState extends State<AccountPage>
    with AutomaticKeepAliveClientMixin<AccountPage> {
  final List<AccountMenuData> _menus = const [
    AccountMenuData(
      title: 'Edit Profil',
      icon: Icons.edit_outlined,
      subtitle: 'Ubah nama, email, dan nomor telepon',
    ),
    AccountMenuData(
      title: 'Alamat Tersimpan',
      icon: Icons.location_on_outlined,
      subtitle: 'Kelola alamat untuk delivery',
    ),
    AccountMenuData(
      title: 'Metode Pembayaran',
      icon: Icons.credit_card_outlined,
      subtitle: 'Tambah atau ubah kartu/e-wallet',
    ),
    AccountMenuData(
      title: 'Pusat Bantuan',
      icon: Icons.help_outline,
      subtitle: 'FAQ dan hubungi customer service',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return SafeArea(
      child: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        children: [
          const SohoPageHeader(
            title: 'Akun Saya',
            subtitle: 'Kelola profil dan pengaturan akun SOHO kamu.',
            icon: Icons.person_outline,
            horizontalMargin: 0,
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundColor: SohoTheme.cream,
                    child: Icon(
                      Icons.person,
                      color: SohoTheme.darkGreen,
                      size: 32,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Raka Pratama',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: SohoTheme.darkGreen,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text('raka.soho@mail.com'),
                        SizedBox(height: 2),
                        Text('+62 812-3456-7890'),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => _showActionToast('Halaman edit profil dibuka.'),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ..._menus.map(
            (menu) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  onTap: () => _showActionToast('${menu.title} dipilih.'),
                  leading: CircleAvatar(
                    backgroundColor: SohoTheme.cream,
                    child: Icon(menu.icon, color: SohoTheme.darkGreen),
                  ),
                  title: Text(
                    menu.title,
                    style: const TextStyle(
                      color: SohoTheme.darkGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(menu.subtitle),
                  trailing: const Icon(Icons.chevron_right),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: () => _showActionToast('Anda berhasil logout.'),
            style: FilledButton.styleFrom(
              backgroundColor: SohoTheme.cream,
              foregroundColor: SohoTheme.darkGreen,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  void _showActionToast(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  bool get wantKeepAlive => true;
}

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: SohoTheme.darkGreen,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Selamat Siang,',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
                SizedBox(height: 4),
                Text(
                  'SOHO Lovers',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white.withValues(alpha: 0.15),
            child: const Icon(Icons.notifications_none, color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class RewardCard extends StatelessWidget {
  const RewardCard({super.key, required this.points});

  final int points;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 20,
            backgroundColor: SohoTheme.cream,
            child: Icon(Icons.stars_rounded, color: SohoTheme.darkGreen),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '120 Poin',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: SohoTheme.darkGreen,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Tukarkan poinmu dengan hadiah menarik.',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right),
        ],
      ),
    );
  }
}

class PromoCarousel extends StatelessWidget {
  const PromoCarousel({
    super.key,
    required this.banners,
    required this.promoIndex,
    required this.onPageChanged,
  });

  final List<PromoBannerData> banners;
  final int promoIndex;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider.builder(
          itemCount: banners.length,
          itemBuilder: (context, index, _) {
            final banner = banners[index];
            return PromoBannerCard(data: banner);
          },
          options: CarouselOptions(
            autoPlay: true,
            autoPlayInterval: const Duration(seconds: 4),
            enlargeCenterPage: true,
            viewportFraction: 0.91,
            height: 172,
            onPageChanged: (index, _) => onPageChanged(index),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: promoIndex == index ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: promoIndex == index
                    ? SohoTheme.darkGreen
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class PromoBannerCard extends StatelessWidget {
  const PromoBannerCard({super.key, required this.data});

  final PromoBannerData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [data.accent, data.accent.withValues(alpha: 0.82)],
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: data.accent.withValues(alpha: 0.25),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  data.subtitle,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
              ],
            ),
          ),
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white.withValues(alpha: 0.2),
            child: Icon(data.icon, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }
}

class ServiceOptionCard extends StatelessWidget {
  const ServiceOptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.borderColor,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color borderColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Ink(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor.withValues(alpha: 0.55)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: borderColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: Colors.black87),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: CircleAvatar(
                  radius: 18,
                  backgroundColor: SohoTheme.cream,
                  child: Icon(icon, color: borderColor),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MenuCard extends StatelessWidget {
  const MenuCard({super.key, required this.item, required this.onAdd});

  final CoffeeMenuData item;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: SohoTheme.cream,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.local_cafe,
                size: 28,
                color: SohoTheme.darkGreen,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: SohoTheme.cream,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          item.tag,
                          style: const TextStyle(
                            fontSize: 11,
                            color: SohoTheme.darkGreen,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      Text(item.rating.toString()),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Rp ${item.price}',
                    style: const TextStyle(
                      color: SohoTheme.darkGreen,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              style: IconButton.styleFrom(backgroundColor: SohoTheme.darkGreen),
              onPressed: onAdd,
              icon: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class VoucherCard extends StatelessWidget {
  const VoucherCard({
    super.key,
    required this.data,
    required this.onTap,
  });

  final VoucherData data;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          leading: const CircleAvatar(
            backgroundColor: SohoTheme.cream,
            child: Icon(Icons.local_offer_outlined, color: SohoTheme.darkGreen),
          ),
          title: Text(
            data.title,
            style: const TextStyle(
              color: SohoTheme.darkGreen,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(data.description),
              const SizedBox(height: 4),
              Text(
                'Kode: ${data.code} • Berlaku hingga ${data.validUntil}',
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
          trailing: const Icon(Icons.chevron_right),
        ),
      ),
    );
  }
}

class OrderCard extends StatelessWidget {
  const OrderCard({super.key, required this.order});

  final OrderData order;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  order.orderId,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    color: SohoTheme.darkGreen,
                  ),
                ),
                const Spacer(),
                StatusChip(status: order.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(order.itemSummary),
            const SizedBox(height: 4),
            Text(order.dateLabel, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 8),
            Text(
              'Total: Rp ${order.total}',
              style: const TextStyle(
                color: SohoTheme.darkGreen,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final (label, color) = switch (status) {
      OrderStatus.processing => ('Diproses', const Color(0xFF9A6A00)),
      OrderStatus.delivering => ('Dikirim', const Color(0xFF0E5FA8)),
      OrderStatus.completed => ('Selesai', const Color(0xFF1E7F4B)),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: color,
          fontSize: 12,
        ),
      ),
    );
  }
}

class SohoPageHeader extends StatelessWidget {
  const SohoPageHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.horizontalMargin = 16,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final double horizontalMargin;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: horizontalMargin),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: SohoTheme.darkGreen.withValues(alpha: 0.08)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: SohoTheme.darkGreen,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(color: Colors.black54)),
              ],
            ),
          ),
          CircleAvatar(
            backgroundColor: SohoTheme.cream,
            child: Icon(icon, color: SohoTheme.darkGreen),
          ),
        ],
      ),
    );
  }
}

class VoucherDetailPage extends StatelessWidget {
  const VoucherDetailPage({super.key, required this.voucher});

  final VoucherData voucher;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Voucher')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  voucher.title,
                  style: const TextStyle(
                    fontSize: 20,
                    color: SohoTheme.darkGreen,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(voucher.description),
                const SizedBox(height: 14),
                Text(
                  'Kode Voucher: ${voucher.code}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                Text('Berlaku hingga: ${voucher.validUntil}'),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Voucher berhasil disalin.')),
                      );
                    },
                    child: const Text('Gunakan Voucher'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class FadeSlide extends StatelessWidget {
  const FadeSlide({
    super.key,
    required this.child,
    this.delay = 0,
  });

  final Widget child;
  final int delay;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: Duration(milliseconds: 420 + delay),
      tween: Tween(begin: 0, end: 1),
      curve: Curves.easeOut,
      child: child,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 14),
            child: child,
          ),
        );
      },
    );
  }
}

class PromoBannerData {
  const PromoBannerData({
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final Color accent;
  final IconData icon;
}

class CoffeeMenuData {
  const CoffeeMenuData({
    required this.name,
    required this.price,
    required this.tag,
    required this.rating,
  });

  final String name;
  final int price;
  final String tag;
  final double rating;
}

class VoucherData {
  const VoucherData({
    required this.title,
    required this.description,
    required this.code,
    required this.validUntil,
  });

  final String title;
  final String description;
  final String code;
  final String validUntil;
}

class OrderData {
  const OrderData({
    required this.orderId,
    required this.itemSummary,
    required this.total,
    required this.dateLabel,
    required this.status,
  });

  final String orderId;
  final String itemSummary;
  final int total;
  final String dateLabel;
  final OrderStatus status;
}

enum OrderStatus { processing, delivering, completed }

class AccountMenuData {
  const AccountMenuData({
    required this.title,
    required this.icon,
    required this.subtitle,
  });

  final String title;
  final IconData icon;
  final String subtitle;
}
