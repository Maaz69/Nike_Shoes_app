import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import '../../static/colors.dart';
import '../../static/images.dart';
import '../description/description_view.dart';
import 'home_logic.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeLogic>(
      init: HomeLogic(),
      builder: (logic){
        return Scaffold(
          backgroundColor: Clr.colorHomePrimary,
          body: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.all(30),
                    height: 34,
                    width: 36,
                    decoration: BoxDecoration(
                      border: Border.all(color: Clr.colorHomeCat),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Image.asset(
                      Images.drawerIcon,
                      height: 20,
                      width: 20,
                    ),
                  ),
                  Image.asset(
                    Images.nikeLogoIcon,
                    width: 62,
                    height: 47,
                  ),
                  SizedBox(width: 130),
                  Container(
                    padding: EdgeInsets.all(5),
                    margin: EdgeInsets.all(30),
                    height: 34,
                    width: 36,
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
                ],
              ),
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    padding: EdgeInsets.all(20),
                    height: 150,
                    width: 334,
                    decoration: BoxDecoration(
                      color: Clr.colorContainer,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '20% Discount',
                              style: TextStyle(
                                fontSize: 24,
                                color: Clr.colorPrimary,
                                fontFamily: 'Work Sans',
                                fontWeight: FontWeight.normal,
                              ),
                            ),
                            Text(
                              'on your first purchase',
                              style: TextStyle(
                                fontSize: 14,
                                color: Clr.colorSecondary,
                                fontFamily: 'Work Sans',
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: 20),
                            Container(
                              height: 29,
                              width: 96,
                              decoration: BoxDecoration(
                                color: Clr.colorPrimary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  'Shop now',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Clr.colorContainer,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: -20,
                    left: 100,
                    top: -50,
                    child: Image.asset(
                      Images.shoe1,
                      width: 500,
                      height: 250,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Clr.colorPrimary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 8,
                    height: 8,
                    margin: EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 50,
                child: ListView.builder(
                  padding: const EdgeInsets.only(left: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: logic.categories.length,
                  itemBuilder: (context, index) {
                    final category = logic.categories[index];
                    final isSelected = logic.selectedCategory == category;
                    return Padding(
                      padding: const EdgeInsets.only(right: 10),
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isSelected
                              ? Clr.colorPrimary
                              : Clr.colorHomePrimary,
                          foregroundColor: isSelected
                              ? Clr.colorContainer
                              : Clr.colorHomeCat,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                        ),
                        onPressed: () => logic.onCategoryTap(category),
                        child: Text(category,
                            style: const TextStyle(fontSize: 15,fontWeight: FontWeight.w500)),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  padding: EdgeInsets.all(15),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,crossAxisSpacing: 10,mainAxisSpacing: 10,mainAxisExtent: 250
                  ),
                  itemCount: 6,
                  itemBuilder: (BuildContext context, int index) {
                    return ProductCard(context, image: Images.shoe2, title: 'Air Max 97', price: '\$20.99');
                  },
                ),
              ),

            ],
          ),
        );
      }
    );
  }

  GestureDetector ProductCard(BuildContext context,{required String image, required String title, required String price}) {
    return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DescriptionView()),
                );
              },
              child: Container(
                padding: EdgeInsets.all(15),
                height: 250,
                width: 190,
                decoration: BoxDecoration(
                    color: Clr.colorContainer,
                    borderRadius: BorderRadius.circular(25)
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(image,width: 230, height: 170,fit: BoxFit.cover,),
                    Text(title,style: TextStyle(fontSize: 16, color: Clr.colorPrimary, fontFamily: 'Work Sans', fontWeight: FontWeight.bold,)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(price,style: TextStyle(fontSize: 16, color: Clr.colorPrimary, fontFamily: 'Work Sans', fontWeight: FontWeight.w500,)),
                        Container(
                          decoration: BoxDecoration(
                              color: Clr.colorHomePrimary,
                              border: Border.all(color: Clr.colorHomeCat),
                              borderRadius: BorderRadius.circular(5)
                          ),
                          width: 26,
                          height: 24,
                          child: Image.asset(Images.smallArrowRightIcon),
                        )
                      ],
                    )
                  ],
                ),
              ),
            );
  }
}
