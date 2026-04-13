import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'data/datasources/local_datasource.dart';
import 'data/repositories/financial_repository_impl.dart';
import 'data/repositories/transaction_repository_impl.dart';
import 'domain/repositories/financial_repository.dart';
import 'domain/repositories/transaction_repository.dart';
import 'presentation/providers/account_balance_provider.dart';
import 'presentation/providers/annual_summary_provider.dart';
import 'presentation/providers/dashboard_provider.dart';
import 'presentation/providers/financial_goal_provider.dart';
import 'presentation/providers/monthly_summary_provider.dart';
import 'presentation/providers/onboarding_provider.dart';
import 'presentation/providers/sinking_fund_provider.dart';
import 'presentation/screens/main_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ── Hive init ──────────────────────────────────────────────────────────────
  await Hive.initFlutter();

  // ── Data layer (single datasource, shared across repos) ───────────────────
  final localDataSource = LocalDataSource();
  await localDataSource.init(); // opens Hive boxes + seeds on first run

  final FinancialRepository financialRepository =
      FinancialRepositoryImpl(localDataSource);
  final TransactionRepository transactionRepository =
      TransactionRepositoryImpl(localDataSource);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => DashboardProvider(financialRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => OnboardingProvider(),
        ),
        ChangeNotifierProvider(
          create: (_) => AssetProvider(financialRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => SinkingFundProvider(financialRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => FinancialGoalProvider(financialRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => AccountBalanceProvider(financialRepository),
        ),
        ChangeNotifierProvider(
          create: (_) => MonthlySummaryProvider(
            financialRepository,
            transactionRepository,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => AnnualSummaryProvider(financialRepository),
        ),
      ],
      child: const LumeaFinanceApp(),
    ),
  );
}

class LumeaFinanceApp extends StatelessWidget {
  const LumeaFinanceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lumea Finance',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShell(),
    );
  }
}
