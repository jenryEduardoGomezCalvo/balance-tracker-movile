import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'injection_container.dart';
import 'features/auth/presentation/providers/auth_provider.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/groups/presentation/pages/groups_list_page.dart';
import 'features/groups/presentation/pages/group_detail_page.dart';
import 'features/groups/presentation/pages/create_group_page.dart';
import 'features/groups/presentation/pages/edit_group_page.dart';
import 'features/expenses/presentation/pages/expenses_list_page.dart';
import 'features/expenses/presentation/pages/create_expense_page.dart';
import 'features/expenses/presentation/pages/expense_detail_page.dart';
import 'features/balances/presentation/pages/balances_page.dart';
import 'features/payments/presentation/pages/payments_list_page.dart';
import 'features/payments/presentation/pages/create_payment_page.dart';
import 'shared/themes/theme.dart';

class SplitMXApp extends StatelessWidget {
  final InjectionContainer injectionContainer;

  const SplitMXApp({super.key, required this.injectionContainer});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>.value(
          value: injectionContainer.authProvider,
        ),
        ChangeNotifierProvider.value(
          value: injectionContainer.groupProvider,
        ),
        ChangeNotifierProvider.value(
          value: injectionContainer.expenseProvider,
        ),
        ChangeNotifierProvider.value(
          value: injectionContainer.balanceProvider,
        ),
        ChangeNotifierProvider.value(
          value: injectionContainer.paymentProvider,
        ),
      ],
      child: MaterialApp(
        title: 'SplitMX',
        debugShowCheckedModeBanner: false,
        theme: MaterialTheme(ThemeData.light().textTheme).light(),
        darkTheme: MaterialTheme(ThemeData.light().textTheme).dark(),
        themeMode: ThemeMode.system,
        initialRoute: '/',
        onGenerateRoute: (settings) {
          final uri = Uri.tryParse(settings.name ?? '');
          final path = uri?.path ?? '';
          final segments = path.split('/').where((s) => s.isNotEmpty).toList();

          switch (path) {
            case '/':
              return MaterialPageRoute(
                builder: (_) => const _InitialPage(),
              );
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
            case '/create-group':
              return MaterialPageRoute(
                builder: (_) => const CreateGroupPage(),
              );
          }

          if (segments.length >= 2 && segments[0] == 'groups') {
            final groupId = segments[1];

            if (path == '/groups/$groupId') {
              return MaterialPageRoute(
                builder: (_) => GroupDetailPage(groupId: groupId),
              );
            }
            if (path == '/groups/$groupId/edit') {
              return MaterialPageRoute(
                builder: (_) => EditGroupPage(groupId: groupId),
              );
            }
            if (path == '/groups/$groupId/balances') {
              return MaterialPageRoute(
                builder: (_) => BalancesPage(groupId: groupId),
              );
            }
            if (path == '/groups/$groupId/payments') {
              return MaterialPageRoute(
                builder: (_) => PaymentsListPage(groupId: groupId),
              );
            }
            if (path == '/groups/$groupId/payments/create') {
              return MaterialPageRoute(
                builder: (_) => CreatePaymentPage(groupId: groupId),
                settings: settings,
              );
            }

            if (segments.length >= 4 && segments[2] == 'expenses') {
              final expenseId = segments[3];

              if (path == '/groups/$groupId/expenses') {
                return MaterialPageRoute(
                  builder: (_) => ExpensesListPage(groupId: groupId),
                );
              }
              if (path == '/groups/$groupId/expenses/create') {
                return MaterialPageRoute(
                  builder: (_) => CreateExpensePage(groupId: groupId),
                );
              }
              if (path == '/groups/$groupId/expenses/$expenseId') {
                return MaterialPageRoute(
                  builder: (_) => ExpenseDetailPage(
                    groupId: groupId,
                    expenseId: expenseId,
                  ),
                );
              }
            }
          }

          return MaterialPageRoute(
            builder: (_) => const LoginPage(),
          );
        },
      ),
    );
  }
}

class _InitialPage extends StatelessWidget {
  const _InitialPage();

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    return authProvider.isAuthenticated
        ? const GroupsListPage()
        : const LoginPage();
  }
}
