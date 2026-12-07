import 'package:material_ui/material_ui.dart';

import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_page.dart';
import 'edit_transaction_page.dart';

class AllTransactionsPage extends StatefulWidget {
  const AllTransactionsPage({super.key});

  @override
  State<AllTransactionsPage> createState() => _AllTransactionsPageState();
}

class _AllTransactionsPageState extends State<AllTransactionsPage> {
  final TransactionRepository _repository = TransactionRepository();

  List<TransactionModel> _transactions = [];
  bool _isLoading = true;

  String _selectedFilter = 'All';

  @override
  void initState() {
    super.initState();
    _loadTransactions();
  }

  Future<void> _loadTransactions() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final transactions = await _repository.getAllTransactions();

      if (!mounted) return;

      setState(() {
        _transactions = transactions;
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

  String _formatCurrency(double amount) {
    final value = amount.round().toString();

    final formatted = value.replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => '.',
    );

    return 'Rp $formatted';
  }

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

  Future<void> _openAddTransactionPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddTransactionPage(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await _loadTransactions();
    }
  }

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
      await _loadTransactions();
    }
  }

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

      await _loadTransactions();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Transaction deleted successfully'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to delete transaction: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredTransactions = _transactions.where((transaction) {
      if (_selectedFilter == 'All') return true;
      return transaction.type == _selectedFilter;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Transactions'),
        centerTitle: true,
      ),

      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : RefreshIndicator(
              onRefresh: _loadTransactions,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                children: [
                  // Transaction Count
                  Text(
                    '${_transactions.length} transactions recorded',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 14,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Filter Buttons
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'All',
                        label: Text('All'),
                      ),
                      ButtonSegment(
                        value: 'Income',
                        label: Text('Income'),
                      ),
                      ButtonSegment(
                        value: 'Expense',
                        label: Text('Expense'),
                      ),
                    ],
                    selected: {_selectedFilter},
                    onSelectionChanged: (selection) {
                      setState(() {
                        _selectedFilter = selection.first;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  // Transaction List
                  if (filteredTransactions.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 60),
                      child: Column(
                        children: [
                          Icon(
                            Icons.receipt_long,
                            size: 55,
                            color: Colors.grey[400],
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _transactions.isEmpty
                                ? 'No transactions yet'
                                : 'No $_selectedFilter transactions',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...filteredTransactions.map((transaction) {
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

      floatingActionButton: FloatingActionButton(
        onPressed: _openAddTransactionPage,
        backgroundColor: const Color(0xFF6C4EC1),
        foregroundColor: Colors.white,
        child: const Icon(Icons.add, size: 30),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        selectedItemColor: const Color(0xFF6C4EC1),
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          if (index == 0) {
            Navigator.pop(context);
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
