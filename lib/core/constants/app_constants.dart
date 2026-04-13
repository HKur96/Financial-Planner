abstract class AppConstants {
  static const String appName = 'Lumea Finance';
  static const String userName = 'Budi';
  static const String greeting = 'Halo, Budi';
  static const String subGreeting = 'Selamat pagi, kelola asetmu hari ini.';

  // Onboarding step count
  static const int totalOnboardingSteps = 6;
}

abstract class RouteNames {
  static const String dashboard = '/';
  static const String analisisRekap = '/recap';
  static const String ringkasanTahunan = '/summary';
  static const String catatanBulanan = '/monthly';

  // Onboarding flow
  static const String onboarding = '/onboarding';
  static const String step1 = '/onboarding/step1';
  static const String step2 = '/onboarding/step2';
  static const String step3 = '/onboarding/step3';
  static const String step4 = '/onboarding/step4';
  static const String step5 = '/onboarding/step5';
  static const String step6 = '/onboarding/step6';
}
