import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/components/custom_button.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';

class JoySelectionScreen extends StatefulWidget {
  const JoySelectionScreen({Key? key}) : super(key: key);

  @override
  State<JoySelectionScreen> createState() => _JoySelectionScreenState();
}

class _JoySelectionScreenState extends State<JoySelectionScreen> {
  final List<String> interests = [
    "Writing",
    "Christmas",
    "Skating",
    "Historical Fiction",
    "DiY",
    "Cooking",
    "Reading",
    "Christian",
    "Urban",
    "Family Time",
    "Cars",
    "Baking",
    "Comedy",
    "Film",
    "Adventure",
    "Fiction",
    "Photography",
    "Travel",
    "Graphic Novels",
    "Painting",
    "Knitting",
    "Hiking",
    "Reality",
    "Gardening",
    "Documentary",
    "Fitness",
    "Sitcoms",
    "LGBTQ+",
    "Sports"
  ];

  final List<String> selected = [];
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final filtered = interests.where((item) {
      final query = searchController.text.toLowerCase();
      return item.toLowerCase().contains(query);
    }).toList();
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);
    return Scaffold(
      backgroundColor: const Color(0xffF0F9FF),
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        titleSpacing: 16,
        automaticallyImplyLeading: false,
        toolbarHeight: 100.h,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Left Logo
            Image.asset(
              "assets/image/stress_rant_home.png",
              width: 136.w,
              height: responsiveHelper.responsiveHeight(),
              fit: BoxFit.cover,
            ),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Image.asset(
                      'assets/image/arrownon.png',
                      width: 18,
                      height: 18,
                    ),
                  ),
                  gapW24,
                  Expanded(
                    child: CustomText(
                      align: TextAlign.start,
                      txt: "What gives you joy?",
                      fontSize: 24,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText:
                    "Search for and select the things that make you happy",
                hintStyle: TextStyle(color: const Color(0xFF6BA5A9)),
                prefixIcon: const Icon(Icons.search),
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.grey),
                ),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: SingleChildScrollView(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: filtered.map((item) {
                    final isSelected = selected.contains(item);
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (isSelected) {
                            selected.remove(item);
                          } else {
                            selected.add(item);
                          }
                        });
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFF6BA5A9)
                              : const Color.fromARGB(255, 217, 237, 241),
                          borderRadius: BorderRadius.circular(24),
                          // border: Border.all(
                          //   color: isSelected
                          //       ? const Color(0xFF6BA5A9)
                          //       : Colors.grey.shade300,
                          // ),
                        ),
                        child: Text(
                          item,
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CustomButton(onTap: () {}, text: "Save"),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   currentIndex: 2,
      //   type: BottomNavigationBarType.fixed,
      //   items: const [
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.home_outlined), label: "Home"),
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.explore_outlined), label: "Explore"),
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.add_circle_outline, size: 36), label: ""),
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.chat_outlined), label: "Chat"),
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.person_outline), label: "Profile"),
      //   ],
      //   selectedItemColor: Color(0xFF6BA5A9),
      //   unselectedItemColor: Colors.grey,
      // ),
    );
  }
}
