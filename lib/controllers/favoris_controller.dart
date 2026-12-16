import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavorisController extends GetxController {
  static const _clePrefs = 'favoris_ids';

  final ids = <int>{}.obs;
  SharedPreferences? _prefs;

  bool estFavori(int id) => ids.contains(id);
  int get nombre => ids.length;

  @override
  void onInit() {
    super.onInit();
    _charger();
    ever(ids, (_) => _sauvegarder());
  }

  Future<void> _charger() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    final sauvegardes = prefs.getStringList(_clePrefs);
    if (sauvegardes != null && ids.isEmpty) {
      ids.addAll(sauvegardes.map(int.parse));
    }
  }

  Future<void> _sauvegarder() async {
    final prefs = _prefs ??= await SharedPreferences.getInstance();
    await prefs.setStringList(
      _clePrefs,
      ids.map((id) => id.toString()).toList(),
    );
  }

  void basculer(int id) {
    if (!ids.remove(id)) ids.add(id);
  }
}
