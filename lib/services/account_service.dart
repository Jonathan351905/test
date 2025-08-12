import 'dart:math';

class Account {
  final String id;
  final String name;
  final String accountNumber;
  final double balance;
  final String currency;
  final String status;
  final DateTime lastTransaction;
  final String accountType;

  Account({
    required this.id,
    required this.name,
    required this.accountNumber,
    required this.balance,
    required this.currency,
    required this.status,
    required this.lastTransaction,
    required this.accountType,
  });

  factory Account.fromJson(Map<String, dynamic> json) {
    return Account(
      id: json['id'],
      name: json['name'],
      accountNumber: json['accountNumber'],
      balance: json['balance'].toDouble(),
      currency: json['currency'],
      status: json['status'],
      lastTransaction: DateTime.parse(json['lastTransaction']),
      accountType: json['accountType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'accountNumber': accountNumber,
      'balance': balance,
      'currency': currency,
      'status': status,
      'lastTransaction': lastTransaction.toIso8601String(),
      'accountType': accountType,
    };
  }
}

class AccountService {
  // Simulate network delay
  static const Duration _networkDelay = Duration(milliseconds: 800);

  // Generate dummy account data
  static List<Map<String, dynamic>> _generateDummyData() {
    final random = Random();
    final accountTypes = ['Savings', 'Checking', 'Investment', 'Business'];
    final statuses = ['Active', 'Pending', 'Suspended'];
    final currencies = ['USD', 'EUR', 'GBP', 'JPY'];
    
    return List.generate(15, (index) {
      final accountType = accountTypes[random.nextInt(accountTypes.length)];
      final status = statuses[random.nextInt(statuses.length)];
      final currency = currencies[random.nextInt(currencies.length)];
      
      return {
        'id': 'acc_${(index + 1).toString().padLeft(3, '0')}',
        'name': 'Account ${index + 1}',
        'accountNumber': '****${random.nextInt(9000) + 1000}',
        'balance': (random.nextDouble() * 100000).roundToDouble(),
        'currency': currency,
        'status': status,
        'lastTransaction': DateTime.now().subtract(Duration(days: random.nextInt(30))).toIso8601String(),
        'accountType': accountType,
      };
    });
  }

  // Simulate API call to fetch accounts
  static Future<List<Account>> getAccounts() async {
    // Simulate network delay
    await Future.delayed(_networkDelay);
    
    // Simulate occasional network errors (5% chance)
    if (Random().nextDouble() < 0.05) {
      throw Exception('Network error occurred');
    }
    
    final dummyData = _generateDummyData();
    return dummyData.map((json) => Account.fromJson(json)).toList();
  }

  // Simulate API call to fetch a single account
  static Future<Account> getAccount(String id) async {
    await Future.delayed(_networkDelay);
    
    final dummyData = _generateDummyData();
    final accountData = dummyData.firstWhere(
      (data) => data['id'] == id,
      orElse: () => throw Exception('Account not found'),
    );
    
    return Account.fromJson(accountData);
  }

  // Simulate API call to search accounts
  static Future<List<Account>> searchAccounts(String query) async {
    await Future.delayed(_networkDelay);
    
    final allAccounts = await getAccounts();
    final lowercaseQuery = query.toLowerCase();
    
    return allAccounts.where((account) {
      return account.name.toLowerCase().contains(lowercaseQuery) ||
             account.accountNumber.contains(query) ||
             account.accountType.toLowerCase().contains(lowercaseQuery);
    }).toList();
  }

  // Simulate API call to refresh accounts
  static Future<List<Account>> refreshAccounts() async {
    await Future.delayed(_networkDelay);
    return getAccounts();
  }
}
