import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../utils/constants.dart';
import '../../domain/entities/company_entity.dart';

class CompanyCard extends StatelessWidget {
  final CompanyEntity company;
  final VoidCallback? onTap;

  const CompanyCard({
    super.key,
    required this.company,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppDimensions.radius16),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          child: Column(
            children: [
              // Company Logo
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  color: AppColors.secondarySilver.withOpacity(0.1),
                ),
                child: company.logoUrl != null
                    ? ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppDimensions.radius12),
                        child: CachedNetworkImage(
                          imageUrl: company.logoUrl!,
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                            color: AppColors.secondarySilver.withOpacity(0.2),
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                    AppColors.primaryDark),
                              ),
                            ),
                          ),
                          errorWidget: (context, url, error) => Icon(
                            Icons.business,
                            color: AppColors.secondarySilver,
                            size: 40,
                          ),
                        ),
                      )
                    : Icon(
                        Icons.business,
                        color: AppColors.secondarySilver,
                        size: 40,
                      ),
              ),

              const SizedBox(height: AppDimensions.spacing16),

              // Company Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Company Name
                    Text(
                      company.name,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            height: 1.2,
                          ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const SizedBox(height: AppDimensions.spacing8),

                    // Company Description
                    if (company.description != null &&
                        company.description!.isNotEmpty)
                      Text(
                        company.description!,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.textSecondary,
                            ),
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),

                    const SizedBox(height: AppDimensions.spacing8),

                    // Company Details Row
                    if (company.employeeCount != null ||
                        company.website != null)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (company.employeeCount != null) ...[
                            Icon(
                              Icons.people,
                              size: 16,
                              color: AppColors.secondarySilver,
                            ),
                            const SizedBox(width: AppDimensions.spacing4),
                            Text(
                              '${company.employeeCount}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                          ],
                          if (company.employeeCount != null &&
                              company.website != null) ...[
                            const SizedBox(width: AppDimensions.spacing8),
                            Container(
                              width: 1,
                              height: 12,
                              color: AppColors.secondarySilver.withOpacity(0.3),
                            ),
                            const SizedBox(width: AppDimensions.spacing8),
                          ],
                          if (company.website != null) ...[
                            Icon(
                              Icons.language,
                              size: 16,
                              color: AppColors.secondarySilver,
                            ),
                            const SizedBox(width: AppDimensions.spacing4),
                            Expanded(
                              child: Text(
                                company.website!,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: AppColors.primaryDark,
                                      decoration: TextDecoration.underline,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
