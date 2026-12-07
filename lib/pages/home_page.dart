import 'package:material_ui/material_ui.dart';

import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_page.dart';
import 'edit_transaction_page.dart';
import 'all_transaction_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TransactionRepository _repository = TransactionRepository();

  double _totalIncome = 0;
  double _totalExpense = 0;
  double _totalBalance = 0;

  List<TransactionModel> _transactions = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadDashboardData();
  }

  // Load dashboard data from SQLite
  Future<void> _loadDashboardData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final transactions = await _repository.getAllTransactions();
      final income = await _repository.getTotalIncome();
      final expense = await _repository.getTotalExpense();

      if (!mounted) return;

      setState(() {
        _transactions = transactions;
        _totalIncome = income;
        _totalExpense = expense;
        _totalBalance = income - expense;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load transactions: $e')),
      );
    }
  }

  // Format currency to Indonesian Rupiah
  String _formatCurrency(double amount) {
    final value = amount.round().toString();

    final formatted = value.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );

    return 'Rp $formatted';
  }

  // Format date
  String _formatDate(String date) {
    try {
      final parsedDate = DateTime.parse(date);

      const months = [
        'January', 'February', 'March', 'April',
        'May', 'June', 'July', 'August',
        'September', 'October', 'November', 'December',
      ];

      return '${months[parsedDate.month - 1]} '
          '${parsedDate.day}, ${parsedDate.year}';
    } catch (_) {
      return date;
    }
  }

  // Get icon based on transaction category
  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'food & drinks':
        return Icons.restaurant;
      case 'transportation':
        return Icons.directions_car;
      case 'shopping':
        return Icons.shopping_bag;
      case 'education':
        return Icons.school;
      case 'health':
        return Icons.health_and_safety;
      case 'bills':
        return Icons.receipt_long;
      case 'salary':
        return Icons.account_balance_wallet;
      case 'freelance':
        return Icons.laptop;
      default:
        return Icons.payments;
    }
  }

  // Open Add Transaction Page
  Future<void> _openAddTransactionPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionPage(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await _loadDashboardData();
    }
  }

  // Open Edit Transaction Page
  Future<void> _openEditTransactionPage(
    TransactionModel transaction,
  ) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditTransactionPage(
          transaction: transaction,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await _loadDashboardData();
    }
  }

  // Delete Transaction with Confirmation
  Future<void> _deleteTransaction(
    TransactionModel transaction,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Transaction?'),
          content: Text(
            'Are you sure you want to delete "${transaction.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || transaction.id == null) return;

    try {
      await _repository.deleteTransaction(transaction.id!);

      if (!mounted) return;

      await _loadDashboardData();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transaction deleted successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to delete transaction: $e'),
        ),
      );
    }
  }

  // Open All Transactions Page
  Future<void> _openAllTransactionsPage() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AllTransactionsPage(),
      ),
    );

    if (!mounted) return;

    await _loadDashboardData();
  }

  @override
  Widget build(BuildContext context) {
    final recentTransactions = _transactions.take(5).toList();

    return Scaffold(
      body: SafeArea(
        child: _isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              )
            : RefreshIndicator(
                onRefresh: _loadDashboardData,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Welcome back,',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey[600],
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'Money Tracker',
                                style: TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF463E70),
                                ),
                              ),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEFECFD),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: const Icon(
                              Icons.account_balance_wallet_outlined,
                              color: Color(0xFF6C4EC1),
                              size: 28,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 32),

                      // Total Balance
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(0xFF6C4EC1),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Row(
                              children: [
                                Text(
                                  'Total Balance',
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(width: 12),
                                Icon(
                                  Icons.account_balance_wallet_outlined,
                                  color: Colors.white70,
                                  size: 20,
                                ),
                              ],
                            ),
                            const SizedBox(height: 20),
                            Text(
                              _formatCurrency(_totalBalance),
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Your current financial balance',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Income and Expense Cards
                      Row(
                        children: [
                          Expanded(
                            child: SummaryCard(
                              title: 'Income',
                              amount: _formatCurrency(_totalIncome),
                              icon: Icons.trending_up,
                              iconColor: Colors.green,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: SummaryCard(
                              title: 'Expense',
                              amount: _formatCurrency(_totalExpense),
                              icon: Icons.trending_down,
                              iconColor: Colors.redAccent,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      // Recent Transactions Header
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Recent Transactions',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF463E70),
                            ),
                          ),
                          GestureDetector(
                            onTap: _openAllTransactionsPage,
                            child: const Text(
                              'See All',
                              style: TextStyle(
                                color: Color(0xFF6C4EC1),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Recent Transactions List
                      if (recentTransactions.isEmpty)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 40,
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.receipt_long,
                                  size: 55,
                                  color: Colors.grey[400],
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'No transactions yet',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Tap + to add your first transaction.',
                                  style: TextStyle(
                                    color: Colors.grey[500],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                      else
                        ...recentTransactions.map((transaction) {
                          final isIncome = transaction.type == 'Income';

                          return Row(
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    _openEditTransactionPage(transaction);
                                  },
                                  child: TransactionTile(
                                    title: transaction.title,
                                    category: transaction.category,
                                    date: _formatDate(transaction.date),
                                    amount:
                                        '${isIncome ? '+' : '-'}${_formatCurrency(transaction.amount)}',
                                    isIncome: isIncome,
                                    icon: _getCategoryIcon(
                                      transaction.category,
                                    ),
                                  ),
                                ),
                              ),
                              PopupMenuButton<String>(
                                onSelected: (value) {
                                  if (value == 'edit') {
                                    _openEditTransactionPage(transaction);
                                  } else if (value == 'delete') {
                                    _deleteTransaction(transaction);
                                  }
                                },
                                itemBuilder: (context) => const [
                                  PopupMenuItem(
                                    value: 'edit',
                                    child: Row(
                                      children: [
                                        Icon(Icons.edit_outlined),
                                        SizedBox(width: 10),
                                        Text('Edit'),
                                      ],
                                    ),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.delete_outline,
                                          color: Colors.red,
                                        ),
                                        SizedBox(width: 10),
                                        Text('Delete'),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          );
                        }),
                    ],
                  ),
                ),
              ),
      ),

      // Add Transaction Button
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTransactionPage,
        backgroundColor: const Color(0xFF6C4EC1),
        foregroundColor: Colors.white,
        child: const Icon(
          Icons.add,
          size: 30,
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: const Color(0xFF6C4EC1),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 1) {
            _openAllTransactionsPage();
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            activeIcon: Icon(Icons.receipt_long),
            label: 'Transactions',
          ),
        ],
      ),
    );
  }
}
