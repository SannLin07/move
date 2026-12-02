import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'app/bootstrap/router.dart';
import 'app/presentation/platform_widgets.dart';
import 'features/personal_sync/data/personal_sync_providers.dart';
import 'features/personal_sync/data/sync_runner.dart';
import 'features/personal_sync/domain/sync_feature.dart';
import 'features/personal_sync/domain/personal_clock.dart';
import 'features/workspaces/presentation/workspace_pages.dart';
import 'features/account/data/remote_account.dart';
import 'l10n/generated/app_localizations.dart';
import 'l10n/localization.dart';

import 'assistant/workout_assistant.dart';
import 'ui/dashboard.dart';
import 'ui/design.dart';
import 'ui/planner.dart';
import 'workouts/workout_controller.dart';
import 'workouts/workout_store.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  const endpoint = String.fromEnvironment('MOVE_ASSISTANT_URL');
  runApp(
    MoveApp(
      store: kIsWeb ? BrowserWorkoutStore() : SqliteWorkoutStore(),
      assistant: WorkoutAssistant(
        endpoint: endpoint.isEmpty ? null : Uri.tryParse(endpoint),
      ),
    ),
  );
}

class MoveApp extends StatelessWidget {
  const MoveApp({
    required this.store,
    required this.assistant,
    this.now,
    super.key,
  });
  final WorkoutStore store;
  final WorkoutAssistant assistant;
  final DateTime Function()? now;

  @override
  Widget build(BuildContext context) => ProviderScope(
    overrides: [
      if (store case final SqliteWorkoutStore device)
        sqliteWorkoutStoreProvider.overrideWithValue(device),
    ],
    child: _MoveRouterApp(app: this),
  );
}

class _MoveRouterApp extends ConsumerStatefulWidget {
  const _MoveRouterApp({required this.app});
  final MoveApp app;

  @override
  ConsumerState<_MoveRouterApp> createState() => _MoveRouterAppState();
}

