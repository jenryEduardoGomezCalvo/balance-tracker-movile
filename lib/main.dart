import 'package:flutter/material.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/groups/presentation/pages/groups_list_page.dart';
import 'features/groups/presentation/pages/group_detail_page.dart';
import 'features/groups/presentation/pages/create_group_page.dart';
import 'features/expenses/presentation/pages/create_expense_page.dart';
import 'features/expenses/presentation/pages/expense_detail_page.dart';
import 'features/payments/presentation/pages/create_payment_page.dart';

void main() {
  runApp(const SplitMXApp());
}

class SplitMXApp extends StatelessWidget {
  const SplitMXApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SplitMX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.dark,
        ),
      ),
      themeMode: ThemeMode.system,
      initialRoute: '/login',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/login':
            return MaterialPageRoute(
              builder: (_) => const LoginPage(),
            );
          case '/register':
            return MaterialPageRoute(
              builder: (_) => const RegisterPage(),
            );
          case '/groups':
            return MaterialPageRoute(
              builder: (_) => const GroupsListPage(),
            );
          case '/groups/create':
            return MaterialPageRoute(
              builder: (_) => const CreateGroupPage(),
            );
          case '/groups/detail':
            final groupId = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => GroupDetailPage(groupId: groupId),
            );
          case '/expenses/create':
            return MaterialPageRoute(
              builder: (_) => const CreateExpensePage(),
            );
          case '/expenses/detail':
            return MaterialPageRoute(
              builder: (_) => const ExpenseDetailPage(),
            );
          case '/payments/create':
            return MaterialPageRoute(
              builder: (_) => const CreatePaymentPage(),
            );
          default:
            return MaterialPageRoute(
              builder: (_) => const LoginPage(),
            );
        }
      },
    );
  }
}
