import 'package:flutter/widgets.dart';

/// Converts an item into the text shown in the text field and, by default,
/// in the dropdown list.
typedef DropdownItemAsString<T> = String Function(T item);

/// Decides whether [item] matches the search [query].
///
/// [query] is the trimmed text the user typed. It is never empty: an empty
/// query matches every item without calling the filter.
typedef DropdownSearchFilter<T> = bool Function(T item, String query);

/// Loads the items that match [query], for example from a server.
typedef DropdownAsyncItems<T> = Future<List<T>> Function(String query);

/// Builds the widget for one [item] of the dropdown list.
///
/// [isHighlighted] is true while the item is highlighted with the keyboard
/// arrow keys. [isSelected] is true when the item is the one the field shows.
typedef DropdownItemBuilder<T> = Widget Function(
  BuildContext context,
  T item,
  bool isHighlighted,
  bool isSelected,
);

/// Builds the widget shown when no item matches [query].
typedef DropdownEmptyBuilder = Widget Function(
  BuildContext context,
  String query,
);

/// Builds the widget shown when [FlutterDropdownSearch.asyncItems] fails.
typedef DropdownErrorBuilder = Widget Function(
  BuildContext context,
  Object error,
);

/// Where the dropdown list opens relative to the text field.
enum DropdownOpenDirection {
  /// Opens below the field, or above it when there is more room above and
  /// the list does not fit below.
  auto,

  /// Always opens below the field.
  down,

  /// Always opens above the field.
  up,
}
