import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_platform_oyunu/oyun_platform_oyunu.dart';
import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(platformConfig.title.length, 33);
    expect(platformConfig.tagline.length, 33);
    for (final s in platformConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', timeout: const Timeout(Duration(minutes: 10)), () {
    expect(platformGameRules.levelCount, 100000);
    final planner = LevelPlanner(gameId: platformId, optionalMechanics: platformGameRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(platformGameRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
