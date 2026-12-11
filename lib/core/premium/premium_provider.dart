import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../constants/app_config.dart';

final premiumProvider =
StateNotifierProvider<PremiumNotifier, PremiumState>(
  (ref) => PremiumNotifier(),
);

class PremiumState {
  final bool isPremium;
  final String? activePlan;
  final DateTime? expiryDate;

  PremiumState({
    required this.isPremium,
    this.activePlan,
    this.expiryDate,
  });

  PremiumState copyWith({
    bool? isPremium,
    String? activePlan,
    DateTime? expiryDate,
  }) {
    return PremiumState(
      isPremium: isPremium ?? this.isPremium,
      activePlan: activePlan ?? this.activePlan,
      expiryDate: expiryDate ?? this.expiryDate,
    );
  }

  // Computed property to check if premium is active
  bool get isActive {
    if (!isPremium) return false;
    if (activePlan == 'lifetime') return true;
    if (expiryDate != null && expiryDate!.isAfter(DateTime.now())) {
      return true;
    }
    return false;
  }
}

class PremiumNotifier extends StateNotifier<PremiumState> {
  PremiumNotifier() : super(PremiumState(isPremium: false)) {
    loadPremium();
  }

  final Box box = Hive.box('settings_box');

  void loadPremium() {
    final isPremium = box.get('is_premium', defaultValue: false);
    final plan = box.get('premium_plan');
    final expiry = box.get('premium_expiry');

    state = PremiumState(
      isPremium: isPremium,
      activePlan: plan,
      expiryDate: expiry != null ? DateTime.parse(expiry) : null,
    );
  }

  Future<void> setPremium({
    required bool value,
    String? plan,
    DateTime? expiry,
  }) async {
    state = state.copyWith(
      isPremium: value,
      activePlan: value ? plan : null,
      expiryDate: value ? expiry : null,
    );

    await box.put('is_premium', value);
    if (value) {
      await box.put('premium_plan', plan);
      await box.put('premium_expiry', expiry?.toIso8601String());
    } else {
      await box.delete('premium_plan');
      await box.delete('premium_expiry');
    }
  }

  bool get isActive {
    if (!state.isPremium) return false;
    if (state.activePlan == 'lifetime') return true;
    if (state.expiryDate != null && state.expiryDate!.isAfter(DateTime.now())) {
      return true;
    }
    // Expired
    setPremium(value: false);
    return false;
  }
}