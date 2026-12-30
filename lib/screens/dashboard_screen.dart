import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/ghee_jar.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _homeSearchController = TextEditingController();
  final _shopSearchController = TextEditingController();
  int _selectedIndex = 0;
  int _cartCount = 0;
  String _query = '';

  @override
  void dispose() {
    _homeSearchController.dispose();
    _shopSearchController.dispose();
    super.dispose();
  }

  void _searchChanged(String value, {required bool fromHome}) {
    setState(() {
      _query = value;
      final otherController = fromHome
          ? _shopSearchController
          : _homeSearchController;
      if (otherController.text != value) {
        otherController.value = TextEditingValue(
          text: value,
          selection: TextSelection.collapsed(offset: value.length),
        );
      }
    });
  }

  void _addToCart(_GheeProduct product) {
    setState(() => _cartCount++);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.name} added to your bag'),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
        ),
      );
  }

  void _openShop() {
    setState(() => _selectedIndex = 1);
  }

  @override
  Widget build(BuildContext context) {
    final visibleProducts = _gheeProducts
        .where(
          (product) =>
              product.name.toLowerCase().contains(_query.toLowerCase()) ||
              product.size.toLowerCase().contains(_query.toLowerCase()),
        )
        .toList();

    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: [
            _HomePage(
              products: visibleProducts,
              searchController: _homeSearchController,
              cartCount: _cartCount,
              onSearchChanged: (value) => _searchChanged(value, fromHome: true),
              onAddToCart: _addToCart,
              onOpenShop: _openShop,
            ),
            _ShopPage(
              products: visibleProducts,
              searchController: _shopSearchController,
              onSearchChanged: (value) =>
                  _searchChanged(value, fromHome: false),
              onAddToCart: _addToCart,
            ),
            const _OrdersPage(),
            const _AccountPage(),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view_rounded),
            label: 'Shop',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            selectedIcon: Icon(Icons.inventory_2_outlined),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

class _HomePage extends StatelessWidget {
  const _HomePage({
    required this.products,
    required this.searchController,
    required this.cartCount,
    required this.onSearchChanged,
    required this.onAddToCart,
    required this.onOpenShop,
  });

  final List<_GheeProduct> products;
  final TextEditingController searchController;
  final int cartCount;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<_GheeProduct> onAddToCart;
  final VoidCallback onOpenShop;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(22, 14, 22, 20),
          sliver: SliverList(
            delegate: SliverChildListDelegate([
              _DashboardHeader(cartCount: cartCount),
              const SizedBox(height: 17),
              _SearchField(
                controller: searchController,
                onChanged: onSearchChanged,
              ),
              const SizedBox(height: 16),
              _HeroBanner(onShop: onOpenShop),
              const SizedBox(height: 21),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Your everyday essentials',
                      style: Theme.of(context).textTheme.titleLarge
                          ?.copyWith(fontSize: 16),
                    ),
                  ),
                  TextButton(
                    onPressed: onOpenShop,
                    style: TextButton.styleFrom(
                      foregroundColor: MithilaColors.greenDark,
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                    ),
                    child: const Text(
                      'View all',
                      style: TextStyle(fontSize: 11),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 7),
              SizedBox(
                height: 210,
                child: products.isEmpty
                    ? const _EmptyProducts()
                    : ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: products.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 12),
                        itemBuilder: (context, index) => _ProductCard(
                          product: products[index],
                          onAdd: () => onAddToCart(products[index]),
                        ),
                      ),
              ),
              const SizedBox(height: 16),
              const _TraditionNote(),
            ]),
          ),
        ),
      ],
    );
  }
}

class _DashboardHeader extends StatelessWidget {
  const _DashboardHeader({required this.cartCount});

