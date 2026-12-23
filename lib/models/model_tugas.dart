class ModelTugas {
  ModelTugas(
    this.nama, {
    this.id,
    this.selesai = false,
    this.dibuatPada,
  });

  final String? id;
  String nama;
  bool selesai;
  final DateTime? dibuatPada;

  factory ModelTugas.fromMap(Map<String, dynamic> map) {
    return ModelTugas(
      map['nama'] as String? ?? '',
      id: map['id']?.toString(),
      selesai: map['selesai'] as bool? ?? false,
      dibuatPada: map['created_at'] != null
          ? DateTime.tryParse(map['created_at'].toString())
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      if (id != null) 'id': id,
      'nama': nama,
      'selesai': selesai,
    };
  }
}
