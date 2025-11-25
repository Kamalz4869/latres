import 'package:flutter/material.dart';
import '../models/amiibo.dart';
import '../helpers/favorite_manager.dart';

class DetailScreen extends StatefulWidget {
  final Amiibo amiibo;
  const DetailScreen({super.key, required this.amiibo});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late bool isFav;

  @override
  void initState() {
    super.initState();
    isFav = FavoriteManager.instance.isFavorite(widget.amiibo);
    FavoriteManager.instance.favorites.addListener(_updateFav);
  }

  @override
  void dispose() {
    FavoriteManager.instance.favorites.removeListener(_updateFav);
    super.dispose();
  }

  void _updateFav() {
    setState(() {
      isFav = FavoriteManager.instance.isFavorite(widget.amiibo);
    });
  }

  Widget _row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w400),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final a = widget.amiibo;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Amiibo Details"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(
              isFav ? Icons.favorite : Icons.favorite_border,
              color: isFav ? Colors.red : null,
            ),
            onPressed: () async {
              await FavoriteManager.instance.toggleFavorite(a);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // IMAGE
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                a.image,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // NAME
            Text(
              a.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // INFORMATION TABLE
            _row("Amiibo Series", a.gameSeries),
            _row("Character", a.name),
            _row("Game Series", a.gameSeries),
            _row("Type", "Card"),
            _row("Head", a.head),
            _row("Tail", a.tail),

            const SizedBox(height: 16),

            // RELEASE DATES TITLE
            const Text(
              "Release Dates",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 8),

            // RELEASE DATE ROWS (STATIC BECAUSE API DOESN'T PROVIDE REAL DATES)
            _row("Australia", "2016-11-10"),
            _row("Europe", "2016-11-11"),
            _row("Japan", "2016-11-03"),
            _row("North America", "2016-12-02"),
          ],
        ),
      ),
    );
  }
}
