import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../models/anime_model.dart';
import '../controllers/favorite_controller.dart';

class DetailView extends StatelessWidget {
  final Anime anime;
  final FavoriteController favCtrl = Get.find<FavoriteController>();

  DetailView({required this.anime});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(anime.title),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: anime.id,
              child: anime.posterImage.isNotEmpty
                  ? Image.network(
                      anime.posterImage,
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                    )
                  : Container(height: 300, color: Colors.grey),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Rating: ${anime.averageRating} ★",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.orange,
                            ),
                          ),
                          Text(
                            "Rating Umur: ${anime.ageRating} | Episode: ${anime.episodeCount ?? 'Ongoing'}",
                          ),
                        ],
                      ),
                      //
                      Obx(() {
                        bool statusFav = favCtrl.isFavorite(anime.id);
                        return IconButton(
                          icon: Icon(
                            statusFav ? Icons.favorite : Icons.favorite_border,
                            color: Colors.red,
                            size: 30,
                          ),
                          onPressed: () =>
                              favCtrl.toggleFavorite(anime.toMap()),
                        );
                      }),
                    ],
                  ),
                  Divider(height: 30),
                  Text(
                    "Sinopsis:",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    anime.description,
                    style: TextStyle(color: Colors.black87, height: 1.4),
                  ),
                  SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 45,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                      ),
                      child: Text(
                        "Nonton Sekarang",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
