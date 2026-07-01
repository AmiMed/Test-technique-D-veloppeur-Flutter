import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';

/// Un widget qui affiche le contenu détaillé du marché boursier dans un modal.
class MarketDetailContent extends StatelessWidget {
  const MarketDetailContent({super.key});

  static void show(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Ouverture du marché complet...'),
        duration: Duration(seconds: 1),
      ),
    );

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: "Fermer",
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (context, _, __) => const MarketDetailContent(),
      transitionBuilder: (context, animation, _, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.85,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24), 
            bottomLeft: Radius.circular(24),
          ),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(-4, 0)),
          ],
        ),
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Row(
                  children: [
                    const Text('Marchés Boursiers', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                    const Spacer(),
                    IconButton(icon: const Icon(Icons.close), onPressed: () => Navigator.pop(context)),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                  itemCount: _fakeMarkets.length,
                  separatorBuilder: (_, __) => const Divider(height: 1, indent: AppSpacing.lg, endIndent: AppSpacing.lg),
                  itemBuilder: (context, index) {
                    final market = _fakeMarkets[index];
                    return ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      leading: Container(
                        width: 4,
                        height: 30,
                        decoration: BoxDecoration(
                          color: market['isUp'] ? AppColors.marketUp : AppColors.marketDown, 
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      title: Text(market['name'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
                      subtitle: Text(market['value'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      trailing: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(market['variation'], style: TextStyle(fontWeight: FontWeight.bold, color: market['isUp'] ? AppColors.marketUp : AppColors.marketDown, fontSize: 14)),
                          const SizedBox(height: 2),
                          const Icon(Icons.show_chart, size: 16, color: Colors.grey),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


/// Une liste de marchés boursiers fictifs pour la démonstration.
  static final List<Map<String, dynamic>> _fakeMarkets = [
    {'name': 'CAC 40', 'value': '7 456.20', 'variation': '+1.24%', 'isUp': true},
    {'name': 'NASDAQ', 'value': '18 234.50', 'variation': '-0.45%', 'isUp': false},
    {'name': 'DOW JONES', 'value': '39 150.30', 'variation': '+0.82%', 'isUp': true},
    {'name': 'EUR/USD', 'value': '1.0856', 'variation': '-0.12%', 'isUp': false},
    {'name': 'GOLD', 'value': '2 412.50', 'variation': '+2.10%', 'isUp': true},
    {'name': 'BITCOIN', 'value': '68 450.00', 'variation': '+5.30%', 'isUp': true},
    {'name': 'NIKKEI 225', 'value': '38 487.90', 'variation': '-1.05%', 'isUp': false},
    {'name': 'FTSE 100', 'value': '8 275.40', 'variation': '+0.15%', 'isUp': true},
  ];
}