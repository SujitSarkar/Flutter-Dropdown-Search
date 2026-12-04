import 'dart:ui' show lerpDouble;

// This file serves apps built on package:flutter/material.dart, which Flutter
// 3.47 deprecated in favor of package:material_ui. The copy in
// lib/src/material_ui/ for apps built on package:material_ui is generated from
// this file: after editing it, run `dart run tool/generate_material_ui.dart`.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

/// App-wide styling of every [FlutterDropdownSearch] below a [Theme].
///
/// Add it to the `extensions` of your [ThemeData]. Give your light and dark
/// themes different values and the dropdowns follow the theme mode, blending
/// from one to the other when it changes:
///
/// ```dart
/// MaterialApp(
///   theme: ThemeData(
///     extensions: const [
///       FlutterDropdownSearchTheme(dropdownElevation: 6),
///     ],
///   ),
///   darkTheme: ThemeData(
///     brightness: Brightness.dark,
///     extensions: const [
///       FlutterDropdownSearchTheme(
///         dropdownElevation: 0,
///         dropdownBorderSide: BorderSide(color: Colors.white24),
///       ),
///     ],
///   ),
/// )
/// ```
///
/// A value given to the widget itself wins over the theme. A value left null
/// in both falls back to a default made from the theme's [ColorScheme] and
/// [TextTheme], so the dropdowns already suit light and dark mode without
/// this extension.
@immutable
class FlutterDropdownSearchTheme
    extends ThemeExtension<FlutterDropdownSearchTheme> {
  /// Creates the styling of dropdowns. Every value is optional.
  const FlutterDropdownSearchTheme({
    this.decoration,
    this.dropdownBgColor,
    this.dropdownElevation,
    this.dropdownShadowColor,
    this.dropdownBorderRadius,
    this.dropdownBorderSide,
    this.dropdownHeight,
    this.dropdownOffset,
    this.dropdownTextStyle,
    this.selectedItemTextStyle,
    this.selectedItemColor,
    this.highlightColor,
    this.itemPadding,
    this.messageTextStyle,
    this.animationDuration,
  });

  /// The decoration of the text field, used where the widget's own
  /// `decoration` is null. The app's [InputDecorationTheme] fills in the
  /// rest.
  final InputDecoration? decoration;

  /// The background color of the list. Defaults to
  /// [ColorScheme.surfaceContainer].
  final Color? dropdownBgColor;

  /// The elevation of the list. Defaults to 3.
  final double? dropdownElevation;

  /// The shadow color of the list. Defaults to [ColorScheme.shadow].
  final Color? dropdownShadowColor;

  /// The corner radius of the list. Defaults to 12.
  final BorderRadius? dropdownBorderRadius;

  /// The outline of the list. Defaults to a hairline in
  /// [ColorScheme.outlineVariant], which keeps the list apart from the page in
  /// dark mode, where shadows barely show. Use [BorderSide.none] to remove it.
  final BorderSide? dropdownBorderSide;

  /// The maximum height of the list. Defaults to 280.
  final double? dropdownHeight;

  /// The gap between the field and the list. Defaults to 4.
  final double? dropdownOffset;

  /// The style of item text. Defaults to [TextTheme.bodyLarge] in
  /// [ColorScheme.onSurface].
  final TextStyle? dropdownTextStyle;

  /// The style of the picked item's text, merged over [dropdownTextStyle].
  /// Defaults to [ColorScheme.primary] in a medium weight.
  final TextStyle? selectedItemTextStyle;

  /// The background of the picked item. Defaults to none.
  final Color? selectedItemColor;

  /// The background of the item highlighted with the keyboard. Defaults to
  /// [ColorScheme.onSurface] at 10% opacity.
  final Color? highlightColor;

  /// The padding of each default item. Defaults to 16 horizontally and 12
  /// vertically.
  final EdgeInsetsGeometry? itemPadding;

  /// The style of the loading, empty and error messages. Defaults to
  /// [TextTheme.bodyMedium] in [ColorScheme.onSurfaceVariant].
  final TextStyle? messageTextStyle;

  /// How long the list takes to open. It closes in two thirds of this.
  /// Defaults to 180 milliseconds, and to none when the platform asks to
  /// reduce motion.
  final Duration? animationDuration;

  /// The [FlutterDropdownSearchTheme] of the nearest [Theme], if it has one.
  static FlutterDropdownSearchTheme? of(BuildContext context) =>
      Theme.of(context).extension<FlutterDropdownSearchTheme>();

  @override
  FlutterDropdownSearchTheme copyWith({
    InputDecoration? decoration,
    Color? dropdownBgColor,
    double? dropdownElevation,
    Color? dropdownShadowColor,
    BorderRadius? dropdownBorderRadius,
    BorderSide? dropdownBorderSide,
    double? dropdownHeight,
    double? dropdownOffset,
    TextStyle? dropdownTextStyle,
    TextStyle? selectedItemTextStyle,
    Color? selectedItemColor,
    Color? highlightColor,
    EdgeInsetsGeometry? itemPadding,
    TextStyle? messageTextStyle,
    Duration? animationDuration,
  }) {
    return FlutterDropdownSearchTheme(
      decoration: decoration ?? this.decoration,
      dropdownBgColor: dropdownBgColor ?? this.dropdownBgColor,
      dropdownElevation: dropdownElevation ?? this.dropdownElevation,
      dropdownShadowColor: dropdownShadowColor ?? this.dropdownShadowColor,
      dropdownBorderRadius: dropdownBorderRadius ?? this.dropdownBorderRadius,
      dropdownBorderSide: dropdownBorderSide ?? this.dropdownBorderSide,
      dropdownHeight: dropdownHeight ?? this.dropdownHeight,
      dropdownOffset: dropdownOffset ?? this.dropdownOffset,
      dropdownTextStyle: dropdownTextStyle ?? this.dropdownTextStyle,
      selectedItemTextStyle:
          selectedItemTextStyle ?? this.selectedItemTextStyle,
      selectedItemColor: selectedItemColor ?? this.selectedItemColor,
      highlightColor: highlightColor ?? this.highlightColor,
      itemPadding: itemPadding ?? this.itemPadding,
      messageTextStyle: messageTextStyle ?? this.messageTextStyle,
      animationDuration: animationDuration ?? this.animationDuration,
    );
  }

  @override
  FlutterDropdownSearchTheme lerp(
    covariant FlutterDropdownSearchTheme? other,
    double t,
  ) {
    if (other == null) return this;
    BorderSide? lerpSide(BorderSide? a, BorderSide? b) {
      if (a == null || b == null) return t < 0.5 ? a : b;
      return BorderSide.lerp(a, b, t);
    }

    return FlutterDropdownSearchTheme(
      decoration: t < 0.5 ? decoration : other.decoration,
      dropdownBgColor: Color.lerp(dropdownBgColor, other.dropdownBgColor, t),
      dropdownElevation: lerpDouble(
        dropdownElevation,
        other.dropdownElevation,
        t,
      ),
      dropdownShadowColor: Color.lerp(
        dropdownShadowColor,
        other.dropdownShadowColor,
        t,
      ),
      dropdownBorderRadius: BorderRadius.lerp(
        dropdownBorderRadius,
        other.dropdownBorderRadius,
        t,
      ),
      dropdownBorderSide: lerpSide(
        dropdownBorderSide,
        other.dropdownBorderSide,
      ),
      dropdownHeight: lerpDouble(dropdownHeight, other.dropdownHeight, t),
      dropdownOffset: lerpDouble(dropdownOffset, other.dropdownOffset, t),
      dropdownTextStyle: TextStyle.lerp(
        dropdownTextStyle,
        other.dropdownTextStyle,
        t,
      ),
      selectedItemTextStyle: TextStyle.lerp(
        selectedItemTextStyle,
        other.selectedItemTextStyle,
        t,
      ),
      selectedItemColor: Color.lerp(
        selectedItemColor,
        other.selectedItemColor,
        t,
      ),
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t),
      itemPadding: EdgeInsetsGeometry.lerp(itemPadding, other.itemPadding, t),
      messageTextStyle: TextStyle.lerp(
        messageTextStyle,
        other.messageTextStyle,
        t,
      ),
      animationDuration: t < 0.5 ? animationDuration : other.animationDuration,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is FlutterDropdownSearchTheme &&
        other.decoration == decoration &&
        other.dropdownBgColor == dropdownBgColor &&
        other.dropdownElevation == dropdownElevation &&
        other.dropdownShadowColor == dropdownShadowColor &&
        other.dropdownBorderRadius == dropdownBorderRadius &&
        other.dropdownBorderSide == dropdownBorderSide &&
        other.dropdownHeight == dropdownHeight &&
        other.dropdownOffset == dropdownOffset &&
        other.dropdownTextStyle == dropdownTextStyle &&
        other.selectedItemTextStyle == selectedItemTextStyle &&
        other.selectedItemColor == selectedItemColor &&
        other.highlightColor == highlightColor &&
        other.itemPadding == itemPadding &&
        other.messageTextStyle == messageTextStyle &&
        other.animationDuration == animationDuration;
  }

  @override
  int get hashCode => Object.hash(
    decoration,
    dropdownBgColor,
    dropdownElevation,
    dropdownShadowColor,
    dropdownBorderRadius,
    dropdownBorderSide,
    dropdownHeight,
    dropdownOffset,
    dropdownTextStyle,
    selectedItemTextStyle,
    selectedItemColor,
    highlightColor,
    itemPadding,
    messageTextStyle,
    animationDuration,
  );
}
