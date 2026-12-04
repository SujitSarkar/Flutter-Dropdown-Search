import 'dart:async';
import 'dart:math' as math;

// This file serves apps built on package:flutter/material.dart, which Flutter
// 3.47 deprecated in favor of package:material_ui. The copy in
// lib/src/material_ui/ for apps built on package:material_ui is generated from
// this file: after editing it, run `dart run tool/generate_material_ui.dart`.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'flutter_dropdown_search_theme.dart';
import 'types.dart';

/// A text field with a searchable dropdown list of items.
///
/// The user can pick an item from the list, type to filter it, or type text
/// that is not in the list at all. Items can be any type: give [itemAsString]
/// to say how an item is shown, otherwise `toString()` is used.
///
/// Items come either from [items], filtered locally as the user types, or
/// from [asyncItems], called with the typed text (debounced) to load them.
///
/// The list floats above the rest of the page in an [Overlay] (a
/// [MaterialApp] provides one) and closes when an item is picked, when the
/// user taps outside it, when Escape is pressed or when the field loses
/// focus. With a hardware keyboard, the arrow keys move through the list and
/// Enter picks the highlighted item.
///
/// It takes its colors and text styles from the app's [Theme], so it follows
/// light and dark mode, and its field follows the app's
/// [InputDecorationTheme]. To style every dropdown of the app at once, and
/// differently in light and dark mode, add a [FlutterDropdownSearchTheme] to
/// the theme. The style parameters of this widget win over both.
///
/// ```dart
/// FlutterDropdownSearch<String>(
///   items: const ['Apple', 'Banana', 'Cherry'],
///   hintText: 'Pick a fruit',
///   onSelected: (fruit) => debugPrint(fruit),
/// )
/// ```
class FlutterDropdownSearch<T> extends StatefulWidget {
  /// Creates a text field with a searchable dropdown list.
  const FlutterDropdownSearch({
    super.key,
    this.items,
    this.asyncItems,
    this.textController,
    this.focusNode,
    this.initialItem,
    this.itemAsString,
    this.filter,
    this.onSelected,
    this.onChanged,
    this.onCleared,
    this.onSaved,
    this.validator,
    this.autovalidateMode,
    this.enabled = true,
    this.searchable = true,
    this.autofocus = false,
    this.openOnTap = true,
    this.dismissOnTapOutside = true,
    this.unfocusOnSelect = false,
    this.decoration,
    this.hintText,
    this.hintStyle,
    this.style,
    this.textFieldBorder,
    this.contentPadding,
    this.suffixIcon,
    this.showClearButton = true,
    this.clearIcon,
    this.keyboardType,
    this.textInputAction,
    this.textCapitalization = TextCapitalization.none,
    this.itemBuilder,
    this.dropdownTextStyle,
    this.selectedItemTextStyle,
    this.selectedItemColor,
    this.showSelectedIcon = true,
    this.dropdownBgColor,
    this.dropdownHeight,
    this.dropdownElevation,
    this.dropdownShadowColor,
    this.dropdownBorderRadius,
    this.dropdownBorderSide,
    this.dropdownOffset,
    this.itemPadding,
    this.highlightColor,
    this.messageTextStyle,
    this.animationDuration,
    this.openDirection = DropdownOpenDirection.auto,
    this.emptyBuilder,
    this.noItemsFoundText,
    this.loadingBuilder,
    this.errorBuilder,
    this.debounceDuration = const Duration(milliseconds: 300),
    this.minSearchLength = 0,
  }) : assert(dropdownOffset == null || dropdownOffset >= 0),
       assert(minSearchLength >= 0);

  /// The items to pick from, filtered locally as the user types.
  ///
  /// Ignored when [asyncItems] is given.
  final List<T>? items;

