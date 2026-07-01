import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/theme/app_colors.dart';
import '../../../data/models/stock_index.dart';
import 'market_detail_content.dart'; 

/// Un widget qui affiche une barre de ticker boursier avec défilement automatique et un bouton "Voir plus".
class StockTickerBar extends StatefulWidget {
  final List<StockIndex> indices;

  const StockTickerBar({super.key, required this.indices});

  @override
  State<StockTickerBar> createState() => _StockTickerBarState();
}

// Un widget d'état pour gérer le défilement automatique de la barre de ticker boursier.
class _StockTickerBarState extends State<StockTickerBar> {
  late ScrollController _scrollController;
  late Timer _timer;
  double _scrollPosition = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_scrollController.hasClients) {
        final maxScroll = _scrollController.position.maxScrollExtent;

        if (_scrollPosition >= maxScroll) {
          _scrollPosition = 0.0;
          _scrollController.jumpTo(0.0);
        } else {
          _scrollPosition += 0.5;
          _scrollController.jumpTo(_scrollPosition);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 36,
      color: AppColors.surface,
      child: Stack(
        children: [
          Positioned.fill(
            right: 95,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: widget.indices.length * 10,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.lg),
              itemBuilder: (context, index) {
                final realIndex = index % widget.indices.length;
                return _StockChip(index: widget.indices[realIndex]);
              },
            ),
          ),

          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.surface.withOpacity(0),
                    AppColors.surface,
                  ],
                  stops: const [0.0, 0.4],
                ),
              ),
              padding: const EdgeInsets.only(left: 24, right: AppSpacing.lg),
              alignment: Alignment.centerRight,
              child: GestureDetector(
                onTap: () => MarketDetailContent.show(context),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Voir plus',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                    Icon(
                      Icons.chevron_right,
                      size: 14,
                      color: AppColors.primary,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Un widget privé pour représenter un chip de ticker boursier stylisé.
class _StockChip extends StatelessWidget {
  final StockIndex index;

  const _StockChip({required this.index});

  @override
  Widget build(BuildContext context) {
    final color = index.isPositive ? AppColors.marketUp : AppColors.marketDown;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          index.label,
          style: const TextStyle(fontSize: 11, color: AppColors.textSecondary),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(
          index.formattedVariation,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
      ],
    );
  }
}