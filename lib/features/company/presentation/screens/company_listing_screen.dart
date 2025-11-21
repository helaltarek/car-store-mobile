import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/company_provider.dart';
import '../widgets/company_card.dart';
import '../../../../utils/constants.dart';

class CompanyListingScreen extends StatefulWidget {
  const CompanyListingScreen({super.key});

  @override
  State<CompanyListingScreen> createState() => _CompanyListingScreenState();
}

class _CompanyListingScreenState extends State<CompanyListingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load companies when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CompanyProvider>().loadCompanies();
    });

    // Add scroll listener for pagination
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels ==
        _scrollController.position.maxScrollExtent) {
      context.read<CompanyProvider>().loadMoreCompanies();
    }
  }

  void _onSearchChanged(String query) {
    context.read<CompanyProvider>().setSearchQuery(query);
  }

  @override
  Widget build(BuildContext context) {
    final companyProvider = Provider.of<CompanyProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Companies',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(AppDimensions.spacing16),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search companies...',
                prefixIcon: Icon(
                  Icons.search,
                  color: AppColors.secondarySilver,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear,
                          color: AppColors.secondarySilver,
                        ),
                        onPressed: () {
                          _searchController.clear();
                          _onSearchChanged('');
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  borderSide: BorderSide(color: AppColors.secondarySilver),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  borderSide: BorderSide(color: AppColors.secondarySilver),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  borderSide:
                      BorderSide(color: AppColors.primaryDark, width: 2),
                ),
                filled: true,
                fillColor: AppColors.backgroundLight,
              ),
            ),
          ),

          // Companies List
          Expanded(
            child:
                companyProvider.isLoading && companyProvider.companies.isEmpty
                    ? const Center(child: CircularProgressIndicator())
                    : companyProvider.companies.isEmpty
                        ? _buildEmptyState()
                        : _buildCompaniesList(companyProvider),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.business_outlined,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'No companies found',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Text(
            'Try adjusting your search',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompaniesList(CompanyProvider companyProvider) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
      itemCount:
          companyProvider.companies.length + (companyProvider.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == companyProvider.companies.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.spacing16),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final company = companyProvider.companies[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: CompanyCard(
            company: company,
            onTap: () {
              // TODO: Navigate to company detail screen
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Navigate to ${company.name}')),
              );
            },
          ),
        );
      },
    );
  }
}
