import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/models.dart';
import '../models/coffee_model.dart';
import '../core/themes/app_theme.dart';
import '../core/constants/app_constants.dart';
import '../providers/providers.dart';

class FeaturedCoffeeCard extends ConsumerWidget {
  final CoffeeModel coffee;
  final VoidCallback? onTap;
  final VoidCallback? onFavoriteTap;

  const FeaturedCoffeeCard({
    super.key,
    required this.coffee,
    this.onTap,
    this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    return Card(
      elevation: 2,
      shadowColor: AppColors.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusL),
        child: Container(
          width: 120,
          padding: const EdgeInsets.all(AppConstants.spacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Coffee icon
              Container(
                height: 100,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppConstants.borderRadiusM),
                  color: AppColors.warmBeige.withValues(alpha: 0.5),
                ),
                child: Icon(
                  Icons.coffee,
                  size: 60,
                  color: AppColors.primaryBrown,
                ),
              ),

              const SizedBox(height: AppConstants.spacingS),

              // Coffee name
              Text(
                coffee.name,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.onSurface,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),

              //const SizedBox(height: AppConstants.spacingXS),

              // Coffee description
              // Text(
              //   coffee.description,
              //   style: Theme.of(context).textTheme.bodySmall?.copyWith(
              //     color: AppColors.onSurfaceVariant,
              //   ),
              //   maxLines: 2,
              //   overflow: TextOverflow.ellipsis,
              // ),

              const SizedBox(height: AppConstants.spacingS),

              // Rating and price
              Row(
                children: [
                  Icon(
                    Icons.star,
                    size: 14,
                    color: AppColors.warning,
                  ),
                  const SizedBox(width: 2),
                  Text(
                    '${coffee.rating.toStringAsFixed(1)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(width: AppConstants.spacingS),
                  Expanded(
                    child: Text(
                      '\$${coffee.price.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        color: AppColors.primaryBrown,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}