import 'package:flutter/material.dart';
import 'package:get/get_rx/src/rx_typedefs/rx_typedefs.dart';
import 'package:google_fonts/google_fonts.dart';

class BookSearchBar extends StatelessWidget {
  const BookSearchBar({
    super.key,
    required this.yourAction,
    this.readOnly,
    this.controller,
    this.onChanged,
  });

  final Callback yourAction;
  final bool? readOnly;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0),
      child: SizedBox(
        height: 70,
        child: Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: controller,
                readOnly: readOnly ?? false,
                onTap: yourAction,
                onChanged: onChanged,
                decoration: InputDecoration(
                  hintText: 'Search',
                  hintStyle: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xff636F85),
                  ),
                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: Image.asset(
                      'assets/icons/search_explore.png',
                      width: 10,
                      height: 10,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 14.0,
                    horizontal: 8.0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
