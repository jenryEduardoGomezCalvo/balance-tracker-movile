import 'package:http/http.dart' as http;

import 'core/http/http_client.dart';
import 'core/storage/token_storage.dart';

import 'features/auth/data/datasources/auth_datasource.dart';
import 'features/auth/data/repositories/auth_repository_impl.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'features/auth/domain/usecases/login_usecase.dart';
import 'features/auth/domain/usecases/register_usecase.dart';
import 'features/auth/domain/usecases/get_current_user_usecase.dart';
import 'features/auth/presentation/providers/auth_provider.dart';

import 'features/groups/data/datasources/group_datasource.dart';
import 'features/groups/data/repositories/group_repository_impl.dart';
import 'features/groups/domain/repositories/group_repository.dart';
import 'features/groups/domain/usecases/create_group_usecase.dart';
import 'features/groups/domain/usecases/get_groups_usecase.dart';
import 'features/groups/domain/usecases/get_group_details_usecase.dart';
import 'features/groups/domain/usecases/update_group_usecase.dart';
import 'features/groups/domain/usecases/delete_group_usecase.dart';
import 'features/groups/domain/usecases/add_member_usecase.dart';
import 'features/groups/domain/usecases/get_members_usecase.dart';
import 'features/groups/domain/usecases/remove_member_usecase.dart';
import 'features/groups/presentation/providers/group_provider.dart';

import 'features/expenses/data/datasources/expense_datasource.dart';
import 'features/expenses/data/repositories/expense_repository_impl.dart';
import 'features/expenses/domain/repositories/expense_repository.dart';
import 'features/expenses/domain/usecases/create_expense_usecase.dart';
import 'features/expenses/domain/usecases/get_expenses_usecase.dart';
import 'features/expenses/domain/usecases/update_expense_usecase.dart';
import 'features/expenses/domain/usecases/delete_expense_usecase.dart';
import 'features/expenses/presentation/providers/expense_provider.dart';

import 'features/balances/data/datasources/balance_datasource.dart';
import 'features/balances/data/repositories/balance_repository_impl.dart';
import 'features/balances/domain/repositories/balance_repository.dart';
import 'features/balances/domain/usecases/get_balances_usecase.dart';
import 'features/balances/presentation/providers/balance_provider.dart';

import 'features/payments/data/datasources/payment_datasource.dart';
import 'features/payments/data/repositories/payment_repository_impl.dart';
import 'features/payments/domain/repositories/payment_repository.dart';
import 'features/payments/domain/usecases/create_payment_usecase.dart';
import 'features/payments/domain/usecases/get_payments_usecase.dart';
import 'features/payments/presentation/providers/payment_provider.dart';

class InjectionContainer {
  late final TokenStorage tokenStorage;
  late final HttpClient httpClient;

  late final AuthDataSource authDataSource;
  late final AuthRepository authRepository;
  late final LoginUseCase loginUseCase;
  late final RegisterUseCase registerUseCase;
  late final GetCurrentUserUseCase getCurrentUserUseCase;
  late final AuthProvider authProvider;

  late final GroupDataSource groupDataSource;
  late final GroupRepository groupRepository;
  late final CreateGroupUseCase createGroupUseCase;
  late final GetGroupsUseCase getGroupsUseCase;
  late final GetGroupDetailsUseCase getGroupDetailsUseCase;
  late final UpdateGroupUseCase updateGroupUseCase;
  late final DeleteGroupUseCase deleteGroupUseCase;
  late final AddMemberUseCase addMemberUseCase;
  late final GetMembersUseCase getMembersUseCase;
  late final RemoveMemberUseCase removeMemberUseCase;
  late final GroupProvider groupProvider;

  late final ExpenseDataSource expenseDataSource;
  late final ExpenseRepository expenseRepository;
  late final CreateExpenseUseCase createExpenseUseCase;
  late final GetExpensesUseCase getExpensesUseCase;
  late final UpdateExpenseUseCase updateExpenseUseCase;
  late final DeleteExpenseUseCase deleteExpenseUseCase;
  late final ExpenseProvider expenseProvider;

