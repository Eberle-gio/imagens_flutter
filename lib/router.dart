import 'package:go_router/go_router.dart';

import 'screens/home_page.dart';
import 'screens/result_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: '/resultado',
      builder: (context, state) {
        final escolha = state.extra as String;

        return ResultPage(
          escolhaJogador: escolha,
        );
      },
    ),
  ],
);