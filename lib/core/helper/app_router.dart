import 'package:flutter/material.dart';
import 'package:flutter_task/feature/filter/presentation/view/filter_view.dart';
import 'package:flutter_task/feature/main_home/presentation/view/main_view.dart';
import 'package:flutter_task/feature/plan/presentation/view/plan_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const mainView = '/';
  static const filterView = 'filterView';
  static const planView = 'planView';

  static var router = GoRouter(
    routes: [
      // main view
      GoRoute(
        path: mainView,
        builder: (BuildContext context, GoRouterState state) {
          return const MainView();
        },
      ),
      // filter view
      GoRoute(
        path: filterView,
        builder: (BuildContext context, GoRouterState state) {
          return const FilterView();
        },
      ),
      // plan view
      GoRoute(
        path: planView,
        builder: (BuildContext context, GoRouterState state) {
          return const PlanView();
        },
      ),
    ],
  );
}
