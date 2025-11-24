import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'Details.dart';

class Listview extends StatefulWidget {
  Listview({Key? key}) : super(key: key);

  @override
  State<Listview> createState() => _ListviewState();
}

final List<Map<String, String>> foodItems = [
  {
    "Title": "Chicken",
    "Subtitle": '25',
    "Image": "assets/chicken.jpg",
    "Calories": "200",
  },
  {
    "Title": "Chicken",
    "Subtitle": '27',
    "Image": "assets/chicken2.jpg",
    "Calories": "220",
  },
  {
    "Title": "Beef",
    "Subtitle": "30",
    "Image": "assets/steak.jpg",
    "Calories": "250",
  },
  {
    "Title": "Fish",
    "Subtitle": "50",
    "Image": "assets/fish.jpg",
    "Calories": "300",
  },
  {
    "Title": "Salmon",
    "Subtitle": "70",
    "Image": "assets/salmon.jpg",
    "Calories": "400",
  },
  {
    "Title": "Soup",
    "Subtitle": "15",
    "Image": "assets/soup.jpg",
    "Calories": "70",
  },
  {
    "Title": "Soup",
    "Subtitle": "17",
    "Image": "assets/soup2.jpg",
    "Calories": "77",
  },
];

class _ListviewState extends State<Listview> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView.separated(
          padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          itemCount: foodItems.length,
          separatorBuilder: (_, __) => SizedBox(height: 12),
          itemBuilder: (context, index) {
            final currentItem = foodItems[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Details(
                      title: currentItem["Title"]!,
                      subtitle: currentItem["Subtitle"]!,
                      image: currentItem["Image"]!,
                      calories: currentItem["Calories"]!,
                    ),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 26, horizontal: 22),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.asset(
                          currentItem['Image']!,
                          width: 120,
                          height: 120,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              currentItem['Title']!,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              '\$${currentItem['Subtitle']!}',
                              style: TextStyle(
                                fontSize: 15,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Icon(
                        CupertinoIcons.chevron_forward,
                        color: Color(0xFF8E8E93),
                        size: 30,
                      ),
                      SizedBox(width: 6),
                      Text('Customize'),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
