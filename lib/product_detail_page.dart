import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:homerentapp/app_styles.dart';
import 'package:homerentapp/size_config.dart';
import 'package:readmore/readmore.dart';

class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Container(
        padding: const EdgeInsets.symmetric(horizontal: kPadding8),
        height: 43,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(horizontal: kPadding20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Price',
                    style: kRalewayRegular.copyWith(
                      color: kGrey85,
                      fontSize: SizeConfig.blockSizeHorizontal! * 2.5,
                    ),
                  ),
                  SizedBox(height: SizeConfig.blockSizeVertical! * 0.1),
                  Text(
                    'Rp. 2.500.000.000 / Year',
                    style: kRalewayMedium.copyWith(
                      color: kBlack,
                      fontSize: SizeConfig.blockSizeHorizontal! * 4,
                    ),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                debugPrint('Rent Now button tapped');
              },
              child: Container(
                height: 43,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(kBorderRadius10),
                  gradient: kLinearGradientBlue,
                ),
                padding: const EdgeInsets.symmetric(horizontal: kPadding20),
                child: Center(
                  child: Text(
                    'Rent Now',
                    style: kRalewayMedium.copyWith(
                      color: kWhite,
                      fontSize: SizeConfig.blockSizeHorizontal! * 4,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: kPadding20),
          child: Column(
            children: [
              Container(
                height: 319,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(kBorderRadius20),
                  boxShadow: [
                    BoxShadow(
                      spreadRadius: 0,
                      color: kBlack.withOpacity(0.1),
                      blurRadius: 18,
                      offset: const Offset(0, 18),
                    ),
                  ],
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://mod-movers.com/wp-content/uploads/2020/06/webaliser-_TPTXZd9mOo-unsplash-scaled-e1591134904605.jpg',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 200,
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                            bottomLeft: Radius.circular(kBorderRadius20),
                            bottomRight: Radius.circular(kBorderRadius20),
                          ),
                          gradient: kLinearGradientBlack,
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.all(kBorderRadius20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CircleAvatar(
                                backgroundColor: kBlack.withOpacity(0.24),
                                radius: 17,
                                child: SvgPicture.asset(
                                  'assets/icon_arrow_back.svg',
                                ),
                              ),
                              CircleAvatar(
                                backgroundColor: kBlack.withOpacity(0.24),
                                radius: 17,
                                child: SvgPicture.asset(
                                  'assets/icon_bookmark.svg',
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Dreamsville House',
                                style: kRalewaySemibold.copyWith(
                                  color: kWhite,
                                  fontSize: SizeConfig.blockSizeHorizontal! * 4,
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.blockSizeVertical! * 0.5,
                              ),
                              Text(
                                'Jl. Sultan Iskander Muda, Jakarta Selatan',
                                style: kRalewayRegular.copyWith(
                                  color: kWhite,
                                  fontSize:
                                      SizeConfig.blockSizeHorizontal! * 3.5,
                                ),
                              ),
                              SizedBox(
                                height: SizeConfig.blockSizeVertical! * 0.5,
                              ),
                              Row(
                                children: [
                                  Container(
                                    height: 25,
                                    width: 25,
                                    decoration: BoxDecoration(
                                      color: kWhite.withOpacity(0.24),
                                      borderRadius: BorderRadius.circular(
                                        kBorderRadius5,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(kPadding4),

                                    child: SvgPicture.asset(
                                      'assets/icon_bedroom_white.svg',
                                    ),
                                  ),
                                  SizedBox(
                                    width: SizeConfig.blockSizeHorizontal! * 2,
                                  ),
                                  Text(
                                    '6 Bedrooms',
                                    style: kRalewayRegular.copyWith(
                                      color: kWhite,
                                      fontSize:
                                          SizeConfig.blockSizeHorizontal! * 3.5,
                                    ),
                                  ),
                                  SizedBox(
                                    width:
                                        SizeConfig.blockSizeHorizontal! * 3.5,
                                  ),
                                  Container(
                                    height: 25,
                                    width: 25,
                                    decoration: BoxDecoration(
                                      color: kWhite.withOpacity(0.24),
                                      borderRadius: BorderRadius.circular(
                                        kBorderRadius5,
                                      ),
                                    ),
                                    padding: const EdgeInsets.all(kPadding4),
                                    child: SvgPicture.asset(
                                      'assets/icon_bathroom_white.svg',
                                    ),
                                  ),
                                  SizedBox(
                                    width: SizeConfig.blockSizeHorizontal! * 2,
                                  ),
                                  Text(
                                    '4 Bathrooms',
                                    style: kRalewayRegular.copyWith(
                                      color: kWhite.withOpacity(0.7),
                                      fontSize:
                                          SizeConfig.blockSizeHorizontal! * 3.5,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: kPadding24),
              Row(
                children: [
                  Text(
                    'Description',
                    style: kRalewayMedium.copyWith(
                      color: kBlack,
                      fontSize: SizeConfig.blockSizeHorizontal! * 4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: kPadding24),
              ReadMoreText(
                'The 3 level house that has a modern design, has a large pool and a garage that fits up to four cars The 3 level house that has a modern design, has a large pool and a garage that fits up to four cars',
                trimLines: 2,
                delimiter: '....',
                trimMode: TrimMode.Line,
                trimCollapsedText: '...Show more',
                trimExpandedText: ' Show less',
                style: kRalewayRegular.copyWith(
                  color: kGrey85,
                  fontSize: SizeConfig.blockSizeHorizontal! * 3.5,
                ),
                moreStyle: kRalewayRegular.copyWith(
                  color: kBlue,
                  fontSize: SizeConfig.blockSizeHorizontal! * 3.5,
                ),
                lessStyle: kRalewayRegular.copyWith(
                  color: kBlue,
                  fontSize: SizeConfig.blockSizeHorizontal! * 3.5,
                ),
              ),
              const SizedBox(height: kPadding24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: kBlue.withOpacity(0.15),
                        radius: 25,
                        backgroundImage: NetworkImage(
                          'https://blogger.googleusercontent.com/img/a/AVvXsEiRB_dB-wXqJdvt26dkR-vqOXUjacfxAQIgFNMHl_czjMNDOh6VZVc-muCczDKZh-VU0JqUYV1M9h25ZooLGqhVfwexQO6zNY1jxeMDu0-SpfEPe8xkF7re1eldAkKld9Ct1YzesFmHpQK9wlPK330AXA85gsmDBURTQm3i7r08g6vO7KNtAPyDgeUIaQ=s740',
                        ),
                      ),
                      SizedBox(width: SizeConfig.blockSizeHorizontal! * 4),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gary Allen',
                            style: kRalewayMedium.copyWith(
                              color: kBlack,
                              fontSize: SizeConfig.blockSizeHorizontal! * 4.5,
                            ),
                          ),
                          SizedBox(height: SizeConfig.blockSizeVertical! * 0.5),
                          Text(
                            'Owner',
                            style: kRalewayRegular.copyWith(
                              color: kGrey85,
                              fontSize: SizeConfig.blockSizeHorizontal! * 3.5,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: kBlue.withOpacity(0.50),
                          borderRadius: BorderRadius.circular(kBorderRadius5),
                        ),
                        padding: const EdgeInsets.all(kPadding4),
                        child: SvgPicture.asset('assets/icon_phone.svg'),
                      ),
                      SizedBox(width: SizeConfig.blockSizeHorizontal! * 4),
                      Container(
                        height: 35,
                        width: 35,
                        decoration: BoxDecoration(
                          color: kBlue.withOpacity(0.50),
                          borderRadius: BorderRadius.circular(kBorderRadius5),
                        ),
                        padding: const EdgeInsets.all(kPadding4),
                        child: SvgPicture.asset('assets/icon_message.svg'),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: kPadding24),
              Row(
                children: [
                  Text(
                    'Gallery',
                    style: kRalewayMedium.copyWith(
                      color: kBlack,
                      fontSize: SizeConfig.blockSizeHorizontal! * 4,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: kPadding24),
              GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,

                  crossAxisSpacing: kPadding20,
                  childAspectRatio: 1,
                ),
                itemCount: 4,
                itemBuilder:
                    (context, index) => Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(kBorderRadius20),
                        image: DecorationImage(
                          image: NetworkImage(
                            'https://mod-movers.com/wp-content/uploads/2020/06/webaliser-_TPTXZd9mOo-unsplash-scaled-e1591134904605.jpg',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          color: index == 3 ? kBlack.withOpacity(0.3) : null,
                          borderRadius: BorderRadius.circular(kBorderRadius20),
                          boxShadow: [
                            BoxShadow(
                              spreadRadius: 0,
                              color: kBlack.withOpacity(0.1),
                              blurRadius: 18,
                              offset: const Offset(0, 18),
                            ),
                          ],
                        ),
                        child: Center(
                          child:
                              index == 3
                                  ? Text(
                                    '+5',
                                    style: kRalewayMedium.copyWith(
                                      color: kWhite,
                                      fontSize:
                                          SizeConfig.blockSizeHorizontal! * 7,
                                    ),
                                  )
                                  : null,
                        ),
                      ),
                    ),
              ),
              const SizedBox(height: kPadding24),
              Container(
                height: 161,
                // width: 800,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(kBorderRadius20),
                  image: DecorationImage(
                    image: AssetImage('assets/map_sample.png'),
                  ),
                ),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 136,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(kBorderRadius20),
                            bottomRight: Radius.circular(kBorderRadius20),
                          ),
                          gradient: kLinearGradientWhite,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: kPadding24),
            ],
          ),
        ),
      ),
    );
  }

  // void setState(Null Function() param0) {}
  // }
}
