import 'package:flutter/material.dart';
import '../../static/colors.dart';
import '../../static/images.dart';

class DescriptionView extends StatelessWidget {
  const DescriptionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.only(top: 15),
              height: 100,
              padding: EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding:  EdgeInsets.all(5),
                    height: 38,
                    width: 40,
                    decoration: BoxDecoration(
                      border: Border.all(color: Clr.colorHomeCat),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      Images.smallArrowLeftIcon,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  Text(
                    'Air Max 200 SE',
                    style: TextStyle(
                      fontSize: 20,
                      color: Clr.colorPrimary,
                      fontFamily: 'Work Sans',
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Stack(
                    children: [
                      Container(
                        padding:  EdgeInsets.all(5),
                        height: 38,
                        width: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: Clr.colorHomeCat),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Image.asset(
                          Images.cartBagIcon,
                          height: 20,
                          width: 20,
                        ),
                      ),
                      Positioned(
                        left: 0,
                        top: 0,
                        child: Container(
                          height: 15,
                          width: 15,
                          decoration: BoxDecoration(
                            color: Clr.colorPrimary,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              '2',
                              style: TextStyle(
                                fontSize: 8,
                                color: Clr.colorContainer,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text('Size',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Clr.colorPrimary)),
                        SizedBox(height: 10),
                        for (var size in ['UK 6', 'UK 7', 'UK 8', 'UK 9'])
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 6),
                            child: Container(
                              height: 36,
                              width: 54,
                              decoration: BoxDecoration(
                                border: Border.all(
                                    color: size == 'UK 7'
                                        ? Clr.colorPrimary
                                        : Clr.colorHomeCat),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  size,
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                      color: Clr.colorPrimary),
                                ),
                              ),
                            ),
                          ),
                         SizedBox(height: 100),
                        Text('\$30.99',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Clr.colorPrimary)),
                        Text('10% OFF',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: Clr.colorDescription)),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Stack(
                    alignment: Alignment.center,
                    clipBehavior: Clip.none,
                    children: [
                      Image.asset(
                        Images.nikeName,
                        width: 380,
                        height: 400,
                      ),
                      Positioned(
                        top: 40,
                        child: Image.asset(
                          Images.shoe6,
                          width: 540,
                          height: 360,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding:
                     EdgeInsets.only(right: 20, top: 80),
                    child: Column(
                      children: [
                        Container(
                          padding: EdgeInsets.all(5),
                          height: 36,
                          width: 38,
                          decoration: BoxDecoration(
                            border: Border.all(color: Clr.colorPrimary),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Image.asset(
                            Images.navbarBookmarkIcon,
                            height: 20,
                            width: 20,
                            color: Clr.colorPrimary,
                          ),
                        ),
                         SizedBox(height: 70),
                        Text('Color',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Clr.colorPrimary)),
                         SizedBox(height: 10),
                        Container(
                            padding:  EdgeInsets.all(5),
                            height: 34,
                            width: 36,
                            decoration: BoxDecoration(
                              border: Border.all(color: Clr.colorHomeCat),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            )),
                        Container(
                            padding:  EdgeInsets.all(5),
                            height: 34,
                            width: 36,
                            margin:  EdgeInsets.only(top: 8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Clr.colorHomeCat),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Clr.colorDescriptionBox,
                                borderRadius: BorderRadius.circular(5),
                              ),
                            )),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Text(
              'Swipe down to add',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Clr.colorPrimary,
              ),
            ),
            Stack(
              alignment: Alignment.center,
              clipBehavior: Clip.none,
              children: [
                Image.asset(Images.shoeBox),
                Positioned(
                  bottom: 200,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    height: 90,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Clr.colorPrimary,
                      borderRadius: BorderRadius.circular(35),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          Images.cartBagIcon,
                          color: Clr.colorHomePrimary,
                          width: 20,
                          height: 20,
                        ),
                         SizedBox(height: 5),
                        Image.asset(Images.smallArrowDownIcon,
                            height: 15, width: 14),
                        Image.asset(Images.smallArrowDownIcon,
                            height: 15, width: 14),
                        Image.asset(Images.smallArrowDownIcon,
                            height: 15, width: 14),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
