import 'package:material_ui/material_ui.dart';

class TransactionTile extends StatelessWidget {
  final String title;
  final String category;
  final String date;
  final String amount;
  final bool isIncome;
  final IconData icon;

  const TransactionTile({
    super.key,
    required this.title,
    required this.category,
    required this.date,
    required this.amount,
    required this.isIncome,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final Color amountColor = isIncome
        ? const Color(0xFF2E9D68)
        : const Color(0xFF463E70);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: const Color(0xFFEFECFD),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF6C4EC1),
              size: 23,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF463E70),
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  '$category • $date',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF887FA6),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Text(
            '${isIncome ? '+' : '-'}$amount',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}
