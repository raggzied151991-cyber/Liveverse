import 'package:flutter_test/flutter_test.dart';
import 'package:liveverse/data/asset_catalog.dart';

void main() {
  group('LIVEVERSE asset catalog', () {
    test('contains ten VIP tiers with stable asset identifiers', () {
      expect(LiveverseAssetCatalog.vipTiers, hasLength(10));
      expect(LiveverseAssetCatalog.vipTiers.first.level, 1);
      expect(LiveverseAssetCatalog.vipTiers.last.level, 10);
      expect(LiveverseAssetCatalog.vipTiers.map((tier) => tier.assetId).toSet(), hasLength(10));
    });

    test('covers all support levels in ten continuous bands', () {
      expect(LiveverseAssetCatalog.supportBands, hasLength(10));
      expect(LiveverseAssetCatalog.supportBandFor(1).band, 1);
      expect(LiveverseAssetCatalog.supportBandFor(10).band, 1);
      expect(LiveverseAssetCatalog.supportBandFor(11).band, 2);
      expect(LiveverseAssetCatalog.supportBandFor(100).title, 'Ultimate');
    });

    test('clamps support lookup to the supported 1–100 range', () {
      expect(LiveverseAssetCatalog.supportBandFor(0).firstLevel, 1);
      expect(LiveverseAssetCatalog.supportBandFor(101).lastLevel, 100);
    });

    test('gift identifiers are unique and values are demo-only metadata', () {
      expect(LiveverseAssetCatalog.gifts, isNotEmpty);
      expect(
        LiveverseAssetCatalog.gifts.map((gift) => gift.id).toSet(),
        hasLength(LiveverseAssetCatalog.gifts.length),
      );
      expect(LiveverseAssetCatalog.gifts.any((gift) => gift.id == 'live_fest_cake'), isTrue);
    });

    test('role identifiers are unique', () {
      expect(
        LiveverseAssetCatalog.roles.map((role) => role.id).toSet(),
        hasLength(LiveverseAssetCatalog.roles.length),
      );
    });
  });
}
