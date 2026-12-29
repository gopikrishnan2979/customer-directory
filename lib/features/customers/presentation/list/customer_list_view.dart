import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_skeleton.dart';
import '../../../../core/widgets/failure_messages.dart';
import '../../../../core/widgets/message_view.dart';
import '../../../../core/widgets/state_illustration.dart';
import 'bloc/customer_list_bloc.dart';
import 'widgets/customer_card.dart';
import 'widgets/customer_list_header.dart';
import 'widgets/customer_search_field.dart';
import 'widgets/list_notices.dart';

/// The customer list with search, paging and pull to refresh. A full screen on
/// phones and the left pane on wide windows.
class CustomerListView extends StatefulWidget {
  const CustomerListView({
    required this.onCustomerTap,
    required this.headerAction,
    this.selectedId,
    this.banner,
    this.onReload,
    super.key,
  });

  final ValueChanged<int> onCustomerTap;

  /// The button beside the title.
  final Widget headerAction;
  final int? selectedId;

  /// Shown above the full list, but not above search or filter results.
  final Widget? banner;

  /// Called when the user reloads the list, so [banner] can reload as well.
  final VoidCallback? onReload;

  @override
  State<CustomerListView> createState() => _CustomerListViewState();
}

class _CustomerListViewState extends State<CustomerListView> {
  /// About five cards.
  static const _loadMoreExtent = 500.0;

  final _searchController = TextEditingController();
  final _scrollController = ScrollController();

  CustomerListBloc get _bloc => context.read<CustomerListBloc>();

