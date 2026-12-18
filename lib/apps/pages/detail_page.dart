import 'package:material_ui/material_ui.dart';
import 'package:flutter_app/apps/themes/colors.dart';

class DetailPages extends StatefulWidget {
  final int id;
  final String name;
  final String location;
  final String rating;
  final String image;
  final String description;
  final bool isSaved;
  final ValueChanged<bool>? onSavedChanged;

  const DetailPages({
    super.key,
    required this.id,
    required this.name,
    required this.location,
    required this.rating,
    required this.image,
    required this.description,
    this.isSaved = false,
    this.onSavedChanged,
  });

  @override
  State<DetailPages> createState() => _DetailPagesState();
}

class _DetailPagesState extends State<DetailPages> {
  late bool _isSaved = widget.isSaved;

  void _toggleSaved() {
    setState(() => _isSaved = !_isSaved);
    widget.onSavedChanged?.call(_isSaved);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Destinasi'),
        actions: [
          IconButton(
            tooltip: _isSaved ? 'Hapus dari tersimpan' : 'Simpan destinasi',
            onPressed: _toggleSaved,
            icon: Icon(
              _isSaved ? Icons.favorite : Icons.favorite_border,
              color: _isSaved ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 24),
        children: [
          Hero(
            tag: widget.id,
            child: Image.network(
              widget.image,
              fit: BoxFit.cover,
              width: double.infinity,
              height: 300,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 300,
                color: kGrey.withValues(alpha: .2),
                alignment: Alignment.center,
                child: Icon(Icons.image_not_supported_outlined, color: kGrey),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.star, color: kYellow),
                const SizedBox(width: 4),
                Text(widget.rating),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              widget.location,
              style: TextStyle(fontSize: 14, color: kGrey),
            ),
          ),
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 24, 16, 8),
            child: Text(
              'Deskripsi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(widget.description, textAlign: TextAlign.justify),
          ),
        ],
      ),
    );
  }
}
