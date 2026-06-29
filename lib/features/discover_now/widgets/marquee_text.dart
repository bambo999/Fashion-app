import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import '../../../core/theme/app_colors.dart';

class MarqueeText extends StatefulWidget {
  final String text;
  final double speed;

  const MarqueeText({
    super.key,
    required this.text,
    this.speed = 60.0,
  });

  @override
  State<MarqueeText> createState() => _MarqueeTextState();
}

class _MarqueeTextState extends State<MarqueeText> with SingleTickerProviderStateMixin {
  late ScrollController _scrollController;
  late double _itemWidth;
  bool _initialized = false;
  late Ticker _ticker;
  double _offset = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();

    const textStyle = TextStyle(
      color: AppColors.black,
      fontSize: 54,
      fontWeight: FontWeight.w900,
      letterSpacing: -1.0,
    );

    final textPainter = TextPainter(
      text: TextSpan(text: widget.text, style: textStyle),
      maxLines: 1,
      textDirection: TextDirection.ltr,
    )..layout();

    const spacing = 40.0;
    _itemWidth = textPainter.width + spacing;
    _initialized = true;

    _ticker = createTicker((elapsed) {
      if (!mounted || !_scrollController.hasClients) return;
      
      
      final seconds = elapsed.inMicroseconds / 1000000.0;
      _offset = (seconds * widget.speed) % _itemWidth;
      
      _scrollController.jumpTo(_offset);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _ticker.start();
    });
  }

  @override
  void dispose() {
    _ticker.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!_initialized) return const SizedBox.shrink();

    const textStyle = TextStyle(
      color: AppColors.black,
      fontSize: 54,
      fontWeight: FontWeight.w900,
      letterSpacing: -1.0,
    );

    return SingleChildScrollView(
      controller: _scrollController,
      scrollDirection: Axis.horizontal,
      physics: const NeverScrollableScrollPhysics(),
      child: Row(
        children: List.generate(8, (index) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.text,
                style: textStyle,
              ),
              const SizedBox(width: 40),
            ],
          );
        }),
      ),
    );
  }
}