  /// Loads the items that match the typed text, for example from a server.
  ///
  /// Called with the trimmed text when the dropdown opens and, after
  /// [debounceDuration], whenever the user types. A response that arrives
  /// after a newer request was made is dropped. While it loads,
  /// [loadingBuilder] is shown; if it throws, [errorBuilder] is.
  final DropdownAsyncItems<T>? asyncItems;

  /// Controls the text of the field. Created internally when null.
  final TextEditingController? textController;

  /// The focus node of the text field. Created internally when null.
  final FocusNode? focusNode;

  /// The item shown in the field when it is first built, if the field is
  /// empty.
  final T? initialItem;

  /// The text shown for an item in the field and in the list.
  ///
  /// Defaults to `item.toString()`.
  final DropdownItemAsString<T>? itemAsString;

  /// Decides whether an item matches the typed text.
  ///
  /// Defaults to a case-insensitive "contains" match on [itemAsString].
  /// Not used with [asyncItems], which does its own filtering.
  final DropdownSearchFilter<T>? filter;

  /// Called when the user picks an item from the list.
  final ValueChanged<T>? onSelected;

  /// Called when the user changes the text, by typing or with the clear
  /// button. Not called when an item is picked: use [onSelected] for that.
  final ValueChanged<String>? onChanged;

  /// Called after the clear button clears the field.
  final VoidCallback? onCleared;

  /// Called with the field's text when the enclosing [Form] is saved.
  final FormFieldSetter<String>? onSaved;

  /// Validates the field's text when it is inside a [Form].
  final FormFieldValidator<String>? validator;

  /// When the field validates itself. See [TextFormField.autovalidateMode].
  final AutovalidateMode? autovalidateMode;

  /// Whether the field can be used. A disabled field never opens the list.
  final bool enabled;

  /// Whether the user can type in the field to search.
  ///
  /// When false the field is read-only and works as a plain dropdown: tapping
  /// it opens the whole list.
  final bool searchable;

  /// Whether the field takes focus when it is first built.
  final bool autofocus;

  /// Whether the list opens when the field is tapped or gains focus.
  ///
  /// When false it opens when the user types, presses the down arrow key or
  /// taps the dropdown icon.
  final bool openOnTap;

  /// Whether tapping outside the field and the list closes the list and
  /// takes focus away from the field.
  final bool dismissOnTapOutside;

  /// Whether the field loses focus, closing the keyboard, after an item is
  /// picked.
  final bool unfocusOnSelect;

  /// The decoration of the text field.
  ///
  /// Defaults to [FlutterDropdownSearchTheme.decoration], then to an empty
  /// decoration, so the app's [InputDecorationTheme] decides the look. Either
  /// way [hintText], [hintStyle], [textFieldBorder] and [contentPadding] fill
  /// in what the decoration leaves null. When the decoration has a
  /// `suffixIcon`, it replaces the clear button and dropdown icon.
  final InputDecoration? decoration;

  /// The hint shown in the empty field.
  final String? hintText;

  /// The style of [hintText].
  final TextStyle? hintStyle;

  /// The style of the text in the field.
  final TextStyle? style;

  /// The border of the text field.
  final InputBorder? textFieldBorder;

  /// The padding inside the text field.
  final EdgeInsetsGeometry? contentPadding;

  /// The dropdown icon at the end of the field, which turns over while the
  /// list is open. Tapping it opens or closes the list. Defaults to
  /// [Icons.arrow_drop_down].
  final IconData? suffixIcon;

  /// Whether a clear button is shown while the field has text.
  final bool showClearButton;

  /// The icon of the clear button. Defaults to [Icons.clear].
  final IconData? clearIcon;

  /// The type of keyboard to use for the field.
  final TextInputType? keyboardType;

  /// The action button of the on-screen keyboard.
  final TextInputAction? textInputAction;

  /// How the on-screen keyboard capitalizes text.
  final TextCapitalization textCapitalization;

  /// Builds each item of the list. Defaults to the text of [itemAsString],
  /// with a check mark on the picked item.
  final DropdownItemBuilder<T>? itemBuilder;

