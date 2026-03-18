import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/watchlist_bloc.dart';
import '../widgets/stock_tile.dart';

class EditWatchlistPage extends StatelessWidget {
  const EditWatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        title: BlocBuilder<WatchlistBloc, WatchlistState>(
          builder: (context, state) {
            return Text('Edit ${state.watchlistName}');
          },
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: BlocBuilder<WatchlistBloc, WatchlistState>(
                builder: (context, state) {
                  return _WatchlistNameField(
                    name: state.watchlistName,
                    onRename: (name) => context.read<WatchlistBloc>().add(WatchlistRenamed(name: name)),
                  );
                },
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<WatchlistBloc, WatchlistState>(
                builder: (context, state) {
                  return ReorderableListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: state.stocks.length,
                    onReorder: (oldIndex, newIndex) {
                      context.read<WatchlistBloc>().add(
                            WatchlistReordered(oldIndex: oldIndex, newIndex: newIndex),
                          );
                    },
                    itemBuilder: (context, index) {
                      final stock = state.stocks[index];
                      return Column(
                        key: ValueKey(stock.id),
                        children: [
                          StockTile(
                            stock: stock,
                            leading: ReorderableDragStartListener(
                              index: index,
                              child: Icon(
                                Icons.drag_handle,
                                color: Theme.of(context).colorScheme.onSurfaceVariant,
                              ),
                            ),
                            trailing: IconButton(
                              tooltip: 'Remove',
                              onPressed: () => context
                                  .read<WatchlistBloc>()
                                  .add(WatchlistStockRemoved(stockId: stock.id)),
                              icon: const Icon(Icons.delete_outline),
                            ),
                          ),
                          Divider(
                            height: 1,
                            color: Theme.of(context).colorScheme.outlineVariant.withValues(alpha: 0.6),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Edit other watchlists'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Save Watchlist'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WatchlistNameField extends StatelessWidget {
  const _WatchlistNameField({required this.name, required this.onRename});

  final String name;
  final ValueChanged<String> onRename;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: theme.colorScheme.surfaceContainerHighest,
      ),
      child: ListTile(
        title: Text(
          name,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        trailing: IconButton(
          tooltip: 'Rename',
          icon: const Icon(Icons.edit_outlined),
          onPressed: () async {
            final controller = TextEditingController(text: name);
            final next = await showDialog<String>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Rename watchlist'),
                content: TextField(
                  controller: controller,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (v) => Navigator.of(context).pop(v),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.of(context).pop(controller.text),
                    child: const Text('Save'),
                  ),
                ],
              ),
            );
            if (next != null) onRename(next);
          },
        ),
      ),
    );
  }
}

