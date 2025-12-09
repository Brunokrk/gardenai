import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gardenai/features/home/presentation/views/home_view.dart';
import 'package:gardenai/features/login/presentation/views/login_view.dart';
import 'package:gardenai/features/splash/presentation/views/splash_view.dart';
import 'package:gardenai/routing/app_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      name: 'splash',
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginView(),
    ),
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const HomeView(),
    ),
    // Adicione outras rotas aqui conforme necessário
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(
      child: Text('Erro ao carregar a rota: ${state.error}'),
    ),
  ),
  redirect: (context, state) {
    //lógica de redirecionamento
    return null; 
  },
);
