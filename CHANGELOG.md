## 1.0.0

A rewrite for Flutter 3.47 and later. See "Migrating from 0.0.x" in the README.

### New

- Items can be any type: `FlutterDropdownSearch<T>` with `itemAsString`
  ([#1](https://github.com/SujitSarkar/Flutter-Dropdown-Search/issues/1)).
- Tapping outside the field and the list closes the list
  ([#2](https://github.com/SujitSarkar/Flutter-Dropdown-Search/issues/2)).
  Turn it off with `dismissOnTapOutside: false`.
- `focusNode`, contributed by Vikas Mohan (vikasmohan202)
  ([#3](https://github.com/SujitSarkar/Flutter-Dropdown-Search/pull/3)).
- Support for apps built on `package:material_ui`, through
  `package:flutter_dropdown_search/material_ui.dart`.
- `asyncItems` loads items, debounced by `debounceDuration`, with
  `minSearchLength`, `loadingBuilder` and `errorBuilder`.
- `filter`, `itemBuilder`, `emptyBuilder` and `noItemsFoundText`.
- `onSelected`, `onChanged`, `onCleared`, `onSaved`, `validator` and
  `autovalidateMode`.
- `initialItem`, `enabled`, `searchable`, `autofocus`, `openOnTap` and
  `unfocusOnSelect`.
- `decoration`, `showClearButton`, `clearIcon`, `keyboardType`,
  `textInputAction` and `textCapitalization`.
- `dropdownElevation`, `dropdownBorderRadius`, `dropdownOffset`,
  `itemPadding`, `highlightColor` and `openDirection`.
- Keyboard support: the arrow keys move through the list, Enter picks, Escape
  closes.
- Light and dark mode: colors come from the theme's `ColorScheme` and the field
  from its `InputDecorationTheme`, so the dropdown restyles itself when the
  theme mode changes.
- `FlutterDropdownSearchTheme`, a theme extension that styles every dropdown
  of an app, with different values for light and dark themes.
- `selectedItemTextStyle`, `selectedItemColor`, `showSelectedIcon`,
  `dropdownShadowColor`, `dropdownBorderSide`, `messageTextStyle` and
  `animationDuration`.
- The list fades and scales in, the dropdown icon turns over while it is open,
  and the picked item is marked with a check and scrolled into view.

### Changed

- Requires Flutter 3.47 and Dart 3.13 or later.
- The list floats above the page in an overlay, opens upward when there is
  no room below, and stays clear of the on-screen keyboard.
- `dropdownHeight` is the maximum height of the list, which shrinks to fit
  fewer items.
- `textController` and `items` are optional.
- The dropdown icon opens and closes the list.
- Colors follow the app's theme, and the field follows its
  `InputDecorationTheme` instead of a fixed dense underline.

### Removed

- The built-in "Field can't empty" validator: pass `validator`.
- The default "Write here..." hint: pass `hintText`.

## 0.0.4

Increase performance.

## 0.0.3

Code optimized.

## 0.0.2

Fixed some bugs and improved efficiency.

## 0.0.1

By this package you can search an item from the dropdown item list.
And also can get the input from TextField that not present in the dropdown items.
