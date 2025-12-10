import 'package:flutter/material.dart';
import 'package:homerentapp/app_styles.dart';
import 'package:homerentapp/zoom_home_page.dart';
import 'package:homerentapp/size_config.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanUpdate: ((details) {
        if (details.delta.dx < -6) {
          Provider.of<MenuProvider>(context, listen: false).toggle();
        }
      }),
      child: Container(
        padding: EdgeInsets.only(
          top: SizeConfig.blockSizeVertical! * 1,
          left: 0,
          bottom: SizeConfig.blockSizeHorizontal! * 1,
          right: SizeConfig.screenWidth! / 2,
        ),
        color: kBlue,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            buildMenuItem(
              context,
              item: NavigationItem.home,
              text: 'Home',
              icon: 'assets/icon_home',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.profile,
              text: 'Profile',
              icon: 'assets/icon_profile',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.nearby,
              text: 'Nearby',
              icon: 'assets/icon_nearby',
            ),
            Divider(color: kWhite.withOpacity(0.5)),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.bookmark,
              text: 'Boookmark',
              icon: 'assets/icon_bookmark',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.notification,
              text: 'Notification',
              icon: 'assets/icon_notification_has_notif',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.message,
              text: 'Message',
              icon: 'assets/icon_message_has_message',
            ),
            Divider(color: kWhite.withOpacity(0.5)),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.setting,
              text: 'Setting',
              icon: 'assets/icon_setting',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.help,
              text: 'Help',
              icon: 'assets/icon_help',
            ),
            SizedBox(height: SizeConfig.blockSizeHorizontal! * 2),
            buildMenuItem(
              context,
              item: NavigationItem.logout,
              text: 'Logout',
              icon: 'assets/icon_logout',
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildMenuItem(
  BuildContext context, {
  required NavigationItem item,
  required String text,
  required String icon,
}) {
  final provider = Provider.of<MenuProvider>(context);
  final currentItem = provider.navigationItem;
  final isSelected = item == currentItem;

  final color = isSelected ? kBlue : kWhite;
  final iconSvg = isSelected ? '${icon}_enable.svg' : '${icon}_disable.svg';

  SizeConfig().init(context);

  return GestureDetector(
    onTap: () => selectItem(context, item),
    child: AnimatedContainer(
      duration: const Duration(microseconds: 100),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(SizeConfig.blockSizeVertical! * 2),
          bottomRight: Radius.circular(SizeConfig.blockSizeVertical! * 2),
        ),
        color: isSelected ? kWhite : null,
      ),
      height: SizeConfig.blockSizeVertical! * 8,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.blockSizeHorizontal! * 6,
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            SvgPicture.asset(iconSvg),
            SizedBox(width: SizeConfig.blockSizeHorizontal! * 4),

            Text(
              text,
              style: kRalewayRegular.copyWith(
                color: color,
                fontSize: SizeConfig.blockSizeHorizontal! * 4,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// class MenuProvider {
//   NavigationItem _navigationItem = NavigationItem.home;
//   NavigationItem get navigationItem => _navigationItem;

void selectItem(BuildContext context, NavigationItem item) {
  final provider = Provider.of<MenuProvider>(context, listen: false);
  provider.setNavigationItem(item);
  // _navigationItem = item;
  // If using a state management solution that requires notification, add notifyListeners() here.
}
// }

enum NavigationItem {
  home,
  profile,
  nearby,
  bookmark,
  notification,
  message,
  setting,
  help,
  logout,
}