  final int cartCount;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mithila Ghee',
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(fontSize: 19),
              ),
              const SizedBox(height: 3),
              const Text(
                'A little tradition. Every day.',
                style: TextStyle(color: MithilaColors.muted, fontSize: 11),
              ),
            ],
          ),
        ),
        Stack(
          clipBehavior: Clip.none,
          children: [
            IconButton.filledTonal(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Your bag is ready for something golden.'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              style: IconButton.styleFrom(
                backgroundColor: MithilaColors.paleGreen,
                foregroundColor: MithilaColors.greenDark,
              ),
              icon: const Icon(Icons.shopping_bag_outlined, size: 19),
            ),
            if (cartCount > 0)
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: MithilaColors.green,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '$cartCount',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      height: 1,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: 'Search for ghee',
        prefixIcon: const Icon(
          Icons.search,
          color: MithilaColors.muted,
          size: 21,
        ),
        filled: true,
        fillColor: const Color(0xFFF0F0E8),
        contentPadding: const EdgeInsets.symmetric(vertical: 12),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: const BorderSide(color: MithilaColors.green, width: 1),
        ),
      ),
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({required this.onShop});

  final VoidCallback onShop;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 210,
      padding: const EdgeInsets.fromLTRB(17, 18, 8, 14),
      decoration: BoxDecoration(
        color: MithilaColors.cream,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'FROM MITHILA, WITH LOVE',
                  style: TextStyle(
                    color: MithilaColors.green,
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Golden ghee.\nSimple joy.',
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontSize: 25, height: 1.12),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Bring home a spoonful\nof everyday goodness.',
                  style: TextStyle(
                    color: MithilaColors.greenDark,
                    fontSize: 11,
                    height: 1.45,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 38,
                  child: FilledButton.icon(
                    onPressed: onShop,
                    iconAlignment: IconAlignment.end,
                    icon: const Icon(Icons.arrow_forward, size: 15),
                    label: const Text(
                      'Shop ghee',
                      style: TextStyle(fontSize: 11),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: MithilaColors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 4,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const GheeJar(height: 132),
                const SizedBox(height: 4),
                Text(
                  'TRADITION IN EVERY SPOON',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: MithilaColors.greenDark,
                    fontSize: 6,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product, required this.onAdd});

  final _GheeProduct product;
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 158,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: MithilaColors.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 98,
              width: double.infinity,
              color: const Color(0xFFF2F0E5),
              alignment: Alignment.center,
              child: GheeJar(height: 86),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 5, 8, 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: MithilaColors.greenDark,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    product.size,
                    style: const TextStyle(
                      color: MithilaColors.muted,
                      fontSize: 10,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Rs ${product.price}',
                          style: const TextStyle(
                            color: MithilaColors.greenDark,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 31,
                        height: 31,
                        child: IconButton.filled(
                          onPressed: onAdd,
                          padding: EdgeInsets.zero,
                          style: IconButton.styleFrom(
                            backgroundColor: MithilaColors.green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(9),
                            ),
                          ),
                          icon: const Icon(Icons.add, size: 19),
                        ),
                      ),
                    ],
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

class _EmptyProducts extends StatelessWidget {
  const _EmptyProducts();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'No ghee found. Try another search.',
        style: TextStyle(color: MithilaColors.muted, fontSize: 12),
      ),
    );
  }
}

class _TraditionNote extends StatelessWidget {
  const _TraditionNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: MithilaColors.paleGreen,
        borderRadius: BorderRadius.circular(11),
      ),
      child: const Row(
        children: [
          Icon(Icons.eco_outlined, size: 17, color: MithilaColors.greenDark),
          SizedBox(width: 9),
          Text(
            'Rooted in tradition. Made for today.',
            style: TextStyle(color: MithilaColors.greenDark, fontSize: 10),
          ),
        ],
      ),
    );
  }
}

class _ShopPage extends StatelessWidget {
  const _ShopPage({
    required this.products,
    required this.searchController,
    required this.onSearchChanged,
    required this.onAddToCart,
  });