  late final BalanceDataSource balanceDataSource;
  late final BalanceRepository balanceRepository;
  late final GetBalancesUseCase getBalancesUseCase;
  late final GetBalanceSummaryUseCase getBalanceSummaryUseCase;
  late final BalanceProvider balanceProvider;

  late final PaymentDataSource paymentDataSource;
  late final PaymentRepository paymentRepository;
  late final CreatePaymentUseCase createPaymentUseCase;
  late final GetPaymentsUseCase getPaymentsUseCase;
  late final PaymentProvider paymentProvider;

  InjectionContainer() {
    _init();
  }

  void _init() {
    tokenStorage = TokenStorage();
    httpClient = HttpClient(http.Client(), tokenStorage);

    authDataSource = AuthDataSource(httpClient);
    authRepository = AuthRepositoryImpl(authDataSource, tokenStorage);
    loginUseCase = LoginUseCase(authRepository);
    registerUseCase = RegisterUseCase(authRepository);
    getCurrentUserUseCase = GetCurrentUserUseCase(authRepository);
    authProvider = AuthProvider(
      loginUseCase: loginUseCase,
      registerUseCase: registerUseCase,
      getCurrentUserUseCase: getCurrentUserUseCase,
      tokenStorage: tokenStorage,
    );

    groupDataSource = GroupDataSource(httpClient);
    groupRepository = GroupRepositoryImpl(groupDataSource);
    createGroupUseCase = CreateGroupUseCase(groupRepository);
    getGroupsUseCase = GetGroupsUseCase(groupRepository);
    getGroupDetailsUseCase = GetGroupDetailsUseCase(groupRepository);
    updateGroupUseCase = UpdateGroupUseCase(groupRepository);
    deleteGroupUseCase = DeleteGroupUseCase(groupRepository);
    addMemberUseCase = AddMemberUseCase(groupRepository);
    getMembersUseCase = GetMembersUseCase(groupRepository);
    removeMemberUseCase = RemoveMemberUseCase(groupRepository);
    groupProvider = GroupProvider(
      createGroupUseCase: createGroupUseCase,
      getGroupsUseCase: getGroupsUseCase,
      getGroupDetailsUseCase: getGroupDetailsUseCase,
      updateGroupUseCase: updateGroupUseCase,
      deleteGroupUseCase: deleteGroupUseCase,
      addMemberUseCase: addMemberUseCase,
      getMembersUseCase: getMembersUseCase,
      removeMemberUseCase: removeMemberUseCase,
    );

    expenseDataSource = ExpenseDataSource(httpClient);
    expenseRepository = ExpenseRepositoryImpl(expenseDataSource);
    createExpenseUseCase = CreateExpenseUseCase(expenseRepository);
    getExpensesUseCase = GetExpensesUseCase(expenseRepository);
    updateExpenseUseCase = UpdateExpenseUseCase(expenseRepository);
    deleteExpenseUseCase = DeleteExpenseUseCase(expenseRepository);
    expenseProvider = ExpenseProvider(
      createExpenseUseCase: createExpenseUseCase,
      getExpensesUseCase: getExpensesUseCase,
      updateExpenseUseCase: updateExpenseUseCase,
      deleteExpenseUseCase: deleteExpenseUseCase,
    );

    balanceDataSource = BalanceDataSource(httpClient);
    balanceRepository = BalanceRepositoryImpl(balanceDataSource);
    getBalancesUseCase = GetBalancesUseCase(balanceRepository);
    getBalanceSummaryUseCase = GetBalanceSummaryUseCase(balanceRepository);
    balanceProvider = BalanceProvider(
      getBalancesUseCase: getBalancesUseCase,
    );

    paymentDataSource = PaymentDataSource(httpClient);
    paymentRepository = PaymentRepositoryImpl(paymentDataSource);
    createPaymentUseCase = CreatePaymentUseCase(paymentRepository);
    getPaymentsUseCase = GetPaymentsUseCase(paymentRepository);
    paymentProvider = PaymentProvider(
      createPaymentUseCase: createPaymentUseCase,
      getPaymentsUseCase: getPaymentsUseCase,
    );
  }
}
