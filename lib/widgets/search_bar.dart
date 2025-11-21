import 'package:flutter/material.dart';
import '../utils/constants.dart';

class SearchBar extends StatefulWidget {
  final String hintText;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final VoidCallback? onClear;
  final TextEditingController? controller;
  final bool showFilterButton;
  final VoidCallback? onFilterPressed;

  const SearchBar({
    super.key,
    this.hintText = 'Search products, services...',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.controller,
    this.showFilterButton = false,
    this.onFilterPressed,
  });

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  late TextEditingController _controller;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    _controller.addListener(_onTextChanged);
  }

  @override
  void dispose() {
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  void _onTextChanged() {
    final hasText = _controller.text.isNotEmpty;
    if (hasText != _hasText) {
      setState(() {
        _hasText = hasText;
      });
    }
    widget.onChanged?.call(_controller.text);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: AppDimensions.inputHeight,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: const [AppShadows.small],
        border: Border.all(
          color: AppColors.secondarySilver.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Search Icon
          const Padding(
            padding: EdgeInsets.only(left: AppDimensions.spacing16),
            child: Icon(
              Icons.search,
              color: AppColors.textSecondary,
              size: AppDimensions.icon20,
            ),
          ),

          // Text Field
          Expanded(
            child: TextField(
              controller: _controller,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary,
              ),
              decoration: InputDecoration(
                hintText: widget.hintText,

                hintStyle: theme.textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
                disabledBorder:InputBorder.none ,
                errorBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing16,
                  vertical: AppDimensions.spacing12,
                ),
              ),
              onSubmitted: widget.onSubmitted,
            ),
          ),

          // Clear Button
          if (_hasText)
            IconButton(
              onPressed: () {
                _controller.clear();
                widget.onClear?.call();
              },
              icon: Icon(
                Icons.clear,
                color: AppColors.textSecondary,
                size: AppDimensions.icon20,
              ),
            ),

          // Filter Button
          if (widget.showFilterButton)
            Container(
              margin: const EdgeInsets.only(right: AppDimensions.spacing8),
              child: IconButton(
                onPressed: widget.onFilterPressed,
                icon: Icon(
                  Icons.filter_list,
                  color: AppColors.primaryDark,
                  size: AppDimensions.icon24,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
