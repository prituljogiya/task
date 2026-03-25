import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/app_constants.dart';

class ProductGallery extends StatefulWidget {
  const ProductGallery({
    super.key,
    required this.images,
  });

  final List<String> images;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  late final PageController _pageController;
  int _activePage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.9);
  }

  @override
  void didUpdateWidget(covariant ProductGallery oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.images.isEmpty) {
      if (_activePage != 0) {
        setState(() => _activePage = 0);
      }
      return;
    }

    final maxIndex = widget.images.length - 1;
    final clamped = _activePage.clamp(0, maxIndex);
    if (clamped != _activePage) {
      setState(() => _activePage = clamped);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (_pageController.hasClients) {
          _pageController.jumpToPage(clamped);
        }
      });
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return Container(
        height: 260,
        width: double.infinity,
        color: AppColors.surface,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported, color: AppColors.disabled),
      );
    }

    return Column(
      children: [
        SizedBox(
          height: 280,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.images.length,
            onPageChanged: (index) => setState(() => _activePage = index),
            itemBuilder: (_, i) => Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: ClipRRect(
                borderRadius: AppRadius.card,
                child: CachedNetworkImage(
                  imageUrl: widget.images[i],
                  fit: BoxFit.cover,
                  placeholder: (_, __) => const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                  errorWidget: (_, __, ___) => Container(
                    color: AppColors.surface,
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.broken_image,
                      color: AppColors.disabled,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.images.length,
            (index) => AnimatedContainer(
              duration: AppDuration.fast,
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 7,
              width: _activePage == index ? 22 : 7,
              decoration: BoxDecoration(
                color: _activePage == index ? AppColors.primary : AppColors.border,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

