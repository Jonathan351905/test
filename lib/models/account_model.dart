import 'package:flutter/material.dart';
import '../services/account_service.dart';

class AccountModel extends ChangeNotifier {
  List<Account> _accounts = [];
  bool _isLoading = false;
  String? _error;
  String _searchQuery = '';

  List<Account> get accounts => _accounts;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String get searchQuery => _searchQuery;

  List<Account> get filteredAccounts {
    if (_searchQuery.isEmpty) return _accounts;
    
    return _accounts.where((account) {
      final query = _searchQuery.toLowerCase();
      return account.name.toLowerCase().contains(query) ||
             account.accountNumber.contains(_searchQuery) ||
             account.accountType.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> loadAccounts() async {
    _setLoading(true);
    _clearError();
    
    try {
      final accounts = await AccountService.getAccounts();
      _accounts = accounts;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> refreshAccounts() async {
    _setLoading(true);
    _clearError();
    
    try {
      final accounts = await AccountService.refreshAccounts();
      _accounts = accounts;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  Future<void> searchAccounts(String query) async {
    _searchQuery = query;
    notifyListeners();
    
    if (query.isEmpty) {
      await loadAccounts();
      return;
    }
    
    _setLoading(true);
    _clearError();
    
    try {
      final accounts = await AccountService.searchAccounts(query);
      _accounts = accounts;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = null;
    notifyListeners();
  }

  void clearSearch() {
    _searchQuery = '';
    notifyListeners();
  }
}
