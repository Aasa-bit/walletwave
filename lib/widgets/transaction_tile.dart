import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../models/transaction.dart';

class TransactionTile extends StatelessWidget {
  final Transaction transaction;
  final VoidCallback? onTap;

  const TransactionTile({super.key, required this.transaction, this.onTap});

  FaIconData _getCategoryIcon(String category, bool isExpense) {
    switch (category.toLowerCase().trim()) {
      case 'food':
      case 'dining':
      case 'restaurant':
        return FontAwesomeIcons.utensils;
      case 'coffee':
      case 'cafe':
        return FontAwesomeIcons.mugHot;
      case 'shopping':
      case 'clothes':
        return FontAwesomeIcons.bagShopping;
      case 'groceries':
      case 'supermarket':
        return FontAwesomeIcons.cartShopping;
      case 'transport':
      case 'travel':
      case 'fuel':
      case 'uber':
        return FontAwesomeIcons.car;
      case 'bills':
      case 'utilities':
      case 'electricity':
        return FontAwesomeIcons.fileInvoiceDollar;
      case 'rent':
      case 'home':
      case 'housing':
        return FontAwesomeIcons.house;
      case 'health':
      case 'medical':
      case 'pharmacy':
        return FontAwesomeIcons.heartPulse;
      case 'entertainment':
      case 'movies':
      case 'games':
        return FontAwesomeIcons.film;
      case 'education':
      case 'books':
        return FontAwesomeIcons.graduationCap;
      case 'salary':
      case 'income':
        return FontAwesomeIcons.wallet;
      case 'freelance':
      case 'business':
        return FontAwesomeIcons.briefcase;
      case 'gift':
        return FontAwesomeIcons.gift;
      case 'investment':
      case 'stocks':
        return FontAwesomeIcons.chartLine;
      default:
        return isExpense ? FontAwesomeIcons.receipt : FontAwesomeIcons.coins;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isExpense = transaction.isExpense;

    final statusColor = isExpense
        ? const Color.fromRGBO(255, 121, 121, 1)
        : const Color.fromRGBO(65, 208, 151, 1);

    final formattedDate =
        '${transaction.date.day.toString().padLeft(2, '0')}/'
        '${transaction.date.month.toString().padLeft(2, '0')}/'
        '${transaction.date.year}';

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFEEF2FF), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF4F46E5).withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Material(
          color: Colors.white,
          child: ListTile(
            onTap: onTap,

            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(24),
            ),

            splashColor: const Color(0xFF4F46E5).withValues(alpha: 0.06),

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 6,
            ),

            horizontalTitleGap: 14,

            leading: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF4F46E5).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(15),
                border: Border.all(
                  color: const Color(0xFF4F46E5).withValues(alpha: 0.15),
                ),
              ),
              alignment: Alignment.center,
              child: FaIcon(
                _getCategoryIcon(transaction.category, isExpense),
                size: 17,
                color: const Color(0xFF4F46E5),
              ),
            ),

            title: Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text(
                transaction.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E1B4B),
                  letterSpacing: -0.2,
                ),
              ),
            ),

            subtitle: Row(
              children: [
                Flexible(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF2FF),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      transaction.category,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 11.5,
                        color: Color(0xFF4F46E5),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                Text(
                  formattedDate,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade500,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),

            trailing: Text(
              '${isExpense ? '-' : '+'} ₹${transaction.amount.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 14.5,
                color: statusColor,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
