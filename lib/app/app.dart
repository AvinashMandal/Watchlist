import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/watchlist/data/repositories/in_memory_watchlist_repository.dart';
import '../features/watchlist/presentation/bloc/watchlist_bloc.dart';
import '../features/watchlist/presentation/pages/watchlist_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final repo = InMemoryWatchlistRepository();

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => WatchlistBloc(repository: repo)..add(const WatchlistStarted()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: '021 Trade - Watchlist',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF0B5FFF),
            brightness: Brightness.light,
          ),
        ),
        home: const WatchlistPage(),
      ),
    );
  }
}