  @override
  void initState() {
    super.initState();
    _searchController.text = _bloc.state.query;
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _reload() {
    widget.onReload?.call();
    _bloc.add(const CustomerListEvent.loadRequested());
  }

  Future<void> _refresh() async {
    final bloc = _bloc;
    final finished = bloc.stream.firstWhere(
      (state) => !state.isRefreshing,
      orElse: () => bloc.state,
    );
    widget.onReload?.call();
    bloc.add(const CustomerListEvent.refreshRequested());
    await finished;
  }

  void _clearSearch() {
    _searchController.clear();
    _bloc.add(const CustomerListEvent.queryChanged(''));
  }

  void _clearFilter() => _bloc.add(const CustomerListEvent.filterChanged(null));

  bool _loadMoreNearEnd(ScrollMetrics metrics) {
    // After a failure only the Retry button asks again.
    final isIdle = _bloc.state.nextPage == NextPageStatus.idle;
    if (metrics.axis == Axis.vertical && metrics.extentAfter < _loadMoreExtent && isIdle) {
      _bloc.add(const CustomerListEvent.nextPageRequested());
    }
    return false;
  }

  @override
  Widget build(BuildContext context) => MultiBlocListener(
    listeners: [
      BlocListener<CustomerListBloc, CustomerListState>(
        listenWhen: (previous, current) =>
            previous.filter != current.filter && current.query.isEmpty,
        listener: (_, _) => _searchController.clear(),
      ),
      BlocListener<CustomerListBloc, CustomerListState>(
        listenWhen: (previous, current) =>
            previous.query != current.query || previous.filter != current.filter,
        listener: (_, _) {
          if (_scrollController.hasClients) _scrollController.jumpTo(0);
        },
      ),
      BlocListener<CustomerListBloc, CustomerListState>(
        listenWhen: (previous, current) =>
            previous.failure != current.failure &&
            current.failure != null &&
            current.status == CustomerListStatus.ready,
        listener: (context, _) => ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Couldn’t refresh. Showing the last list.'))),
      ),
    ],
    child: BlocBuilder<CustomerListBloc, CustomerListState>(builder: _buildList),
  );

  Widget _buildList(BuildContext context, CustomerListState state) {
    final isWide = context.isTwoPane;
    final header = CustomerListHeader(
      topPadding: MediaQuery.paddingOf(context).top + (isWide ? 24 : 12),
      textScaler: MediaQuery.textScalerOf(context),
      isRounded: !isWide,
      countLabel: _countLabel(state),
      action: widget.headerAction,
      searchField: CustomerSearchField(
        controller: _searchController,
        isSearching: state.isSearching,
        onChanged: (text) => _bloc.add(CustomerListEvent.queryChanged(text)),
      ),
    );

    return NotificationListener<ScrollMetricsNotification>(
      // Also covers a window so tall that the first page doesn't fill it.
      onNotification: (notification) => _loadMoreNearEnd(notification.metrics),
      child: NotificationListener<ScrollUpdateNotification>(
        onNotification: (notification) => _loadMoreNearEnd(notification.metrics),
        child: RefreshIndicator(
          onRefresh: _refresh,
          edgeOffset: header.maxExtent,
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverPersistentHeader(pinned: true, delegate: header),
              ..._notices(state),
              ..._content(state),
              SliverToBoxAdapter(
                child: SizedBox(height: 16 + MediaQuery.paddingOf(context).bottom),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String? _countLabel(CustomerListState state) {
    if (state.status != CustomerListStatus.ready) return null;
    final matches = state.matches;
    if (matches == null) return '${state.total}';
    return state.total == 0 ? '${matches.length}' : '${matches.length} of ${state.total}';
  }

  List<Widget> _notices(CustomerListState state) {
    final isReady = state.status == CustomerListStatus.ready;
    return [
      if (state.savedAt case final savedAt? when isReady && state.matches == null)
        _box(OfflineBanner(savedAt: savedAt, onRetry: _reload)),
      if (state.filter case final filter?)
        _box(FilterChipButton(label: filter.label, onRemove: _clearFilter)),
      if (widget.banner case final banner? when isReady && state.isBrowsing) _box(banner),
    ];
  }

  List<Widget> _content(CustomerListState state) {
    switch (state.status) {
      case CustomerListStatus.loading:
        return [_box(const _SkeletonCards(count: 6, label: 'Loading customers'))];
      case CustomerListStatus.failure:
        final failure = state.failure!;
        return [
          _fill(
            MessageView(
              illustration: failure.illustration,
              title: failure.listTitle,
              message: failure.listMessage,
              actionLabel: 'Retry',
              onAction: _reload,
            ),
          ),
        ];
      case CustomerListStatus.ready when state.visible.isEmpty:
        return [_fill(_emptyMessage(state))];
      case CustomerListStatus.ready:
        return [_cards(state), _box(_footer(state))];
    }
  }

  Widget _emptyMessage(CustomerListState state) {
    if (state.query.isNotEmpty) {
      final query = state.query.characters;
      final shortQuery = query.length > 24 ? '${query.take(24)}…' : state.query;
      return MessageView(
        illustration: StateIllustrationKind.empty,
        title: 'No customers named “$shortQuery”',
        message: 'Check the spelling, or try just a first or last name.',
        actionLabel: 'Clear search',
        onAction: _clearSearch,
      );
    }
    final hasFilter = state.filter != null;
    return MessageView(
      illustration: StateIllustrationKind.empty,
      title: hasFilter ? 'No customers match this filter' : 'No customers yet',
      message: hasFilter
          ? 'Remove the filter to see everyone.'
          : 'New customers will show up here.',
      actionLabel: hasFilter ? 'Clear filter' : 'Refresh',
      onAction: hasFilter ? _clearFilter : _reload,
    );
  }

  Widget _cards(CustomerListState state) {
    final customers = state.visible;
    return SliverOpacity(
      opacity: state.isSearching ? 0.5 : 1,
      sliver: SliverPadding(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
        sliver: SliverList.separated(
          itemCount: customers.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (_, index) {
            final customer = customers[index];
            return CustomerCard(
              key: ValueKey(customer.id),
              customer: customer,
              highlight: state.isSearching ? '' : state.query,
              isSelected: customer.id == widget.selectedId,
              onTap: () => widget.onCustomerTap(customer.id),
            );
          },
        ),
      ),
    );
  }

  Widget _footer(CustomerListState state) => switch (state.nextPage) {
    NextPageStatus.loading => const _SkeletonCards(count: 3, label: 'Loading more customers'),
    NextPageStatus.failed => ListFooter(
      message: 'More customers didn’t load.',
      onRetry: () => _bloc.add(const CustomerListEvent.nextPageRequested()),
    ),
    NextPageStatus.idle when !state.hasMore && state.visibleTotal > 20 => ListFooter(
      message: 'All ${state.visibleTotal} customers loaded',
    ),
    NextPageStatus.idle => const SizedBox.shrink(),
  };

  Widget _box(Widget child) => SliverPadding(
    padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
    sliver: SliverToBoxAdapter(child: child),
  );

  Widget _fill(Widget child) => SliverFillRemaining(hasScrollBody: false, child: child);
}

class _SkeletonCards extends StatelessWidget {
  const _SkeletonCards({required this.count, required this.label});

  final int count;
  final String label;

  @override
  Widget build(BuildContext context) => AppSkeleton(
    label: label,
    child: Column(
      spacing: 10,
      children: [
        for (var i = 0; i < count; i++) const CustomerCard(customer: CustomerCard.placeholder),
      ],
    ),
  );
}
