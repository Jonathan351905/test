import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/account_model.dart';
import '../widgets/account_card.dart';
import '../widgets/search_bar.dart';

class AccountsScreen extends StatefulWidget {
  const AccountsScreen({Key? key}) : super(key: key);

  @override
  State<AccountsScreen> createState() => _AccountsScreenState();
}

class _AccountsScreenState extends State<AccountsScreen> {
  @override
  void initState() {
    super.initState();
    // Load accounts when screen initializes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AccountModel>().loadAccounts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          'My Accounts',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Color(0xFF6C757D)),
            onPressed: () {
              context.read<AccountModel>().refreshAccounts();
            },
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined, color: Color(0xFF6C757D)),
            onPressed: () {
              // Handle notifications
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Search and filter section
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CustomSearchBar(
                  onSearch: (query) {
                    context.read<AccountModel>().searchAccounts(query);
                  },
                  onClear: () {
                    context.read<AccountModel>().clearSearch();
                  },
                ),
                const SizedBox(height: 16),
                // Filter chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip('All', true),
                      const SizedBox(width: 8),
                      _buildFilterChip('Savings', false),
                      const SizedBox(width: 8),
                      _buildFilterChip('Checking', false),
                      const SizedBox(width: 8),
                      _buildFilterChip('Investment', false),
                      const SizedBox(width: 8),
                      _buildFilterChip('Business', false),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Accounts list
          Expanded(
            child: Consumer<AccountModel>(
              builder: (context, accountModel, child) {
                if (accountModel.isLoading) {
                  return const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF007AFF)),
                    ),
                  );
                }

                if (accountModel.error != null) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.error_outline,
                          size: 64,
                          color: Color(0xFF6C757D),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Error loading accounts',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF6C757D),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          accountModel.error!,
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF6C757D),
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: () {
                            accountModel.loadAccounts();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (accountModel.filteredAccounts.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.account_balance_outlined,
                          size: 64,
                          color: Color(0xFF6C757D),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          accountModel.searchQuery.isEmpty
                              ? 'No accounts found'
                              : 'No accounts match your search',
                          style: TextStyle(
                            fontSize: 18,
                            color: Color(0xFF6C757D),
                          ),
                        ),
                        if (accountModel.searchQuery.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          TextButton(
                            onPressed: () {
                              accountModel.clearSearch();
                            },
                            child: const Text('Clear search'),
                          ),
                        ],
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () => accountModel.refreshAccounts(),
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: accountModel.filteredAccounts.length,
                    itemBuilder: (context, index) {
                      final account = accountModel.filteredAccounts[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: AccountCard(account: account),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Handle add new account
        },
        backgroundColor: const Color(0xFF007AFF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return FilterChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color(0xFF6C757D),
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      onSelected: (selected) {
        // Handle filter selection
      },
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFF007AFF),
      side: BorderSide(
        color: isSelected ? const Color(0xFF007AFF) : const Color(0xFFE9ECEF),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}
