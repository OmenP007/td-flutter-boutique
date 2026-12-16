import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:boutique/controllers/favoris_controller.dart';

void main() {
  setUp(() {
    Get.reset();
    SharedPreferences.setMockInitialValues({});
  });

  test('onInit restaure les favoris et ever sauvegarde chaque changement', () async {
    SharedPreferences.setMockInitialValues({
      'favoris_ids': ['1', '3'],
    });

    final f = Get.put(FavorisController());
    await Future<void>.delayed(Duration.zero);

    expect(f.estFavori(1), isTrue);
    expect(f.estFavori(3), isTrue);
    expect(f.nombre, 2);

    f.basculer(1);
    f.basculer(5);
    await Future<void>.delayed(Duration.zero);

    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('favoris_ids'), unorderedEquals(['3', '5']));
  });
}
