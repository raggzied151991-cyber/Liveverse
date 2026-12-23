/// LIVEVERSE asset metadata.
/// This file defines product-side identifiers and display metadata only.
/// It does not grant permissions, process payments, or contain final artwork.

class VipTier {
  final int level;
  final String assetId;
  final String label;
  const VipTier(this.level, this.assetId, this.label);
}

class SupportBand {
  final int band;
  final int firstLevel;
  final int lastLevel;
  final String assetId;
  final String title;
  const SupportBand(this.band, this.firstLevel, this.lastLevel, this.assetId, this.title);
}

class LiveGift {
  final String id;
  final String title;
  final int demoCoins;
  final String assetId;
  const LiveGift(this.id, this.title, this.demoCoins, this.assetId);
}

class LiveRole {
  final String id;
  final String title;
  const LiveRole(this.id, this.title);
}

class LiveverseAssetCatalog {
  static const vipTiers = <VipTier>[
    VipTier(1, 'vip_01', 'VIP 1'), VipTier(2, 'vip_02', 'VIP 2'),
    VipTier(3, 'vip_03', 'VIP 3'), VipTier(4, 'vip_04', 'VIP 4'),
    VipTier(5, 'vip_05', 'VIP 5'), VipTier(6, 'vip_06', 'VIP 6'),
    VipTier(7, 'vip_07', 'VIP 7'), VipTier(8, 'vip_08', 'VIP 8'),
    VipTier(9, 'vip_09', 'VIP 9'), VipTier(10, 'vip_10', 'VIP 10'),
  ];

  static const supportBands = <SupportBand>[
    SupportBand(1, 1, 10, 'support_01', 'Rising'),
    SupportBand(2, 11, 20, 'support_02', 'Bronze'),
    SupportBand(3, 21, 30, 'support_03', 'Silver'),
    SupportBand(4, 31, 40, 'support_04', 'Gold'),
    SupportBand(5, 41, 50, 'support_05', 'Platinum'),
    SupportBand(6, 51, 60, 'support_06', 'Emerald'),
    SupportBand(7, 61, 70, 'support_07', 'Sapphire'),
    SupportBand(8, 71, 80, 'support_08', 'Ruby'),
    SupportBand(9, 81, 90, 'support_09', 'Diamond'),
    SupportBand(10, 91, 100, 'support_10', 'Ultimate'),
  ];

  /// Demo display values only; not a live wallet or payment price list.
  static const gifts = <LiveGift>[
    LiveGift('heart', 'Heart', 1, 'gift_heart'),
    LiveGift('star', 'Star', 5, 'gift_star'),
    LiveGift('crown', 'Crown', 10, 'gift_crown'),
    LiveGift('flower', 'Flower', 3, 'gift_flower'),
    LiveGift('celebration', 'Celebration', 20, 'gift_celebration'),
    LiveGift('live_fest_cake', 'LIVE FEST CAKE', 100, 'gift_live_fest_cake'),
  ];

  static const roles = <LiveRole>[
    LiveRole('owner', 'Owner'),
    LiveRole('super_admin', 'Super Admin'),
    LiveRole('admin', 'Admin'),
    LiveRole('moderator', 'Moderator'),
    LiveRole('agency', 'Agency'),
    LiveRole('creator', 'Creator'),
  ];

  static SupportBand supportBandFor(int level) {
    final safeLevel = level.clamp(1, 100);
    return supportBands.firstWhere(
      (band) => safeLevel >= band.firstLevel && safeLevel <= band.lastLevel,
    );
  }
}
