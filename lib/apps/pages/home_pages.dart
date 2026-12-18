import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/models/places_models.dart';
import 'package:flutter_app/apps/pages/detail_page.dart';
import 'package:flutter_app/apps/themes/colors.dart';

class HomePages extends StatelessWidget {
  const HomePages({
    super.key,
    required this.savedPlaceIds,
    required this.onSavedChanged,
  });

  final Set<int> savedPlaceIds;
  final void Function(PlacesModels place, bool isSaved) onSavedChanged;

  void _openDetail(BuildContext context, PlacesModels place) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetailPages(
          id: place.id,
          name: place.name,
          location: place.location,
          rating: place.rating,
          image: place.images,
          description: place.description,
          isSaved: savedPlaceIds.contains(place.id),
          onSavedChanged: (isSaved) => onSavedChanged(place, isSaved),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.explore_rounded, size: 26, color: kPrimary),
                        const SizedBox(width: 8),
                        Text(
                          'Travia',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: kPrimary,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Jelajahi Keindahan\nIndonesia',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Temukan tempat untuk cerita berikutnya',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: kGrey,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      decoration: InputDecoration(
                        hintText: 'Cari destinasi',
                        prefixIcon: const Icon(Icons.search_rounded),
                        filled: true,
                        fillColor: kWhite,
                        contentPadding: const EdgeInsets.symmetric(
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Destinasi Populer',
                      style: TextStyle(
                        fontSize: 18,
                        color: kBlack54,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final place = places[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Material(
                      color: kWhite,
                      borderRadius: BorderRadius.circular(20),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => _openDetail(context, place),
                        child: Hero(
                          tag: place.id,
                          child: SizedBox(
                            width: double.infinity,
                            height: 210,
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                Image.network(
                                  place.images,
                                  fit: BoxFit.cover,
                                  alignment: const Alignment(0, .25),
                                  errorBuilder: (context, error, stackTrace) =>
                                      Container(
                                        color: kGrey.withValues(alpha: .2),
                                        alignment: Alignment.center,
                                        child: Icon(
                                          Icons.image_not_supported_outlined,
                                          color: kGrey,
                                        ),
                                      ),
                                ),
                                const DecoratedBox(
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      stops: [0.35, 1],
                                      colors: [
                                        Colors.transparent,
                                        Colors.black54,
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  left: 16,
                                  right: 56,
                                  bottom: 14,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        place.name,
                                        style: const TextStyle(
                                          color: kWhite,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        place.location,
                                        style: const TextStyle(
                                          color: kWhite,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Positioned(
                                  top: 16,
                                  right: 16,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 6,
                                    ),
                                    decoration: BoxDecoration(
                                      color: kWhite.withValues(alpha: .8),
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.star_rounded,
                                          size: 16,
                                          color: kYellow,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(place.rating),
                                      ],
                                    ),
                                  ),
                                ),
                                Positioned(
                                  right: 8,
                                  bottom: 8,
                                  child: IconButton(
                                    tooltip: savedPlaceIds.contains(place.id)
                                        ? 'Hapus dari tersimpan'
                                        : 'Simpan destinasi',
                                    onPressed: () => onSavedChanged(
                                      place,
                                      !savedPlaceIds.contains(place.id),
                                    ),
                                    icon: Icon(
                                      savedPlaceIds.contains(place.id)
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      color: savedPlaceIds.contains(place.id)
                                          ? Colors.red
                                          : kWhite,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }, childCount: places.length),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
