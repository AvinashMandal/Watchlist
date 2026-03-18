# 021 Trade — Watchlist Reorder (Flutter + BLoC)

This is a small assignment-style Flutter app implementing a **Trading Watchlist** UX similar to the provided screenshots:

- A **Watchlist** screen showing a list of stocks.
- An **Edit Watchlist** screen where stocks can be **dragged to reorder** and **deleted**.
- State management implemented using **Flutter BLoC** with **type-safe domain models**.

## What’s implemented

- **Drag to reorder** watchlist items on the edit screen (`ReorderableListView.builder`)
- **BLoC architecture**
  - Events for: load, reorder, delete, rename
  - States for: loading/ready + current list
- **Sample watchlist data** via an in-memory repository
- **Clean structure** (domain/data/presentation layers)
- **Responsive layout** for common phone sizes

## Project structure

```
lib/
  app/
    app.dart                         # App root, dependency wiring
  features/
    watchlist/
      data/
        repositories/
          in_memory_watchlist_repository.dart
      domain/
        entities/
          stock.dart                 # Stock model (Equatable)
        repositories/
          watchlist_repository.dart  # Repository contract
      presentation/
        bloc/
          watchlist_bloc.dart
          watchlist_event.dart
          watchlist_state.dart
        pages/
          watchlist_page.dart
          edit_watchlist_page.dart
        widgets/
          stock_tile.dart
main.dart                             # Entry point
```

## BLoC design

### Events
- `WatchlistStarted`: loads the initial in-memory list
- `WatchlistReordered(oldIndex, newIndex)`: reorders items using the canonical ReorderableListView index adjustment
- `WatchlistStockRemoved(stockId)`: removes an item by id
- `WatchlistRenamed(name)`: updates the current watchlist name

### State
`WatchlistState` holds:
- `status`: `initial | loading | ready`
- `watchlistName`: displayed name
- `stocks`: ordered list of `Stock`

## Running the project

### 1) Prerequisites
- Flutter SDK installed and on PATH
- Chrome installed (for web run) or Android setup for device run

### 2) Install deps

```bash
flutter pub get
```

### 3) Run

Web (Chrome):

```bash
flutter run -d chrome
```

Android (device/emulator):

```bash
flutter run
```

## How to use

- Open **Watchlist** screen
- Tap the **edit** icon to open **Edit Watchlist**
- Drag items using the **drag handle** to reorder
- Tap **delete** icon to remove an item
- Tap **Save Watchlist** to return

## Notes / trade-offs

- Data persistence is **in-memory** (per assignment requirement: sample data structure). Reorder/delete updates are managed by BLoC state.
- UI is intentionally kept close to the provided screenshots while still using standard Material components.

## Pushing to GitHub (public repo)

This machine needs **Git** installed to create commits, and optionally **GitHub CLI** (`gh`) to create a repo from terminal.

- Install Git: download “Git for Windows”, then reopen terminal so `git` works.
- Optional: install GitHub CLI to create/push repo easily.

After installing Git, you can run the commands in the “Push steps” section below (see next message in chat if you asked for it).
