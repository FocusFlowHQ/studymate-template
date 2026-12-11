import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/premium/premium_provider.dart';
import '../../../core/constants/app_config.dart';
import '../../../core/constants/app_strings.dart';

class UpgradeScreen extends ConsumerWidget {
  const UpgradeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final premiumState = ref.watch(premiumProvider);
    final isPremium = premiumState.isActive;
    final colorScheme = Theme.of(context).colorScheme;
    final primaryColor = colorScheme.primary;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(title: Text(AppStrings.upgradeTitle)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.amber, Colors.orange.shade400]),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Column(
                  children: [
                    Icon(Icons.workspace_premium, color: Colors.white, size: 60),
                    SizedBox(height: 16),
                    Text(
                      'StudyMate Premium',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Unlock the full student productivity experience',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // Current Plan
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: (isPremium ? Colors.green : Colors.orange).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: (isPremium ? Colors.green : Colors.orange).withOpacity(0.4)),
                ),
                child: Row(
                  children: [
                    Icon(isPremium ? Icons.verified : Icons.lock_outline, color: isPremium ? Colors.green : Colors.orange),
                    const SizedBox(width: 12),
                    Text(
                      isPremium ? 'Premium Active' : 'Free Plan',
                      style: TextStyle(
                        color: isPremium ? Colors.green : Colors.orange,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    if (premiumState.activePlan != null && isPremium) ...[
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(8)),
                        child: Text(premiumState.activePlan!.toUpperCase(), style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Pricing Plans
              if (!isPremium) ...[
                Text('Choose Your Plan', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                const SizedBox(height: 16),
                ...AppConfig.premiumPlans.entries.map((entry) => _buildPlanCard(context, entry.key, entry.value)),
                const SizedBox(height: 24),
              ],

              // Features
              Text('Premium Features', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
              const SizedBox(height: 16),
              _feature(context, Icons.block, AppStrings.adsRemoved),
              _feature(context, Icons.note_add, AppStrings.unlimitedNotes),
              _feature(context, Icons.calendar_month, AppStrings.unlimitedExams),
              _feature(context, Icons.category, 'Unlimited Categories'),
              _feature(context, Icons.picture_as_pdf, 'Unlimited PDF Imports'),
              _feature(context, Icons.analytics, AppStrings.advancedAnalytics),
              _feature(context, Icons.cloud_sync, AppStrings.cloudSync),
              _feature(context, Icons.support_agent, AppStrings.prioritySupport),

              const SizedBox(height: 24),

              // Restore Purchases
              if (isPremium)
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      await ref.read(premiumProvider.notifier).setPremium(value: false);
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Premium disabled for testing')));
                      }
                    },
                    icon: const Icon(Icons.workspace_premium),
                    label: const Text('Disable Test Premium'),
                  ),
                ),

              const SizedBox(height: 16),

              // Restore/Manage
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () async {
                        // Trigger restore purchases
                        _showMessage(context, 'Restore purchases functionality would connect to App Store/Play Store');
                      },
                      icon: const Icon(Icons.restore),
                      label: Text(AppStrings.restorePurchases),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => _launchUrl(AppConfig.playStoreUrl),
                      icon: const Icon(Icons.settings),
                      label: Text(AppStrings.manageSubscription),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanCard(BuildContext context, String planId, Map<String, dynamic> plan) {
    final colorScheme = Theme.of(context).colorScheme;
    final isPopular = planId == 'yearly';

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isPopular ? colorScheme.primary : colorScheme.onSurface.withOpacity(0.1),
          width: isPopular ? 2 : 1,
        ),
        boxShadow: isPopular
            ? [BoxShadow(blurRadius: 20, offset: const Offset(0, 8), color: colorScheme.primary.withOpacity(0.15))]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan['name'], style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                    Text(plan['period'], style: TextStyle(color: colorScheme.onSurface.withOpacity(0.6))),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(plan['price'], style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: colorScheme.onSurface)),
                  if (plan['discount'] != null)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(8)),
                      child: Text(plan['discount'], style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                    ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          ...List.generate(
            (plan['features'] as List).length,
            (index) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(Icons.check_circle, color: colorScheme.primary, size: 20),
                  const SizedBox(width: 12),
                  Expanded(child: Text(plan['features'][index], style: TextStyle(color: colorScheme.onSurface))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // In a real app, this would initiate the purchase flow
                _showMessage(context, 'Purchase flow would be implemented with in_app_purchase package');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: isPopular ? colorScheme.primary : null,
                foregroundColor: isPopular ? colorScheme.onPrimary : null,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Text(isPopular ? 'Most Popular' : 'Select'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _feature(BuildContext context, IconData icon, String text) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Theme.of(context).cardTheme.color, borderRadius: BorderRadius.circular(18)),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber.shade700),
          const SizedBox(width: 14),
          Expanded(child: Text(text, style: TextStyle(color: colorScheme.onSurface, fontWeight: FontWeight.w600))),
        ],
      ),
    );
  }

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }
}