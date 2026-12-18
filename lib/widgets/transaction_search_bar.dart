import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TransactionSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final bool hasQuery;

  const TransactionSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
    required this.hasQuery,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onTapOutside: (_) => FocusScope.of(context).unfocus(),
      onChanged: onChanged,
      style: const TextStyle(
        fontSize: 14,
        color: Color(0xFF1E1B4B),
        fontWeight: FontWeight.w500,
      ),
      decoration: InputDecoration(
        hintText: 'Search transactions by title...',
        hintStyle: TextStyle(
          fontSize: 14,
          color: Colors.grey.shade400,
          fontWeight: FontWeight.w400,
        ),
        prefixIcon: const SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: FaIcon(
              FontAwesomeIcons.magnifyingGlass,
              size: 15,
              color: Color(0xFF4F46E5),
            ),
          ),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 44,
          minHeight: 44,
        ),
        suffixIcon: hasQuery
            ? IconButton(
                onPressed: onClear,
                icon: const FaIcon(
                  FontAwesomeIcons.xmark,
                  size: 15,
                  color: Color(0xFF94A3B8),
                ),
              )
            : null,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFFEEF2FF), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: const BorderSide(color: Color(0xFF4F46E5), width: 1.4),
        ),
      ),
    );
  }
}
