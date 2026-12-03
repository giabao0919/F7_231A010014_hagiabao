// lib/data/cai_dat.dart
//
// shared_preferences = SharedPreferences của Android, gói lại cho Flutter.
// Dùng cho THIẾT LẬP NHỎ: cờ bật/tắt, lựa chọn sắp xếp, lần mở app gần nhất.
// KHÔNG dùng để lưu danh sách dữ liệu — đó là việc của SQLite.

import 'package:shared_preferences/shared_preferences.dart';

enum KieuSapXep { moiNhat, tieuDe }

class CaiDat {
  CaiDat._tao();
  static final CaiDat instance = CaiDat._tao();

  static const _kCheDoToi = 'che_do_toi';
  static const _kSapXep = 'sap_xep';
  static const _kSoLanMo = 'so_lan_mo';

  SharedPreferences? _pref;

  /// Gọi MỘT LẦN trong main() trước runApp.
  /// Nếu quên, mọi hàm bên dưới sẽ ném lỗi vì _pref còn null.
  Future<void> khoiTao() async {
    _pref ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get _p {
    final x = _pref;
    if (x == null) {
      throw StateError('Chưa gọi CaiDat.instance.khoiTao() trong main()');
    }
    return x;
  }

  // getBool trả về null nếu chưa từng ghi — luôn có giá trị mặc định.
  bool get cheDoToi => _p.getBool(_kCheDoToi) ?? false;
  Future<void> datCheDoToi(bool v) => _p.setBool(_kCheDoToi, v);

  KieuSapXep get sapXep {
    final i = _p.getInt(_kSapXep) ?? 0;
    // Phòng trường hợp bản cũ ghi số nằm ngoài danh sách enum hiện tại.
    return (i >= 0 && i < KieuSapXep.values.length)
        ? KieuSapXep.values[i]
        : KieuSapXep.moiNhat;
  }

  Future<void> datSapXep(KieuSapXep v) => _p.setInt(_kSapXep, v.index);

  int get soLanMo => _p.getInt(_kSoLanMo) ?? 0;
  Future<void> tangSoLanMo() => _p.setInt(_kSoLanMo, soLanMo + 1);
}
