// lib/models/ghi_chu.dart
//
// Lớp mô hình: một dòng trong bảng ghi_chu.
//
// sqflite chỉ biết làm việc với Map<String, Object?>, nên mọi lớp mô hình
// đều cần hai hàm chuyển đổi: toMap() để ghi xuống, fromMap() để đọc lên.

class GhiChu {
  final int? id;
  final String tieuDe;
  final String noiDung;
  final bool ghim;
  final DateTime capNhatLuc;

  const GhiChu({
    this.id,
    required this.tieuDe,
    required this.noiDung,
    this.ghim = false,
    required this.capNhatLuc,
  });

  GhiChu copyWith({
    int? id,
    String? tieuDe,
    String? noiDung,
    bool? ghim,
    DateTime? capNhatLuc,
  }) {
    return GhiChu(
      id: id ?? this.id,
      tieuDe: tieuDe ?? this.tieuDe,
      noiDung: noiDung ?? this.noiDung,
      ghim: ghim ?? this.ghim,
      capNhatLuc: capNhatLuc ?? this.capNhatLuc,
    );
  }

  Map<String, Object?> toMap() {
    return {
      if (id != null) 'id': id,
      'tieu_de': tieuDe,
      'noi_dung': noiDung,
      'ghim': ghim ? 1 : 0,
      'cap_nhat_luc': capNhatLuc.millisecondsSinceEpoch,
    };
  }

  factory GhiChu.fromMap(Map<String, Object?> m) {
    return GhiChu(
      id: m['id'] as int?,
      tieuDe: (m['tieu_de'] as String?) ?? '',
      noiDung: (m['noi_dung'] as String?) ?? '',
      ghim: (m['ghim'] as int? ?? 0) == 1,
      capNhatLuc: DateTime.fromMillisecondsSinceEpoch(
        (m['cap_nhat_luc'] as int?) ?? 0,
      ),
    );
  }

  String get thoiGianNgan {
    String hai(int n) => n.toString().padLeft(2, '0');
    return '${hai(capNhatLuc.hour)}:${hai(capNhatLuc.minute)}'
        ' · ${hai(capNhatLuc.day)}/${hai(capNhatLuc.month)}';
  }
}