  final List<_GheeProduct> products;
  final TextEditingController searchController;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<_GheeProduct> onAddToCart;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Shop ghee',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontSize: 25),
          ),
          const SizedBox(height: 5),
          const Text(
            'Small-batch goodness, made with care.',
            style: TextStyle(color: MithilaColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 17),
          _SearchField(
            controller: searchController,
            onChanged: onSearchChanged,
          ),
          const SizedBox(height: 16),
          Expanded(
            child: products.isEmpty
                ? const _EmptyProducts()
                : GridView.builder(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    itemCount: products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          mainAxisExtent: 210,
                        ),
                    itemBuilder: (context, index) => _ProductCard(
                      product: products[index],
                      onAdd: () => onAddToCart(products[index]),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _OrdersPage extends StatelessWidget {
  const _OrdersPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
      children: [
        Text(
          'Your orders',
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontSize: 25),
        ),
        const SizedBox(height: 5),
        const Text(
          'A little goodness, on its way.',
          style: TextStyle(color: MithilaColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: MithilaColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Order #MG-1042',
                      style: TextStyle(
                        color: MithilaColors.greenDark,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: MithilaColors.paleGreen,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'On its way',
                      style: TextStyle(
                        color: MithilaColors.green,
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                'Placed 28 Dec 2026',
                style: TextStyle(color: MithilaColors.muted, fontSize: 11),
              ),
              const Divider(height: 24, color: MithilaColors.line),
              const Row(
                children: [
                  GheeJar(height: 62),
                  SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Classic Cow Ghee',
                          style: TextStyle(
                            color: MithilaColors.greenDark,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '500 ml  ·  Qty 1',
                          style: TextStyle(
                            color: MithilaColors.muted,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Rs 649',
                    style: TextStyle(
                      color: MithilaColors.greenDark,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
              const Divider(height: 22, color: MithilaColors.line),
              const Row(
                children: [
                  Icon(
                    Icons.local_shipping_outlined,
                    color: MithilaColors.green,
                    size: 17,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Estimated delivery: 2 Jan 2027',
                      style: TextStyle(
                        color: MithilaColors.greenDark,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AccountPage extends StatelessWidget {
  const _AccountPage();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
      children: [
        Text(
          'Your account',
          style: Theme.of(context).textTheme.headlineMedium
              ?.copyWith(fontSize: 25),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: MithilaColors.paleGreen,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            children: [
              CircleAvatar(
                radius: 25,
                backgroundColor: MithilaColors.green,
                foregroundColor: Colors.white,
                child: Icon(Icons.person_outline),
              ),
              SizedBox(width: 13),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Namaste, Ghee Lover',
                    style: TextStyle(
                      color: MithilaColors.greenDark,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Welcome to the Mithila family',
                    style: TextStyle(color: MithilaColors.muted, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const _AccountTile(
          icon: Icons.location_on_outlined,
          title: 'Delivery addresses',
          subtitle: 'Manage your saved addresses',
        ),
        const _AccountTile(
          icon: Icons.favorite_border,
          title: 'Your favourites',
          subtitle: 'The ghee you love most',
        ),
        const _AccountTile(
          icon: Icons.help_outline,
          title: 'Help & support',
          subtitle: 'We are here to help',
        ),
        const _AccountTile(
          icon: Icons.info_outline,
          title: 'About Mithila',
          subtitle: 'A tradition in every spoon',
        ),
      ],
    );
  }
}

class _AccountTile extends StatelessWidget {
  const _AccountTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 3, vertical: 3),
      leading: Icon(icon, color: MithilaColors.green, size: 21),
      title: Text(
        title,
        style: const TextStyle(
          color: MithilaColors.greenDark,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(color: MithilaColors.muted, fontSize: 10),
      ),
      trailing: const Icon(
        Icons.chevron_right,
        color: MithilaColors.muted,
        size: 19,
      ),
    );
  }
}

class _GheeProduct {
  const _GheeProduct({
    required this.name,
    required this.size,
    required this.price,
  });

  final String name;
  final String size;
  final int price;
}

const _gheeProducts = [
  _GheeProduct(name: 'Classic Cow Ghee', size: '500 ml', price: 649),
  _GheeProduct(name: 'Classic Cow Ghee', size: '1 litre', price: 1199),
  _GheeProduct(name: 'A2 Bilona Ghee', size: '500 ml', price: 899),
];
