import 'package:bmoni_app/features/transfer/domain/entities/quote.dart';
import 'package:bmoni_app/features/transfer/presentation/screens/amount_entry_screen.dart';
import 'package:bmoni_app/features/transfer/presentation/screens/confirmation_screen.dart';
import 'package:go_router/go_router.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', builder: (context, state) => const AmountEntryScreen()),
    GoRoute(
      path: '/confirm',
      builder: (context, state) =>
          ConfirmationScreen(quote: state.extra as Quote),
    ),
  ],
);