  /// The style of the default item text.
  ///
  /// This and the other style parameters below default to the matching value
  /// of [FlutterDropdownSearchTheme], then to a value made from the app's
  /// [ColorScheme] and [TextTheme], described there.
  final TextStyle? dropdownTextStyle;

  /// The style of the picked item's text, merged over [dropdownTextStyle].
  final TextStyle? selectedItemTextStyle;

  /// The background of the picked item.
  final Color? selectedItemColor;

  /// Whether the default item builder puts a check mark on the picked item.
  final bool showSelectedIcon;

  /// The background color of the list.
  final Color? dropdownBgColor;

  /// The maximum height of the list, in logical pixels. The list is shorter
  /// when its items need less room, or when the screen has less room.
  final double? dropdownHeight;

  /// The elevation of the list.
  final double? dropdownElevation;

  /// The shadow color of the list.
  final Color? dropdownShadowColor;

  /// The corner radius of the list.
  final BorderRadius? dropdownBorderRadius;

  /// The outline of the list. Use [BorderSide.none] to remove it.
  final BorderSide? dropdownBorderSide;

  /// The gap between the field and the list, in logical pixels.
  final double? dropdownOffset;

  /// The padding of each default item.
  final EdgeInsetsGeometry? itemPadding;

  /// The background color of the item highlighted with the keyboard.
  final Color? highlightColor;

  /// The style of the loading, empty and error messages.
  final TextStyle? messageTextStyle;

  /// How long the list takes to open. It closes in two thirds of this.
  /// Use [Duration.zero] to turn the animation off.
  final Duration? animationDuration;

  /// Where the list opens relative to the field.
  final DropdownOpenDirection openDirection;

  /// Builds what the list shows when no item matches.
  ///
  /// When this and [noItemsFoundText] are both null, the list stays hidden
  /// while nothing matches, which suits fields that accept free text.
  final DropdownEmptyBuilder? emptyBuilder;

  /// The text the list shows when no item matches, when [emptyBuilder] is
  /// null.
  final String? noItemsFoundText;

  /// Builds what the list shows while [asyncItems] loads. Defaults to a
  /// small progress indicator.
  final WidgetBuilder? loadingBuilder;

  /// Builds what the list shows when [asyncItems] throws. Defaults to a short
  /// error message.
  final DropdownErrorBuilder? errorBuilder;

  /// How long typing must pause before [asyncItems] is called.
  final Duration debounceDuration;

  /// The shortest typed text, in characters, that [asyncItems] is called
  /// with. Shorter text shows no items.
  final int minSearchLength;

  @override
  State<FlutterDropdownSearch<T>> createState() =>
      _FlutterDropdownSearchState<T>();
}

