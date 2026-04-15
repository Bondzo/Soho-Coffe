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
  static const Color cardWhite = Colors.white;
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
      appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent),
      cardTheme: CardThemeData(
        color: cardWhite,
        elevation: 1,
        shadowColor: Colors.black.withValues(alpha: 0.08),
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

  final List<Widget> _pages = const [
    HomePage(),
    SimplePage(title: 'Voucher'),
    SimplePage(title: 'Pesanan'),
    SimplePage(title: 'Akun'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        indicatorColor: SohoTheme.cream,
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

class _HomePageState extends State<HomePage> {
  int _promoIndex = 0;

  static final List<PromoBanner> _banners = [
    PromoBanner(
      title: 'Creamy Latte Week',
      subtitle: 'Diskon hingga 30% untuk semua latte premium.',
      accent: SohoTheme.coffee,
      icon: Icons.local_cafe,
    ),
    PromoBanner(
      title: 'Buy 1 Get 1',
      subtitle: 'Setiap pembelian Pick Up pukul 14:00 - 17:00.',
      accent: const Color(0xFF2F6B55),
      icon: Icons.discount_rounded,
    ),
    PromoBanner(
      title: 'Gratis Ongkir Delivery',
      subtitle: 'Maksimal 5km untuk member SOHO Lovers.',
      accent: const Color(0xFF915B3C),
      icon: Icons.delivery_dining,
    ),
  ];

  static final List<MenuItemData> _recommendedMenus = [
    MenuItemData(name: 'Soho Signature Latte', price: 32000, tag: 'Best Seller'),
    MenuItemData(name: 'Caramel Cloud', price: 34000, tag: 'New'),
    MenuItemData(name: 'Pandan Oat Latte', price: 36000, tag: 'Seasonal'),
    MenuItemData(name: 'Cold Brew Citrus', price: 30000, tag: 'Refreshing'),
  ];

  static final List<PromoCardData> _discountPromos = [
    PromoCardData(
      title: 'Diskon 50%',
      description: 'Untuk pengguna baru, min. transaksi Rp40.000',
      icon: Icons.local_offer_outlined,
    ),
    PromoCardData(
      title: 'Weekend Treat',
      description: 'Cashback 20% untuk pembayaran e-wallet',
      icon: Icons.wallet_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const FadeSlide(
                  delay: 0,
                  child: HomeHeader(),
                ),
                const SizedBox(height: 12),
                const FadeSlide(
                  delay: 80,
                  child: RewardCard(points: 120),
                ),
                const SizedBox(height: 16),
                FadeSlide(
                  delay: 130,
                  child: PromoCarousel(
                    banners: _banners,
                    promoIndex: _promoIndex,
                    onPageChanged: (index) {
                      setState(() => _promoIndex = index);
                    },
                  ),
                ),
                const SizedBox(height: 18),
                const FadeSlide(
                  delay: 180,
                  child: SectionTitle(title: 'Pesan Sekarang'),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: ServiceOptionCard(
                          title: 'Pick Up',
                          subtitle: 'Ambil di store tanpa antri',
                          icon: Icons.storefront_outlined,
                          borderColor: SohoTheme.darkGreen,
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ServiceOptionCard(
                          title: 'Delivery',
                          subtitle: 'Pesanan diantar ke lokasi',
                          icon: Icons.delivery_dining,
                          borderColor: SohoTheme.coffee,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                const FadeSlide(
                  delay: 220,
                  child: SectionTitle(title: 'Recommended Menu'),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverList.builder(
              itemCount: _recommendedMenus.length,
              itemBuilder: (context, index) {
                return FadeSlide(
                  delay: 230 + (index * 35),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: MenuCard(item: _recommendedMenus[index]),
                  ),
                );
              },
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 4)),
          const SliverToBoxAdapter(
            child: FadeSlide(
              delay: 360,
              child: SectionTitle(title: 'Promo / Diskon'),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            sliver: SliverList.builder(
              itemCount: _discountPromos.length,
              itemBuilder: (context, index) {
                return FadeSlide(
                  delay: 370 + (index * 30),
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: PromoListCard(data: _discountPromos[index]),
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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$points Poin',
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: SohoTheme.darkGreen,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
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

  final List<PromoBanner> banners;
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
            enlargeCenterPage: true,
            viewportFraction: 0.91,
            height: 170,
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

  final PromoBanner data;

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
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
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
    );
  }
}

class MenuCard extends StatelessWidget {
  const MenuCard({super.key, required this.item});

  final MenuItemData item;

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
              child: const Icon(Icons.local_cafe, size: 28, color: SohoTheme.darkGreen),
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
                  Text(item.tag, style: const TextStyle(color: Colors.black54)),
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
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

class PromoListCard extends StatelessWidget {
  const PromoListCard({super.key, required this.data});

  final PromoCardData data;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        leading: CircleAvatar(
          backgroundColor: SohoTheme.cream,
          child: Icon(data.icon, color: SohoTheme.darkGreen),
        ),
        title: Text(
          data.title,
          style: const TextStyle(
            color: SohoTheme.darkGreen,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(data.description),
        trailing: const Icon(Icons.chevron_right),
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

class SimplePage extends StatelessWidget {
  const SimplePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title Page',
        style: const TextStyle(
          fontSize: 24,
          color: SohoTheme.darkGreen,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class PromoBanner {
  PromoBanner({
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

class MenuItemData {
  MenuItemData({required this.name, required this.price, required this.tag});

  final String name;
  final int price;
  final String tag;
}

class PromoCardData {
  PromoCardData({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}
