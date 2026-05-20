import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../controllers/favorite_controller.dart';

class ProfileView extends StatelessWidget {
  final AuthController authCtrl = Get.find<AuthController>();
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Profil Pengguna"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
          children: [
            Center(
              child: Icon(
                Icons.account_circle,
                size: 80,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 12),
            Obx(
              () => Text(
                authCtrl.currentUsername.value,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),
            Divider(height: 40),
            Obx(
              () => ListTile(
                leading: Icon(Icons.bookmark),
                title: Text("Jumlah Anime Disukai"),
                trailing: Text(
                  "${favCtrl.favItems.length} Title",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ),
            Spacer(),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                ),
                onPressed: () => authCtrl.logout(),
                child: Text("Logout", style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