/// The look of the list, resolved from the widget, the
/// [FlutterDropdownSearchTheme] and the app's theme, in that order.
class _DropdownStyle {
  factory _DropdownStyle.of(
    BuildContext context,
    FlutterDropdownSearch<Object?> w,
  ) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final text = theme.textTheme;
    final custom = FlutterDropdownSearchTheme.of(context);
    final itemText = (text.bodyLarge ?? const TextStyle(fontSize: 16))
        .copyWith(color: scheme.onSurface)
        .merge(custom?.dropdownTextStyle)
        .merge(w.dropdownTextStyle);
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final duration =
        w.animationDuration ??
        custom?.animationDuration ??
        (reduceMotion ? Duration.zero : const Duration(milliseconds: 180));
    return _DropdownStyle._(
      color:
          w.dropdownBgColor ??
          custom?.dropdownBgColor ??
          scheme.surfaceContainer,
      elevation: w.dropdownElevation ?? custom?.dropdownElevation ?? 3,
      shadowColor:
          w.dropdownShadowColor ?? custom?.dropdownShadowColor ?? scheme.shadow,
      borderRadius:
          w.dropdownBorderRadius ??
          custom?.dropdownBorderRadius ??
          const BorderRadius.all(Radius.circular(12)),
      borderSide:
          w.dropdownBorderSide ??
          custom?.dropdownBorderSide ??
          BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.6)),
      maxHeight: w.dropdownHeight ?? custom?.dropdownHeight ?? 280,
      offset: w.dropdownOffset ?? custom?.dropdownOffset ?? 4,
      itemText: itemText,
      selectedText: itemText
          .merge(TextStyle(color: scheme.primary, fontWeight: FontWeight.w600))
          .merge(custom?.selectedItemTextStyle)
          .merge(w.selectedItemTextStyle),
      selectedColor: w.selectedItemColor ?? custom?.selectedItemColor,
      highlightColor:
          w.highlightColor ??
          custom?.highlightColor ??
          scheme.onSurface.withValues(alpha: 0.10),
      hoverColor: scheme.onSurface.withValues(alpha: 0.08),
      itemPadding:
          w.itemPadding ??
          custom?.itemPadding ??
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      messageText: (text.bodyMedium ?? const TextStyle(fontSize: 14))
          .copyWith(color: scheme.onSurfaceVariant)
          .merge(custom?.messageTextStyle)
          .merge(w.messageTextStyle),
      iconColor: scheme.onSurfaceVariant,
      errorColor: scheme.error,
      duration: duration,
    );
  }

  const _DropdownStyle._({
    required this.color,
    required this.elevation,
    required this.shadowColor,
    required this.borderRadius,
    required this.borderSide,
    required this.maxHeight,
    required this.offset,
    required this.itemText,
    required this.selectedText,
    required this.selectedColor,
    required this.highlightColor,
    required this.hoverColor,
    required this.itemPadding,
    required this.messageText,
    required this.iconColor,
    required this.errorColor,
    required this.duration,
  });

  final Color color;
  final double elevation;
  final Color shadowColor;
  final BorderRadius borderRadius;
  final BorderSide borderSide;
  final double maxHeight;
  final double offset;
  final TextStyle itemText;
  final TextStyle selectedText;
  final Color? selectedColor;
  final Color highlightColor;
  final Color hoverColor;
  final EdgeInsetsGeometry itemPadding;
  final TextStyle messageText;
  final Color iconColor;
  final Color errorColor;
  final Duration duration;
}

