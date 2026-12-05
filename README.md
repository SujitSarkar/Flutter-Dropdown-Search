# flutter_dropdown_search

A text field with a searchable dropdown list. Type to filter the list, pick an
item, or keep text that is not in the list at all.

| Light                          | Dark                           | Your own objects               | Dark                           |
|--------------------------------|--------------------------------|--------------------------------|--------------------------------|
| ![Open](ex_img/sc_1.png)       | ![Filtering](ex_img/sc_2.png)  | ![Objects](ex_img/sc_3.png)    | ![Objects, dark](ex_img/sc_4.png) |

## Features

- **Any item type**: strings, or your own objects with `itemAsString`.
- **Search as you type**, case-insensitive by default, or with your own `filter`.
- **Async items**: load results from a server with `asyncItems`, debounced,
  with loading, empty and error states. Late responses never overwrite newer ones.
- **Floats above the page** and opens upward when there is no room below or
  the keyboard is in the way.
- **Closes when it should**: on a pick, a tap outside, Escape, or focus loss.
- **Keyboard support**: arrow keys move through the list, Enter picks.
- **Forms**: `validator`, `onSaved` and `autovalidateMode`, like `TextFormField`.
- **Plain dropdown mode** with `searchable: false`.
- **Light and dark mode**: colors come from your `ColorScheme`, the field
  from your `InputDecorationTheme`, and it restyles itself the moment the
  theme mode changes.
- **App-wide theming**: style every dropdown at once, differently in light and
  dark mode, with `FlutterDropdownSearchTheme`.
- **Polished**: animated opening, check mark on the picked item, which is
  scrolled into view, hover and keyboard highlights.
- **Customizable**: full `InputDecoration`, item builder, colors, heights,
  elevation, radius, outline, clear button, your own `TextEditingController`
  and `FocusNode`.
- **Material and material_ui**: works in apps built on either library.

## Install

```bash
flutter pub add flutter_dropdown_search
```

Requires Flutter 3.47 or later.

## Which import?

