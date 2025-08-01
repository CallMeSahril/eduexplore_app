class UserProgressModel {
  final int pulauId;
  final String namaPulau;
  final String assetPulau;
  final List<Provinsi> provinsi;

  UserProgressModel({
    required this.pulauId,
    required this.namaPulau,
    required this.assetPulau,
    required this.provinsi,
  });

  factory UserProgressModel.fromJson(Map<String, dynamic> json) {
    var list = json['provinsi'] as List;
    List<Provinsi> provinsiList =
        list.map((i) => Provinsi.fromJson(i)).toList();

    return UserProgressModel(
      pulauId: json['pulau'],
      namaPulau: json['pulau_nama'],
      assetPulau: json['pulau_ikon_url'] ?? '',
      provinsi: provinsiList,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'pulau': pulauId,
      'pulau_nama': namaPulau,
      'pulau_ikon_url': assetPulau,
      'provinsi': provinsi.map((e) => e.toJson()).toList(),
    };
  }
}

class Provinsi {
  final int provinsiId;
  final String namaProvinsi;
  final String assetProvinsi;
  final bool isUnlocked;
  final String status;
  final double offsetX;
  final double offsetY;
  final int progress;
  final int lives;

  Provinsi({
    required this.provinsiId,
    required this.namaProvinsi,
    required this.assetProvinsi,
    required this.isUnlocked,
    required this.status,
    this.offsetX = 0.0,
    this.offsetY = 0.0,
    this.progress = 0,
    this.lives = 3,
  });

  factory Provinsi.fromJson(Map<String, dynamic> json) {
    return Provinsi(
      status: json['status'],
      provinsiId: json['provinsi'],
      namaProvinsi: json['nama'],
      assetProvinsi: json['ikon_url'] ?? '',
      isUnlocked: json['status'] == 'terbuka',
      offsetX: (json['x'] ?? 0).toDouble(),
      offsetY: (json['y'] ?? 0).toDouble(),
      progress: json['progress'] ?? 0,
      lives: json['lives'] ?? 3,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'provinsi': provinsiId,
      'nama': namaProvinsi,
      'ikon_url': assetProvinsi,
      'status': isUnlocked ? 'terbuka' : 'terkunci',
      'x': offsetX,
      'y': offsetY,
      'progress': progress,
      'lives': lives,
    };
  }
}
