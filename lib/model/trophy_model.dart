class TrophyModel {
  final List<TrophyItem> provinsi;
  final List<TrophyItem> pulau;

  TrophyModel({required this.provinsi, required this.pulau});

  factory TrophyModel.fromJson(Map<String, dynamic> json) {
    return TrophyModel(
      provinsi: List<TrophyItem>.from(
        json['provinsi'].map((x) => TrophyItem.fromJson(x)),
      ),
      pulau: List<TrophyItem>.from(
        json['pulau'].map((x) => TrophyItem.fromJson(x)),
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'provinsi': provinsi.map((x) => x.toJson()).toList(),
      'pulau': pulau.map((x) => x.toJson()).toList(),
    };
  }
}

class TrophyItem {
  final String nama;
  final String ikonUrl;

  TrophyItem({required this.nama, required this.ikonUrl});

  factory TrophyItem.fromJson(Map<String, dynamic> json) {
    return TrophyItem(nama: json['nama'], ikonUrl: json['ikon_url']);
  }

  Map<String, dynamic> toJson() {
    return {'nama': nama, 'ikon_url': ikonUrl};
  }
}