Flutter 3.47 moved the Material widgets into
[`package:material_ui`](https://pub.dev/packages/material_ui), and apps made
with `flutter create` now use it. The two libraries do not mix, so this
package comes in two versions. Import the one that matches your app:

| Your app imports                     | Import                                                        |
|--------------------------------------|---------------------------------------------------------------|
| `package:material_ui/material_ui.dart` | `package:flutter_dropdown_search/material_ui.dart`           |
| `package:flutter/material.dart`        | `package:flutter_dropdown_search/flutter_dropdown_search.dart` |

Both have the same API. The examples below use the first.

## Usage

### A list of strings

```dart
import 'package:flutter_dropdown_search/material_ui.dart';

FlutterDropdownSearch<String>(
  items: const ['Albania', 'Algeria', 'Andorra', 'Angola'],
  hintText: 'Search a country',
  onSelected: (country) => print(country),
)
```

The user can still type a country that is not in the list. Read it from a
`TextEditingController` passed as `textController`, from `onChanged`, or from
`onSaved` in a `Form`.

### Your own objects

```dart
class User {
  const User(this.id, this.name, this.email);
  final int id;
  final String name;
  final String email;
}

FlutterDropdownSearch<User>(
  items: users,
  itemAsString: (user) => user.name,
  // Optional: search by name or email instead of by itemAsString.
  filter: (user, query) =>
      user.name.toLowerCase().contains(query.toLowerCase()) ||
      user.email.contains(query),
  // Optional: your own item widget.
  itemBuilder: (context, user, isHighlighted, isSelected) => ListTile(
    title: Text(user.name),
    subtitle: Text(user.email),
    trailing: isSelected ? const Icon(Icons.check) : null,
  ),
  onSelected: (user) => print(user.id),
)
```

### Items from a server

```dart
FlutterDropdownSearch<City>(
  asyncItems: (query) => api.searchCities(query), // Future<List<City>>
  itemAsString: (city) => city.name,
  debounceDuration: const Duration(milliseconds: 300), // the default
  minSearchLength: 2,
  noItemsFoundText: 'No city found',
  errorBuilder: (context, error) => const Text('Could not load cities'),
)
```

### In a form

```dart
Form(
  key: formKey,
  child: FlutterDropdownSearch<String>(
    items: countries,
    validator: (text) => text == null || text.isEmpty ? 'Pick a country' : null,
    onSaved: (text) => country = text,
  ),
)
```

### A plain dropdown

```dart
FlutterDropdownSearch<String>(
  items: const ['Small', 'Medium', 'Large'],
  initialItem: 'Medium',
  searchable: false,
  showClearButton: false,
  onSelected: (size) => print(size),
)
```

### Light and dark mode

Nothing to do: the dropdown takes its colors from your theme's `ColorScheme`
and its field from your `InputDecorationTheme`, so it follows `theme`,
`darkTheme` and `themeMode`, and restyles itself as soon as they change.

To style every dropdown of the app, add a `FlutterDropdownSearchTheme` to your
themes. Give light and dark different values, for example an outline instead
of a shadow on dark pages, where shadows barely show:

```dart
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: Colors.indigo,
    brightness: brightness,
  );
  final isDark = brightness == Brightness.dark;
  return ThemeData(
    colorScheme: scheme,
    inputDecorationTheme: const InputDecorationThemeData(
      filled: true,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide.none,
      ),
    ),
    extensions: [
      FlutterDropdownSearchTheme(
        dropdownElevation: isDark ? 0 : 6,
        dropdownBorderSide: isDark
            ? BorderSide(color: scheme.outlineVariant)
            : BorderSide.none,
        selectedItemColor: scheme.secondaryContainer,
      ),
    ],
  );
}

MaterialApp(
  theme: buildTheme(Brightness.light),
  darkTheme: buildTheme(Brightness.dark),
  themeMode: ThemeMode.system,
)
```

`FlutterDropdownSearchTheme` takes the same style values as the widget, plus a
default `decoration` for the field. A value given to a widget wins over the
theme, and the theme wins over the defaults.

### Styling one dropdown

```dart
FlutterDropdownSearch<String>(
  items: countries,
  decoration: const InputDecoration(
    labelText: 'Country',
    border: OutlineInputBorder(),
    prefixIcon: Icon(Icons.public),
  ),
  dropdownHeight: 300,          // maximum height of the list
  dropdownElevation: 8,
  dropdownBorderRadius: BorderRadius.circular(16),
  dropdownBorderSide: BorderSide.none,
  dropdownTextStyle: const TextStyle(fontSize: 16),
  selectedItemTextStyle: const TextStyle(fontWeight: FontWeight.bold),
  animationDuration: const Duration(milliseconds: 250),
  openDirection: DropdownOpenDirection.down,
)
```

## Parameters

| Parameter | Description |
|---|---|
| `items` | The items to pick from, filtered locally. |
| `asyncItems` | `Future<List<T>> Function(String query)` that loads matching items. Overrides `items`. |
| `itemAsString` | The text shown for an item. Defaults to `toString()`. |
| `filter` | `bool Function(T item, String query)`. Defaults to a case-insensitive "contains" on `itemAsString`. |
| `initialItem` | The item shown in the field at first. |
| `onSelected` | Called with the item the user picks. |
| `onChanged` | Called when the user changes the text, by typing or clearing. |
| `onCleared` | Called after the clear button clears the field. |
| `onSaved`, `validator`, `autovalidateMode` | As on `TextFormField`. |
| `textController`, `focusNode` | Your own controller and focus node. Created internally when null. |
| `enabled` | Whether the field can be used. |
| `searchable` | When false, the field is read-only and works as a plain dropdown. |
| `autofocus` | Whether the field takes focus when first built. |
| `openOnTap` | Whether the list opens when the field is tapped or focused. Default true. |
| `dismissOnTapOutside` | Whether a tap outside closes the list and unfocuses the field. Default true. |
| `unfocusOnSelect` | Whether picking an item unfocuses the field. Default false. |
| `decoration` | The field's `InputDecoration`. Defaults to the theme's, so your `InputDecorationTheme` applies. |
| `hintText`, `hintStyle`, `textFieldBorder`, `contentPadding` | Shortcuts that fill in what `decoration` leaves null. |
| `style` | The style of the field's text. |
| `suffixIcon` | The dropdown icon, which toggles the list. Default `Icons.arrow_drop_down`. |
| `showClearButton`, `clearIcon` | The clear button shown while the field has text. |
| `keyboardType`, `textInputAction`, `textCapitalization` | As on `TextField`. |
| `itemBuilder` | `Widget Function(BuildContext, T item, bool isHighlighted, bool isSelected)` for each item. |
| `itemPadding`, `dropdownTextStyle` | The padding and text style of default items. |
| `selectedItemTextStyle`, `selectedItemColor`, `showSelectedIcon` | How the picked item stands out: primary color, medium weight and a check mark by default. |
| `dropdownHeight` | The maximum height of the list. Default 280. |
| `dropdownBgColor`, `dropdownElevation`, `dropdownShadowColor`, `dropdownBorderRadius`, `dropdownBorderSide` | The look of the list. Defaults: `surfaceContainer`, 3, `shadow`, 12, a hairline in `outlineVariant`. |
| `dropdownOffset` | The gap between the field and the list. Default 4. |
| `highlightColor` | The background of the item highlighted with the keyboard. |
| `messageTextStyle` | The style of the loading, empty and error messages. |
| `animationDuration` | How long the list takes to open. Default 180 ms, none when the platform asks to reduce motion. |
| `openDirection` | `auto` (default), `down` or `up`. |
| `noItemsFoundText`, `emptyBuilder` | What the list shows when nothing matches. When both are null the list hides, which suits free-text fields. |
| `loadingBuilder`, `errorBuilder` | What the list shows while `asyncItems` loads, or when it throws. |
| `debounceDuration` | How long typing must pause before `asyncItems` runs. Default 300 ms. |
| `minSearchLength` | The shortest text `asyncItems` is called with. Default 0. |

## Keyboard

| Key | Action |
|---|---|
| Down arrow | Opens the list, then moves the highlight down |
| Up arrow | Moves the highlight up |
| Enter | Picks the highlighted item |
| Escape | Closes the list |

## Migrating from 0.0.x

- Flutter 3.47 or later is required. Pick the import that matches your app,
  see [Which import?](#which-import).
- The widget is generic. `FlutterDropdownSearch(items: ['a', 'b'])` still
  works, and `textController` and `items` are no longer required.
- The list floats above the page instead of pushing the content below it
  down, and `dropdownHeight` is now its maximum height rather than a fixed one.
- The field no longer validates itself with a built-in "Field can't empty"
  message. Pass a `validator` to keep that check.
- The default "Write here..." hint is gone: pass `hintText`.
- Colors follow your theme, dark mode included. Set `style`,
  `dropdownTextStyle` and `dropdownBgColor` to get the old grey look.
- The field follows your `InputDecorationTheme` instead of a fixed dense
  underline. Pass `decoration: InputDecoration(isDense: true)` for the old
  size.

## Example

The [example app](example/lib/main.dart) shows every feature above.

## License

[MIT](LICENSE)
