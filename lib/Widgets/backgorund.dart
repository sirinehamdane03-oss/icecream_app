import 'package:flutter/material.dart';

class ImagesBackground extends StatelessWidget {
  const ImagesBackground({super.key});

  @override
  Widget build(BuildContext context) {
    return   Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [ImageWidget("asset/Images/image1.png")],
                        ),
                        SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ImageWidget("asset/Images/image 43.png"),
                            SizedBox(width: 100),
                          ],
                        ),
                        SizedBox(height: 20),
                                  Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ImageWidget("asset/Images/image2.png"),
                            SizedBox(width: 300),
                          ],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            SizedBox(width: 290),
                            ImageWidget("asset/Images/image3.png"),
                          ],
                        ),

                        SizedBox(height: 60),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [ImageWidget("asset/Images/image 44.png")],
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [ImageWidget("asset/Images/image 50.png")],
                        ),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(width: 200),
                            ImageWidget("asset/Images/image 45.png"),
                          ],
                        ),
                        SizedBox(height: 20),
                      ],
                    ),
                  );
  }
    Widget ImageWidget(String imagePath) {
    return Container(
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
    );
  }
}