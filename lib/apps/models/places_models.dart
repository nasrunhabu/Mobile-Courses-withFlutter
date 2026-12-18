class PlacesModels {
  final int id;
  final String name;
  final String location;
  final String rating;
  final String images;
  final String description;

  const PlacesModels({
    required this.id, 
    required this.name, 
    required this.location, 
    required this.rating, 
    required this.images,
    required this.description,
    });
}

const List<PlacesModels> places = [
  PlacesModels(
    id: 1, 
    name: "Pulau Komodo", 
    location: "Nusa Tenggara Timur", 
    rating: "4.9", 
    images: "https://asset.kompas.com/crops/eIP2s99xXyYl2dhwW9hDQ6QxisY=/0x0:780x520/750x500/data/photo/2019/09/26/5d8c64544d656.jpg",
    description: 'Pulau Komodo adalah pulau seluas sekitar 390 km² di ujung paling barat Provinsi Nusa Tenggara Timur (NTT), Indonesia (Kecamatan Komodo, Kabupaten Manggarai Barat), yang terkenal sebagai habitat asli biawak komodo (Varanus komodoensis) dan bagian utama Taman Nasional Komodo. Kawasan taman nasional ini telah ditetapkan sebagai Situs Warisan Dunia UNESCO dan Cagar Biosfer Manusia dan Alam.',
  ),
  PlacesModels(
    id: 2, 
    name: "Raja Ampat", 
    location: "Papua Barat", 
    rating: "5.0", 
    images: "https://media.cnn.com/api/v1/images/stellar/prod/220831153303-02-raja-ampat-blue-parks-award-papua-diving-resorts.jpg?c=original",
    description: 'Kepulauan Raja Ampat adalah gugusan kepulauan di ujung barat Pulau Papua, tepatnya di Provinsi Papua Barat Daya (dengan ibu kota kabupaten di Waisai, Pulau Waigeo). Kawasan ini terdiri dari lebih dari 1.500 pulau kecil dan dikenal sebagai salah satu destinasi bahari sekaligus pusat keanekaragaman hayati laut terkaya di dunia.',
    ),
  PlacesModels(
    id: 3, 
    name: "Nusa Penida", 
    location: "Bali", 
    rating: "4.9", 
    images: "https://dyubalivacation.com/wp-content/uploads/2026/11/broken-beach-1600x900-3.jpg",
    description: 'Nusa Penida adalah sebuah pulau sekaligus kecamatan di Kabupaten Klungkung, Bali, yang terletak di sebelah tenggara daratan utama Bali dan dipisahkan oleh Selat Badung. Kawasan administratifnya mencakup tiga pulau Nusa Penida, Nusa Lembongan, dan Nusa Ceningan dengan luas keseluruhan sekitar 203–210 km².'
    )
];
