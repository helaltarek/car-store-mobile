import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../product/domain/entities/product_entity.dart';
import '../../../store/domain/entities/store_entity.dart';
import '../../../company/domain/entities/company_entity.dart';
import '../../../product/presentation/widget/product_card.dart';
import '../../../store/presentation/widgets/store_card.dart';
import '../../../company/presentation/widgets/company_card.dart';
import '../../../store/presentation/screens/store_listing_screen.dart';
import '../../../company/presentation/screens/company_listing_screen.dart';
import '../provider/search_provider.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/constants.dart';

class SearchResultsScreen extends StatefulWidget {
  final String query;

  const SearchResultsScreen({super.key, required this.query});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<SearchProvider>(context, listen: false).search(widget.query);
    });
  }

  @override
  Widget build(BuildContext context) {
    final searchProvider = Provider.of<SearchProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Search Results for "${widget.query}"'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: searchProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : searchProvider.error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error, size: 64, color: Colors.red),
                      const SizedBox(height: AppDimensions.spacing16),
                      Text(
                        searchProvider.error!,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                )
              : _buildResults(searchProvider),
    );
  }

  Widget _buildResults(SearchProvider provider) {
    final products = provider.products;
    final stores = provider.stores;
    final companies = provider.companies;
    final services = provider.services;

    if (products.isEmpty &&
        stores.isEmpty &&
        companies.isEmpty &&
        services.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.search_off, size: 64, color: Colors.grey),
            const SizedBox(height: AppDimensions.spacing16),
            Text(
              'No results found for "${widget.query}"',
              style: Theme.of(context).textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }

    return DefaultTabController(
      length: 4,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Products'),
              Tab(text: 'Stores'),
              Tab(text: 'Companies'),
              Tab(text: 'Services'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildProductsTab(products),
                _buildStoresTab(stores),
                _buildCompaniesTab(companies),
                _buildServicesTab(services),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsTab(List<dynamic> products) {
    if (products.isEmpty) {
      return const Center(child: Text('No products found'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = ProductEntity.fromJson(products[index]);
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: ProductCard(
            product: product,
            onTap: () => Navigator.of(context).pushNamed(
              Routes.productDetail,
              arguments: product,
            ),
          ),
        );
      },
    );
  }

  Widget _buildStoresTab(List<dynamic> stores) {
    if (stores.isEmpty) {
      return const Center(child: Text('No stores found'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: stores.length,
      itemBuilder: (context, index) {
        final store = StoreEntity.fromJson(stores[index]);
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: StoreCard(
            store: store,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const StoreListingScreen(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCompaniesTab(List<dynamic> companies) {
    if (companies.isEmpty) {
      return const Center(child: Text('No companies found'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: companies.length,
      itemBuilder: (context, index) {
        final company = CompanyEntity.fromJson(companies[index]);
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: CompanyCard(
            company: company,
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const CompanyListingScreen(),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildServicesTab(List<dynamic> services) {
    if (services.isEmpty) {
      return const Center(child: Text('No services found'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.spacing16),
      itemCount: services.length,
      itemBuilder: (context, index) {
        // For now, display service as a simple card
        final service = services[index];
        return Container(
          margin: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(AppDimensions.radius16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListTile(
            title: Text(service['name'] ?? 'Service'),
            subtitle: Text(service['description'] ?? ''),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // TODO: Navigate to service detail
            },
          ),
        );
      },
    );
  }
}