class _MoveRouterAppState extends ConsumerState<_MoveRouterApp> {
  late final _router = moveRouter(
    (tab) => _Home(
      store: widget.app.store,
      assistant: widget.app.assistant,
      now: widget.app.now,
      selectedTab: tab,
    ),
    (_) => Consumer(
      builder: (context, ref, _) {
        final runner = ref.watch(personalRunnerProvider);
        if (runner != null) {
          final zone =
              ref.watch(accountProvider).asData?.value?.timezone ?? 'UTC';
          return _Home(
            key: ValueKey((runner.store.scope, zone)),
            store: runner.store,
            assistant: widget.app.assistant,
            syncRunner: runner,
            now: widget.app.now ?? personalClock(zone),
            selectedTab: 0,
          );
        }
        return WorkspaceScaffold(
          title: context.l10n.personalSync,
          back: '/workspaces/personal',
          children: [
            if (ref.watch(personalStoreProvider).isLoading)
              const LoadingPanel()
            else
              Text(context.l10n.personalDetail),
          ],
        );
      },
    ),
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (personalSyncEnabled) ref.watch(personalRunnerProvider);
    ref.listen(accountProvider, (previous, next) {
      final previousId = previous?.value?.id;
      final nextId = next.asData?.value?.id;
      if (!next.isLoading &&
          previousId != null &&
          nextId != previousId &&
          _router.routeInformationProvider.value.uri.path.startsWith(
            '/workspaces/personal',
          )) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) _router.go('/workspaces');
        });
      }
      if (next.value case final profile?) {
        ref.read(localeProvider.notifier).select(profile.locale);
      }
    });
    return MaterialApp.router(
      title: 'MOVE.',
      debugShowCheckedModeBanner: false,
      theme: moveTheme(),
      routerConfig: _router,
      locale: ref.watch(localeProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}

class _Home extends StatefulWidget {
  const _Home({
    required this.store,
    required this.assistant,
    required this.selectedTab,
    this.now,
    this.syncRunner,
    super.key,
  });
  final int selectedTab;
  final PersonalSyncRunner? syncRunner;
  final WorkoutStore store;
  final WorkoutAssistant assistant;
  final DateTime Function()? now;

  @override
  State<_Home> createState() => _HomeState();
}

class _HomeState extends State<_Home> with WidgetsBindingObserver {
  late final WorkoutController _controller;
  Timer? _calendarTicker;
  late int _page = widget.selectedTab;
  int _syncUpdates = 0;
  bool _reloadPending = false;

  @override
  void initState() {
    super.initState();
    _controller = WorkoutController(widget.store, now: widget.now);
    WidgetsBinding.instance.addObserver(this);
    _syncUpdates = widget.syncRunner?.updates ?? 0;
    widget.syncRunner?.addListener(_syncChanged);
    _controller.addListener(_reloadWhenIdle);
    unawaited(_controller.load());
    _calendarTicker = Timer.periodic(
      const Duration(minutes: 1),
      (_) => _refreshDate(),
    );
  }

  @override
  void didUpdateWidget(covariant _Home oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedTab != oldWidget.selectedTab) _page = widget.selectedTab;
    if (widget.syncRunner != oldWidget.syncRunner) {
      oldWidget.syncRunner?.removeListener(_syncChanged);
      widget.syncRunner?.addListener(_syncChanged);
      _syncUpdates = widget.syncRunner?.updates ?? 0;
      _reloadPending = true;
      _reloadWhenIdle();
    }
  }

  void _syncChanged() {
    final update = widget.syncRunner?.updates;
    if (update == null || update == _syncUpdates) return;
    _syncUpdates = update;
    _reloadPending = true;
    _reloadWhenIdle();
  }

  void _reloadWhenIdle() {
    if (!_reloadPending || !mounted || _controller.busy) return;
    _reloadPending = false;
    unawaited(_controller.load());
  }

  void _refreshDate() {
    if (_controller.ready && mounted) {
      unawaited(_controller.rollover());
      setState(() {});
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      final runner = widget.syncRunner;
      if (runner != null) unawaited(runner.run());
      _refreshDate();
    }
  }

  @override
  void dispose() {
    _calendarTicker?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    widget.syncRunner?.removeListener(_syncChanged);
    _controller.removeListener(_reloadWhenIdle);
    _controller.dispose();
    super.dispose();
  }

  void _select(int value) => setState(() => _page = value);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _controller,
    builder: (context, _) => Scaffold(
      appBar: AppBar(
        toolbarHeight: 65,
        titleSpacing: 20,
        title: Semantics(
          label: 'MOVE.',
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const IconTile(
                Icons.bolt_rounded,
                background: forest,
                foreground: lime,
              ),
              const SizedBox(width: 9),
              Flexible(
                child: Text(
                  'MOVE.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.1,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: context.l10n.workspaces,
            onPressed: () => context.go('/workspaces'),
            icon: const Icon(Icons.groups_outlined),
          ),
          IconButton(
            tooltip: widget.syncRunner == null
                ? context.l10n.settings
                : context.l10n.personalSync,
            onPressed: widget.syncRunner != null
                ? () => context.go('/workspaces/personal')
                : !_controller.ready
                ? null
                : () => Navigator.of(context).push<void>(
                    MaterialPageRoute(
                      builder: (_) => DataSettings(
                        controller: _controller,
                        device: widget.store is SqliteWorkoutStore
                            ? widget.store as SqliteWorkoutStore
                            : null,
                      ),
                    ),
                  ),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: _controller.ready
          ? IndexedStack(
              index: _page,
              children: [
                Dashboard(
                  controller: _controller,
                  assistant: widget.assistant,
                  onProgress: () => _select(2),
                ),
                Planner(controller: _controller),
                ProgressPage(controller: _controller),
              ],
            )
          : _startup(),
      bottomNavigationBar: _controller.ready
          ? NavigationBar(
              backgroundColor: paper,
              indicatorColor: sage,
              selectedIndex: _page,
              onDestinationSelected: _select,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home_rounded),
                  label: context.l10n.today,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.calendar_today_outlined),
                  selectedIcon: const Icon(Icons.event_note_rounded),
                  label: context.l10n.plan,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.bar_chart_outlined),
                  selectedIcon: const Icon(Icons.bar_chart_rounded),
                  label: context.l10n.progress,
                ),
              ],
            )
          : null,
    ),
  );

  Widget _startup() {
    if (_controller.error case final String message) {
      return PageBody(
        children: [
          const SectionTitle('Could not open your plan'),
          InlineError(message),
          FilledButton(
            onPressed: _controller.busy ? null : _controller.load,
            child: const Text('Try again'),
          ),
        ],
      );
    }
    return const Center(
      child: CircularProgressIndicator(
        semanticsLabel: 'Loading your workout plan',
      ),
    );
  }
}
