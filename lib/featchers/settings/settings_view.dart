import 'package:ecommerce/core/theam/app_images.dart';
import 'package:ecommerce/core/theam/app_padding.dart';
import 'package:ecommerce/featchers/change_password/view/change_password_view.dart';
import 'package:ecommerce/featchers/change_profile/view/change_profile_view.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.grey,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Settings',
              style: TextStyle(
                  color: const Color.fromARGB(255, 8, 69, 120),
                  fontWeight: FontWeight.bold),
            ),
            SizedBox(width: 70),
            Lottie.asset(
              AppImages.settingLogo,
              height: 70,
              width: 70,
            ),
          ],
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: AppPadding.horizontalPadding,
        child: Column(children: [
          _getOptions('Change Profile', Icons.person, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ChangeProfileView(),
              ),
            );
          }),
          Divider(color: Colors.grey, thickness: 3),
          _getOptions('Change Password', Icons.lock, () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ChangePasswordView(),
              ),
            );
          }),
        ]),
      ),
    );
  }

  Widget _getOptions(String title, IconData icon, void Function() onTap) {
    return ListTile(
      onTap: onTap,
      title: Text(
        title,
        style: TextStyle(
          color: Colors.black,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      leading: Icon(
        icon,
        color: Colors.black,
        size: 30,
      ),
      trailing: Icon(
        Icons.arrow_forward_ios,
        color: Colors.black,
        size: 20,
      ),
    );
  }
}
