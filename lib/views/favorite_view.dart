import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/favorite_controller.dart';

class FavoriteView extends StatelessWidget {
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Koleksi Favorit"),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (favCtrl.favItems.isEmpty)
          return Center(child: Text("Belum ada anime favorit"));
        return ListView.builder(
          padding: EdgeInsets.all(12),
          itemCount: favCtrl.favItems.length,
          itemBuilder: (context, index) {
            final item = favCtrl.favItems[index];
            return Card(
              child: ListTile(
                leading: Image.network(
                  item['posterImage'],
                  width: 50,
                  fit: BoxFit.cover,
                ),
                title: Text(
                  item['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "Rating: ${item['averageRating']} ★\nAge: ${item['ageRating']}",
                ),
                trailing: IconButton(
                  icon: Icon(Icons.delete, color: Colors.red),
                  onPressed: () => favCtrl.removeFavoriteDirectly(item['id']),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
