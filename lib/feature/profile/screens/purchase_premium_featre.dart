import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:stress_rant/common_widgets/custom_text.dart';
import 'package:stress_rant/core/helper/responsive_helper.dart';
import 'package:stress_rant/core/utils/app_colors.dart';
import 'package:stress_rant/core/utils/gap.dart';
import 'package:stress_rant/feature/home/screens/notification.dart';

class PremiumFeaturesPage extends StatefulWidget {
  const PremiumFeaturesPage({super.key});

  @override
  State<PremiumFeaturesPage> createState() => _PremiumFeaturesPageState();
}

class _PremiumFeaturesPageState extends State<PremiumFeaturesPage> {
  int selectedIndex = -1;

  final List<Map<String, dynamic>> features = [
    {
      "image": "assets/image/purchaseEmoji.png",
      "price": "\$1.99",
      "title": "Custom Emote",
    },
    {
      "image": "assets/image/purchaseBook.png",
      "price": "\$5.99/M",
      "title": "Monthly Mood Reports",
      "subtitle":
          "(enable tracking of your daily moods, meals, and sleep patterns)",
    },
    {
      "image": "assets/image/purchaseCall.png",
      "price": "\$5.99",
      "title": "480 Minutes of Calling",
    },
    {
      "image": "assets/image/purchaseBox.png",
      "price": "\$49.00/Yr",
      "title": "Annual Mood Reports",
      "subtitle":
          "(enable tracking of your daily moods, meals, and sleep patterns)",
    },
    {
      "image": "assets/image/purchaseBlock.png",
      "price": "\$3.99",
      "title": "SMS Alerts",
    },
  ];

  @override
  Widget build(BuildContext context) {
    final ResponsiveHelper responsiveHelper = ResponsiveHelper(context);

    double cardWidth = MediaQuery.of(context).size.width / 2 - 24;
    double cardHeight = 180;

    return Scaffold(
      backgroundColor: Color(0xffF0F9FF),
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

            Padding(
              padding: EdgeInsets.only(top: 30.h),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => Notificationpost()));
                      // changeHomeController.updateIndex(1);
                    },
                    child: Image.asset(
                      "assets/image/bell.png",
                      height: 35.h,
                      width: 35.w,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                      // controller.updateIndex(2);
                    },
                    child: Icon(Icons.arrow_back_ios_sharp),
                  ),
                  gapW24,
                  CustomText(
                    txt: "Purchase Premium Features",
                    fontSize: 22.sp,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff000000),
                  ),
                ],
              ),
            ),
           
            gapH16,
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: List.generate(4, (index) {
                final item = features[index];
                return GestureDetector(
                  onTap: () {
                    setState(() => selectedIndex = index);
                  },
                  child: PremiumCard(
                    image: item["image"],
                    price: item["price"],
                    title: item["title"],
                    subtitle: item.containsKey("subtitle")
                        ? item["subtitle"] as String?
                        : null,
                    highlight: selectedIndex == index,
                    width: cardWidth,
                    height: cardHeight,
                  ),
                );
              }),
            ),
            const SizedBox(height: 16),
            Center(
              child: GestureDetector(
                onTap: () {
                  setState(() => selectedIndex = 4);
                },
                child: PremiumCard(
                  image: features[4]["image"],
                  price: features[4]["price"],
                  title: features[4]["title"],
                  highlight: selectedIndex == 4,
                  width: cardWidth,
                  height: cardHeight,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PremiumCard extends StatelessWidget {
  final String image;
  final String price;
  final String title;
  final String? subtitle;
  final bool highlight;
  final double width;
  final double height;

  const PremiumCard({
    super.key,
    required this.image,
    required this.price,
    required this.title,
    this.subtitle,
    this.highlight = false,
    required this.width,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: highlight ? Colors.teal : const Color(0xffE0E0E0),
          width: highlight ? 2 : 1,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            image,
            width: 40,
            height: 40,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 8),
          Text(
            price,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.teal,
            ),
          ),
          const SizedBox(height: 6),
          CustomText(
            txt: title,
            align: TextAlign.center,
            fontSize: 13,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          if (subtitle != null && subtitle!.isNotEmpty) ...[
            const SizedBox(height: 6),
            CustomText(
              txt: subtitle!,
              align: TextAlign.center,
              fontSize: 11,
              color: Colors.black54,
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
            ),
          ],
        ],
      ),
    );
  }
}