class _FlutterDropdownSearchState<T> extends State<FlutterDropdownSearch<T>>
    with WidgetsBindingObserver, SingleTickerProviderStateMixin {
  static const double _screenMargin = 8;

  final OverlayPortalController _overlayController = OverlayPortalController();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _selectedItemKey = GlobalKey();
  late final AnimationController _animation = AnimationController(vsync: this)
    ..addStatusListener(_onAnimationStatus);
  late final CurvedAnimation _curve = CurvedAnimation(
    parent: _animation,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  TextEditingController? _internalController;
  FocusNode? _internalFocusNode;

  /// Whether the list is open, or opening. The overlay stays shown a little
  /// longer than this, while the list fades out.
  bool _isOpen = false;
  List<T> _options = const [];
  String _query = '';
  bool _loading = false;
  Object? _error;
  int _highlighted = -1;
  Timer? _debounce;
  int _requestId = 0;
  String? _lastFetchedQuery;

  /// The text of the last picked item, while the field still shows it.
  String? _selectedText;

  TextEditingController get _controller =>
      widget.textController ??
      (_internalController ??= TextEditingController());

  FocusNode get _focusNode =>
      widget.focusNode ?? (_internalFocusNode ??= FocusNode());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _focusNode.addListener(_onFocusChange);
    final initialItem = widget.initialItem;
    if (initialItem != null && _controller.text.isEmpty) {
      _selectedText = _display(initialItem);
      _controller.text = _selectedText!;
    }
  }

  @override
  void didUpdateWidget(FlutterDropdownSearch<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.focusNode != widget.focusNode) {
      (oldWidget.focusNode ?? _internalFocusNode)?.removeListener(
        _onFocusChange,
      );
      if (widget.focusNode != null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      _focusNode.addListener(_onFocusChange);
    }
    if (oldWidget.textController != widget.textController &&
        widget.textController != null) {
      _internalController?.dispose();
      _internalController = null;
    }
    if (!widget.enabled) {
      _close();
    } else if (_isOpen &&
        widget.asyncItems == null &&
        !identical(oldWidget.items, widget.items)) {
      _search(_query, immediate: true);
    }
  }

  @override
  void didChangeMetrics() {
    // The keyboard opened, closed or the window resized: place the list
    // again, as its room on screen changed.
    if (_overlayController.isShowing) setState(() {});
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _debounce?.cancel();
    _focusNode.removeListener(_onFocusChange);
    _internalFocusNode?.dispose();
    _internalController?.dispose();
    _scrollController.dispose();
    _curve.dispose();
    _animation.dispose();
    super.dispose();
  }

  String _display(T item) => widget.itemAsString?.call(item) ?? item.toString();

  bool _isSelected(T item) {
    final text = _controller.text;
    return text.isNotEmpty && _display(item) == text;
  }

  // ---------------------------------------------------------------------------
  // Opening, closing and searching.

  void _onFocusChange() {
    if (_focusNode.hasFocus) {
      if (widget.openOnTap) _open();
    } else {
      _close();
    }
  }

  void _onAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.dismissed && !_isOpen) {
      _overlayController.hide();
    }
  }

  bool _isSelectionText(String text) {
    if (text.isEmpty) return false;
    if (text == _selectedText) return true;
    return widget.asyncItems == null &&
        (widget.items ?? const []).any((item) => _display(item) == text);
  }

  void _show() {
    final duration = _DropdownStyle.of(context, widget).duration;
    _animation
      ..duration = duration
      ..reverseDuration = duration * 2 ~/ 3;
    setState(() => _isOpen = true);
    _overlayController.show();
    _animation.forward();
  }

  void _open() {
    if (!widget.enabled || !mounted || _isOpen) return;
    final text = _controller.text;
    // Showing a picked item: list everything rather than just that item.
    final query = !widget.searchable || _isSelectionText(text) ? '' : text;
    _search(query, immediate: true);
    _show();
    _scrollToSelected();
  }

  void _close() {
    _debounce?.cancel();
    if (!_isOpen) return;
    setState(() => _isOpen = false);
    _animation.reverse();
  }

  void _toggle() {
    if (_isOpen) {
      _close();
    } else {
      if (!_focusNode.hasFocus) _focusNode.requestFocus();
      _open();
    }
  }

  List<T> _filter(String query) {
    final items = widget.items ?? const [];
    if (query.isEmpty) return List<T>.of(items);
    final filter = widget.filter;
    if (filter != null) {
      return items.where((item) => filter(item, query)).toList();
    }
    final needle = query.toLowerCase();
    return items
        .where((item) => _display(item).toLowerCase().contains(needle))
        .toList();
  }

  void _search(String rawQuery, {bool immediate = false}) {
    _debounce?.cancel();
    final query = rawQuery.trim();
    _query = query;
    _highlighted = -1;

    if (widget.asyncItems == null) {
      setState(() {
        _options = _filter(query);
        _loading = false;
        _error = null;
      });
      return;
    }

    if (query.length < widget.minSearchLength) {
      _requestId++;
      _lastFetchedQuery = null;
      setState(() {
        _options = const [];
        _loading = false;
        _error = null;
      });
      return;
    }

    if (immediate && query == _lastFetchedQuery && _error == null) {
      // Reopening with the same text: the last result is still good.
      setState(() {});
      return;
    }

    setState(() {
      _loading = true;
      _error = null;
    });
    if (immediate || widget.debounceDuration == Duration.zero) {
      _fetch(query);
    } else {
      _debounce = Timer(widget.debounceDuration, () => _fetch(query));
    }
  }

  Future<void> _fetch(String query) async {
    final requestId = ++_requestId;
    try {
      final result = await widget.asyncItems!(query);
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _options = result;
        _loading = false;
        _lastFetchedQuery = query;
      });
      _scrollToSelected();
    } catch (error) {
      if (!mounted || requestId != _requestId) return;
      setState(() {
        _options = const [];
        _loading = false;
        _error = error;
        _lastFetchedQuery = null;
      });
    }
  }

  /// Scrolls the list so the picked item shows, once the list is laid out.
  void _scrollToSelected() {
    final index = _options.indexWhere(_isSelected);
    if (index <= 0) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      final itemContext = _selectedItemKey.currentContext;
      if (itemContext == null) {
        // Not built yet, as it is far down: jump close to it first, guessing
        // from the average item height, then let it scroll itself into view.
        final position = _scrollController.position;
        final total = position.maxScrollExtent + position.viewportDimension;
        final estimate = total * index / _options.length;
        _scrollController.jumpTo(
          (estimate - position.viewportDimension / 2).clamp(
            position.minScrollExtent,
            position.maxScrollExtent,
          ),
        );
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final retry = _selectedItemKey.currentContext;
          if (retry != null && retry.mounted) {
            Scrollable.ensureVisible(retry, alignment: 0.5);
          }
        });
      } else {
        Scrollable.ensureVisible(itemContext, alignment: 0.5);
      }
    });
  }

  void _select(T item) {
    final text = _display(item);
    _selectedText = text;
    _controller.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _close();
    if (widget.unfocusOnSelect) _focusNode.unfocus();
    widget.onSelected?.call(item);
  }

  void _clear() {
    _controller.clear();
    _selectedText = null;
    widget.onChanged?.call('');
    widget.onCleared?.call();
    if (_isOpen) _search('', immediate: true);
  }

  void _onTextChanged(String text) {
    _selectedText = null;
    if (!_isOpen) {
      if (!widget.enabled) return;
      _show();
    }
    _search(text);
    widget.onChanged?.call(text);
  }

  void _onSubmitted(String _) {
    if (_isOpen && _highlighted >= 0 && _highlighted < _options.length) {
      _select(_options[_highlighted]);
    }
  }

  // ---------------------------------------------------------------------------
  // Keyboard.

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent && event is! KeyRepeatEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (!_isOpen) {
      if (key == LogicalKeyboardKey.arrowDown && widget.enabled) {
        _open();
        return KeyEventResult.handled;
      }
      return KeyEventResult.ignored;
    }
    if (key == LogicalKeyboardKey.arrowDown) {
      _moveHighlight(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowUp) {
      _moveHighlight(-1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      _close();
      return KeyEventResult.handled;
    }
    if ((key == LogicalKeyboardKey.enter ||
            key == LogicalKeyboardKey.numpadEnter) &&
        _highlighted >= 0 &&
        _highlighted < _options.length) {
      _select(_options[_highlighted]);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _moveHighlight(int step) {
    if (_loading || _options.isEmpty) return;
    final count = _options.length;
    // Start from the picked item, if the list shows it.
    final from = _highlighted >= 0
        ? _highlighted
        : _options.indexWhere(_isSelected);
    final next = from < 0 ? (step > 0 ? 0 : count - 1) : (from + step) % count;
    setState(() => _highlighted = next);
    // The first and last items may not be built yet: jump to them directly.
    // The others are found by the highlighted item itself, see _buildItem.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      final position = _scrollController.position;
      if (next == 0) {
        _scrollController.jumpTo(position.minScrollExtent);
      } else if (next == count - 1) {
        _scrollController.jumpTo(position.maxScrollExtent);
      }
    });
  }

  // ---------------------------------------------------------------------------
  // Building.

  @override
  Widget build(BuildContext context) {
    return OverlayPortal.overlayChildLayoutBuilder(
      controller: _overlayController,
      overlayChildBuilder: _buildOverlay,
      child: Material(
        // Gives the text field and its icon buttons a Material ancestor from
        // their own library, whichever library the app's Scaffold comes from.
        type: MaterialType.transparency,
        child: _buildField(context),
      ),
    );
  }

  Widget _buildField(BuildContext context) {
    return Focus(
      canRequestFocus: false,
      skipTraversal: true,
      onKeyEvent: _onKeyEvent,
      child: TextFormField(
        controller: _controller,
        focusNode: _focusNode,
        enabled: widget.enabled,
        readOnly: !widget.searchable,
        autofocus: widget.autofocus,
        style: widget.style,
        keyboardType: widget.keyboardType,
        textInputAction: widget.textInputAction,
        textCapitalization: widget.textCapitalization,
        validator: widget.validator,
        autovalidateMode: widget.autovalidateMode,
        onSaved: widget.onSaved,
        onChanged: _onTextChanged,
        onFieldSubmitted: _onSubmitted,
        onTap: () {
          if (widget.openOnTap) _open();
        },
        onTapOutside: widget.dismissOnTapOutside
            ? (_) {
                _close();
                _focusNode.unfocus();
              }
            : null,
        decoration: _buildDecoration(context),
      ),
    );
  }

  InputDecoration _buildDecoration(BuildContext context) {
    final base =
        widget.decoration ??
        FlutterDropdownSearchTheme.of(context)?.decoration ??
        const InputDecoration();
    return base.copyWith(
      hintText: base.hintText ?? widget.hintText,
      hintStyle: base.hintStyle ?? widget.hintStyle,
      border: base.border ?? widget.textFieldBorder,
      contentPadding: base.contentPadding ?? widget.contentPadding,
      suffixIcon: base.suffixIcon ?? _buildSuffix(),
    );
  }

  Widget _buildSuffix() {
    final localizations = MaterialLocalizations.of(context);
    final duration = _DropdownStyle.of(context, widget).duration;
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        final showClear =
            widget.showClearButton &&
            widget.enabled &&
            _controller.text.isNotEmpty;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (showClear)
              IconButton(
                icon: Icon(widget.clearIcon ?? Icons.clear, size: 20),
                tooltip: localizations.deleteButtonTooltip,
                visualDensity: VisualDensity.compact,
                onPressed: _clear,
              ),
            IconButton(
              icon: AnimatedRotation(
                turns: _isOpen ? 0.5 : 0,
                duration: duration,
                curve: Curves.easeOutCubic,
                child: Icon(widget.suffixIcon ?? Icons.arrow_drop_down),
              ),
              tooltip: _isOpen
                  ? localizations.closeButtonTooltip
                  : localizations.showMenuTooltip,
              visualDensity: VisualDensity.compact,
              onPressed: widget.enabled ? _toggle : null,
            ),
            const SizedBox(width: 4),
          ],
        );
      },
    );
  }

  Widget _buildOverlay(BuildContext context, OverlayChildLayoutInfo info) {
    final style = _DropdownStyle.of(context, widget);
    final field = MatrixUtils.transformRect(
      info.childPaintTransform,
      Offset.zero & info.childSize,
    );
    final overlaySize = info.overlaySize;

    // The overlay usually fills the window, keyboard included, so measure the
    // room against the window's own insets rather than the nearest
    // MediaQuery, which a Scaffold may have already shrunk.
    final view = MediaQueryData.fromView(View.of(context));
    final bottomLimit =
        overlaySize.height -
        math.max(view.viewInsets.bottom, view.padding.bottom) -
        _screenMargin;
    final topLimit = view.padding.top + _screenMargin;
    final gap = style.offset;
    final roomBelow = bottomLimit - field.bottom - gap;
    final roomAbove = field.top - gap - topLimit;

    final openUp = switch (widget.openDirection) {
      DropdownOpenDirection.down => false,
      DropdownOpenDirection.up => true,
      DropdownOpenDirection.auto =>
        roomBelow < style.maxHeight && roomAbove > roomBelow,
    };
    final height = math.max(
      0.0,
      math.min(style.maxHeight, openUp ? roomAbove : roomBelow),
    );

    return Positioned(
      left: field.left,
      width: field.width,
      top: openUp ? null : field.bottom + gap,
      bottom: openUp ? overlaySize.height - field.top + gap : null,
      child: TextFieldTapRegion(
        child: FadeTransition(
          opacity: _curve,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1).animate(_curve),
            alignment: openUp ? Alignment.bottomCenter : Alignment.topCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxHeight: height),
              child: _buildDropdown(context, style),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMessage(
    _DropdownStyle style,
    IconData icon,
    String text, {
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color ?? style.iconColor),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: color == null
                  ? style.messageText
                  : style.messageText.copyWith(color: color),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown(BuildContext context, _DropdownStyle style) {
    final Widget content;
    if (_loading) {
      content =
          widget.loadingBuilder?.call(context) ??
          const Padding(
            padding: EdgeInsets.all(16),
            child: Center(
              child: SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ),
          );
    } else if (_error != null) {
      content =
          widget.errorBuilder?.call(context, _error!) ??
          _buildMessage(
            style,
            Icons.error_outline,
            'Could not load items',
            color: style.errorColor,
          );
    } else if (_options.isEmpty) {
      if (widget.emptyBuilder == null && widget.noItemsFoundText == null) {
        return const SizedBox.shrink();
      }
      content =
          widget.emptyBuilder?.call(context, _query) ??
          _buildMessage(style, Icons.search_off, widget.noItemsFoundText!);
    } else {
      // Only the first picked item gets the key that finds it for scrolling.
      final selectedIndex = _options.indexWhere(_isSelected);
      content = ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.symmetric(vertical: 6),
        shrinkWrap: true,
        itemCount: _options.length,
        itemBuilder: (context, index) =>
            _buildItem(context, index, style, selectedIndex),
      );
    }

    return Material(
      color: style.color,
      elevation: style.elevation,
      shadowColor: style.shadowColor,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: style.borderRadius,
        side: style.borderSide,
      ),
      clipBehavior: Clip.antiAlias,
      child: content,
    );
  }

  Widget _buildItem(
    BuildContext context,
    int index,
    _DropdownStyle style,
    int selectedIndex,
  ) {
    final item = _options[index];
    final highlighted = index == _highlighted;
    final selected = _isSelected(item);
    if (highlighted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (context.mounted) {
          Scrollable.ensureVisible(
            context,
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
          );
          Scrollable.ensureVisible(
            context,
            alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtStart,
          );
        }
      });
    }
    final child =
        widget.itemBuilder?.call(context, item, highlighted, selected) ??
        Padding(
          padding: style.itemPadding,
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _display(item),
                  style: selected ? style.selectedText : style.itemText,
                ),
              ),
              if (selected && widget.showSelectedIcon)
                Padding(
                  padding: const EdgeInsetsDirectional.only(start: 12),
                  child: Icon(
                    Icons.check,
                    size: 20,
                    color: style.selectedText.color,
                  ),
                ),
            ],
          ),
        );
    return Ink(
      key: index == selectedIndex ? _selectedItemKey : null,
      color: highlighted
          ? style.highlightColor
          : selected
          ? style.selectedColor
          : null,
      child: InkWell(
        onTap: () => _select(item),
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) return style.highlightColor;
          if (states.contains(WidgetState.hovered)) return style.hoverColor;
          return null;
        }),
        child: Semantics(selected: selected, child: child),
      ),
    );
  }
}
