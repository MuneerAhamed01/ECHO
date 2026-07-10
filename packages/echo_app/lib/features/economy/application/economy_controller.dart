import 'package:echo_app/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const coinsStorageKey = 'wallet_coins';
const ownedCosmeticsKey = 'owned_cosmetics';
const equippedThemeKey = 'equipped_board_theme';

/// Soft currency + cosmetics (RFC-010).
class EconomyState {
  const EconomyState({
    this.coins = 0,
    this.ownedCosmetics = const ['theme_default'],
    this.equippedTheme = 'theme_default',
  });

  final int coins;
  final List<String> ownedCosmetics;
  final String equippedTheme;

  EconomyState copyWith({
    int? coins,
    List<String>? ownedCosmetics,
    String? equippedTheme,
  }) {
    return EconomyState(
      coins: coins ?? this.coins,
      ownedCosmetics: ownedCosmetics ?? this.ownedCosmetics,
      equippedTheme: equippedTheme ?? this.equippedTheme,
    );
  }
}

class EconomyController extends AutoDisposeAsyncNotifier<EconomyState> {
  @override
  Future<EconomyState> build() async {
    final storage = ref.read(storageProvider);
    final coins = int.tryParse(storage.readString(coinsStorageKey) ?? '0') ?? 0;
    final ownedRaw = storage.readString(ownedCosmeticsKey);
    final owned = ownedRaw == null || ownedRaw.isEmpty
        ? const ['theme_default']
        : ownedRaw.split(',');
    final theme = storage.readString(equippedThemeKey) ?? 'theme_default';
    return EconomyState(
      coins: coins,
      ownedCosmetics: owned,
      equippedTheme: theme,
    );
  }

  /// MR-012: 10 coins per star + 5 first-clear bonus.
  Future<void> awardLevelClear({
    required int stars,
    required bool firstClear,
  }) async {
    final current = state.valueOrNull ?? const EconomyState();
    final gain = (stars * 10) + (firstClear ? 5 : 0);
    final next = current.copyWith(coins: current.coins + gain);
    await _persist(next);
    state = AsyncData(next);
  }

  Future<bool> buyCosmetic(String id, int cost) async {
    final current = state.valueOrNull ?? const EconomyState();
    if (current.ownedCosmetics.contains(id) || current.coins < cost) {
      return false;
    }
    final next = current.copyWith(
      coins: current.coins - cost,
      ownedCosmetics: [...current.ownedCosmetics, id],
    );
    await _persist(next);
    state = AsyncData(next);
    return true;
  }

  Future<void> equipTheme(String id) async {
    final current = state.valueOrNull ?? const EconomyState();
    if (!current.ownedCosmetics.contains(id)) {
      return;
    }
    final next = current.copyWith(equippedTheme: id);
    await _persist(next);
    state = AsyncData(next);
  }

  Future<void> _persist(EconomyState next) async {
    final storage = ref.read(storageProvider);
    await storage.writeString(coinsStorageKey, '${next.coins}');
    await storage.writeString(
      ownedCosmeticsKey,
      next.ownedCosmetics.join(','),
    );
    await storage.writeString(equippedThemeKey, next.equippedTheme);
  }
}

final economyControllerProvider =
    AutoDisposeAsyncNotifierProvider<EconomyController, EconomyState>(
  EconomyController.new,
);

/// Catalog of purchasable themes (RFC-010).
const kCosmeticCatalog = <({String id, String name, int cost})>[
  (id: 'theme_default', name: 'Classic', cost: 0),
  (id: 'theme_neon', name: 'Neon', cost: 100),
  (id: 'theme_forest', name: 'Forest', cost: 100),
];
