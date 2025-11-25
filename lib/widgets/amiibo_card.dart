import 'package:flutter/material.dart';
import '../models/amiibo.dart';
import '../helpers/favorite_manager.dart';

class AmiiboCard extends StatefulWidget {
  final Amiibo item;
  final VoidCallback? onTap;

  const AmiiboCard({super.key, required this.item, this.onTap});

  @override
  State<AmiiboCard> createState() => _AmiiboCardState();
}

class _AmiiboCardState extends State<AmiiboCard> {
  @override
  void initState() {
    super.initState();
    FavoriteManager.instance.favorites.addListener(_onFavChanged);
  }

  @override
  void dispose() {
    FavoriteManager.instance.favorites.removeListener(_onFavChanged);
    super.dispose();
  }

  void _onFavChanged() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isFav = FavoriteManager.instance.isFavorite(item);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        onTap: widget.onTap,
        leading: Image.network(
          item.image,
          width: 56,
          height: 56,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => const Icon(Icons.image_not_supported),
        ),
        title: Text(item.name),
        subtitle: Text(item.gameSeries),
        trailing: IconButton(
          icon: Icon(
            isFav ? Icons.favorite : Icons.favorite_border,
            color: isFav ? Colors.red : null,
          ),
          onPressed: () async {
            await FavoriteManager.instance.toggleFavorite(item);
          },
        ),
      ),
    );
  }
}
