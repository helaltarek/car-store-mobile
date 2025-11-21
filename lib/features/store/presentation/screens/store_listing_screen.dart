import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/store_provider.dart';
import '../widgets/store_card.dart';
import '../../../../utils/constants.dart';

class StoreListingScreen extends StatefulWidget {
  const StoreListingScreen({super.key});

  @override
  State<StoreListingScreen> createState() => _StoreListingScreenState();
}

class _StoreListingScreenState extends State<StoreListingScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Load stores when screen opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StoreProvider>().loadStores(context);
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
      context.read<StoreProvider>().loadMoreStores();
    }
  }

  void _onSearchChanged(String query) {
    context.read<StoreProvider>().setSearchQuery(query, context);
  }

  @override
  Widget build(BuildContext context) {
    final storeProvider = Provider.of<StoreProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Stores',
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
                hintText: 'Search stores...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.secondarySilver,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(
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

          // Stores List
          Expanded(
            child: storeProvider.isLoading && storeProvider.stores.isEmpty
                ? const Center(child: CircularProgressIndicator())
                : storeProvider.stores.isEmpty
                    ? _buildEmptyState()
                    : _buildStoresList(storeProvider),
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
            Icons.store_outlined,
            size: 80,
            color: AppColors.secondarySilver,
          ),
          const SizedBox(height: AppDimensions.spacing16),
          Text(
            'No stores found',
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

  Widget _buildStoresList(StoreProvider storeProvider) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacing16),
      itemCount: storeProvider.stores.length + (storeProvider.hasMore ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == storeProvider.stores.length) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(AppDimensions.spacing16),
              child: CircularProgressIndicator(),
            ),
          );
        }

        final store = storeProvider.stores[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppDimensions.spacing12),
          child: StoreCard(
            store: store,
            onTap: () {
              // TODO: Navigate to store detail screen
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Navigate to ${store.name}')),
              );
            },
          ),
        );
      },
    );
  }
}
