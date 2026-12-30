import 'package:flutter/material.dart';
import 'package:auto_route/auto_route.dart';

import 'note.dart';
import 'home_page.dart';
import 'note_detail_page.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: HomeRoute.page, initial: true),
    AutoRoute(page: NoteDetailRoute.page),
  ];
}
