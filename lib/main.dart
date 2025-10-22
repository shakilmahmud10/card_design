import 'package:flutter/material.dart';

final List<Map<String, String>> courseData = [
  {
    "title": "Flutter Development with Advanced Features",
    "imagePath": "assets/images/flutter.jpg",
    "batch": "ব্যাচ ১১",
    "seats": "৪৬ সিট বাকি",
    "deadline": "৬ দিন বাকি",
  },
  {
    "title": "Full Stack Web Development with Python, Django & React",
    "imagePath": "assets/images/python.jpg",
    "batch": "ব্যাচ ৬",
    "seats": "৮৬ সিট বাকি",
    "deadline": "৪০ দিন বাকি",
  },
  {
    "title": "Full Stack Web Development with ASP.Net Core",
    "imagePath": "assets/images/asp.net.jpg",
    "batch": "ব্যাচ ৭",
    "seats": "৭৫ সিট বাকি",
    "deadline": "৩৯ দিন বাকি",
  },
  {
    "title": "SQA: Manual & Automated Testing",
    "imagePath": "assets/images/sqa.jpg",
    "batch": "ব্যাচ ১৩",
    "seats": "৬৫ সিট বাকি",
    "deadline": "৪১ দিন বাকি",
  },
];

// --- CONSTANTS ---
// Colors used throughout the application
const Color kScaffoldBackground = Color(0xFFF5F5F5);
const Color kPillBackground = Color.fromARGB(255, 230, 230, 230);
const Color kGoldColor = Color(0xFFFFD700);
const Color kButtonTextColor = Colors.black;
const Color kIconColor = Colors.black54;
const Color kPillTextColor = Colors.black87;
const Color kTitleColor = Colors.black87;

// Gradient for the card's top section
const LinearGradient kCardGradient = LinearGradient(
  colors: [Color(0xFF2C5364), Color(0xFF203A43), Color(0xFF0F2027)],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);

// TextStyles used for consistency
const TextStyle kHeaderLabelStyle = TextStyle(
  color: Colors.white70,
  fontSize: 12,
  letterSpacing: 1.5,
);

const TextStyle kCategoryStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontWeight: FontWeight.bold,
);

const TextStyle kMainTechStyle = TextStyle(
  color: kGoldColor,
  fontSize: 24,
  fontWeight: FontWeight.bold,
);

const TextStyle kSubTechStyle = TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontWeight: FontWeight.bold,
);

const TextStyle kPillTextStyle = TextStyle(fontSize: 10, color: kPillTextColor);

const TextStyle kCardTitleStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.bold,
  color: kTitleColor,
);

const TextStyle kButtonTextStyle = TextStyle(
  color: kButtonTextColor,
  fontWeight: FontWeight.bold,
  fontSize: 14,
);

// --- MAIN APPLICATION ---
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Grid UI',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto', // A common, clean font
      ),
      home: const CourseListPage(),
    );
  }
}

// --- MAIN SCREEN ---
class CourseListPage extends StatelessWidget {
  const CourseListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kScaffoldBackground,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12.0,
          mainAxisSpacing: 12.0,
          childAspectRatio: 0.58,
          children: courseData.map((data) => CourseCard(data: data)).toList(),
        ),
      ),
    );
  }
}

// --- COURSE CARD WIDGET ---
class CourseCard extends StatelessWidget {
  final Map<String, String> data;

  const CourseCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final title = data['title'] ?? '';
    final imagePath = data['imagePath'] ?? '';
    final batch = data['batch'] ?? '';
    final seats = data['seats'] ?? '';
    final deadline = data['deadline'] ?? '';

    // Split title for two-line display
    // final titleParts = title.split(' with ');
    // final titleLine1 = titleParts.length > 1 ? '${titleParts[0]} with' : title;
    // final titleLine2 = titleParts.length > 1 ? titleParts[1] : '';

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      elevation: 4.0,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Top Image Area (Stack)
          ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: SizedBox(
              height: 120,
              width: double.infinity,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final dpr = MediaQuery.of(context).devicePixelRatio;
                  final targetWidth = (constraints.maxWidth * dpr).round();

                  return Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    cacheWidth: targetWidth, // smaller decode => less jank
                    errorBuilder: (context, error, stack) {
                      // asset na pele app freeze na kore fallback dekhabe
                      return Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.broken_image_outlined,
                          size: 32,
                          color: Colors.grey,
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
          // 2. Info Pills Row
          Container(
            decoration: const BoxDecoration(
              color: Colors.transparent,
              border: Border(
                bottom: BorderSide(
                  color: Color(0xFFE0E0E0), // border color (change if needed)
                  width: 1, // 1px
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Wrap(
                    spacing: 8, // horizontal gap
                    runSpacing: 8, // vertical gap between lines
                    alignment: WrapAlignment.start,
                    // or WrapAlignment.spaceBetween if you want spread
                    children: [
                      InfoPill(text: batch),
                      InfoPill(icon: Icons.people_alt_outlined, text: seats),
                      InfoPill(
                        icon: Icons.access_time_outlined,
                        text: deadline,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 8),
              ],
            ),
          ),
          SizedBox(height: 8),
          // 3. Course Title Area
          Padding(
            padding: const EdgeInsets.fromLTRB(12.0, 0, 12.0, 12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kCardTitleStyle),
                // Text(titleLine1, style: kCardTitleStyle),
                // if (titleLine2.isNotEmpty) ...[
                //   const SizedBox(height: 4.0),
                //   Text(titleLine2, style: kCardTitleStyle),
                // ],
              ],
            ),
          ),
          const Spacer(), // Pushes the button to the bottom
          // 4. Details Button Area
          Container(
            decoration: BoxDecoration(
              color: Color(0xFFf9f9fa),
              // optional: card-er bottom corner-er sathe match korte
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(12),
                bottomRight: Radius.circular(12),
              ),
              // optional: gradient use korte chaile
              // gradient: LinearGradient(colors: [Colors.white, Color(0xFFF7F9FC)]),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12.0, 4, 12.0, 12.0),
              child: TextButton(
                style: TextButton.styleFrom(
                  backgroundColor: const Color(0xFFeaecf0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  minimumSize: const Size(double.infinity, 44),
                ),
                onPressed: () {},
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("বিস্তারিত দেখি", style: kButtonTextStyle),
                    SizedBox(width: 8.0),
                    Icon(
                      Icons.arrow_forward,
                      size: 16,
                      color: kButtonTextColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// --- HELPER WIDGET FOR INFO PILLS ---
class InfoPill extends StatelessWidget {
  final IconData? icon;
  final String text;

  const InfoPill({super.key, this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 2.0),
      decoration: BoxDecoration(
        color: kPillBackground,
        borderRadius: BorderRadius.circular(4.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min, // <-- important
        children: [
          if (icon != null) ...[
            Icon(icon, size: 12, color: kIconColor),
            SizedBox(width: 4.0),
          ],
          Text(text, style: kPillTextStyle),
        ],
      ),
    );
  }
}
