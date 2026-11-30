import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

/// 🎭 أنواع حركات الدخول المدعومة
enum AppAnimateType {
  bottomToTop,
  topToBottom,
  startToEnd, // يدعم الاتجاه تلقائياً (يمين إلى يسار في العربي، ويسار إلى يمين في الإنجليزي)
  endToStart,
  scaleUp,
  scaleFromZero, // 🌟 الظهور السينمائي من العدم بتكبير ناعم وتدريجي من 0.0 إلى 1.0
  fadeInOnly,
}

/// 🚀 ويدجت أنيميشن موحدة وخفيفة جداً ومحسنة للأداء العالي (60/120 FPS)
/// تستخدم الانتقالات العتادية المباشرة المدمجة في فلاتر:
/// (FadeTransition / SlideTransition / ScaleTransition)
/// بدون الحاجة لأي حزم خارجية، وتتكيف مع لغة واتجاه التطبيق (RTL/LTR)
class AppAnimate extends StatefulWidget {
  final Widget child;

  /// مدة التأخير قبل بدء الأنيميشن بالملي ثانية (مفيدة للقوائم المتتالية Staggered Animations)
  final int delayInMs;

  /// مدة الحركة بالملي ثانية (الافتراضي 650ms لحركة هادئة وأنيقة وواضحة للعين)
  final int durationInMs;

  /// نوع الحركة
  final AppAnimateType type;

  /// نسبة الإزاحة (الافتراضي 0.2 لإزاحة ناعمة وأنيقة غير مبالغ فيها)
  final double offsetFraction;

  /// منحنى الحركة (Curve)
  final Curve curve;

  /// تفعيل تأثير التفاعل بالماوس (Hover) للديسكتوب والويب
  final bool enableHover;
  final double hoverScale;
  final bool enableGlow;
  final Color? glowColor;

  const AppAnimate({
    super.key,
    required this.child,
    this.delayInMs = 0,
    this.durationInMs = 650,
    this.type = AppAnimateType.bottomToTop,
    this.offsetFraction = 0.2,
    this.curve = Curves.easeOutCubic,
    this.enableHover = false,
    this.hoverScale = 1.03,
    this.enableGlow = false,
    this.glowColor,
  });

  @override
  State<AppAnimate> createState() => _AppAnimateState();
}

class _AppAnimateState extends State<AppAnimate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  Animation<Offset>? _slideAnimation;

  bool _isHovered = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.durationInMs),
    );

    final curvedAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    // 1️⃣ الشفافية (Fade)
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(curvedAnimation);

    // 2️⃣ التكبير (Scale)
    double initialScale = 1.0;
    if (widget.type == AppAnimateType.scaleFromZero) {
      initialScale = 0.0;
    } else if (widget.type == AppAnimateType.scaleUp) {
      initialScale = 0.88;
    }

    _scaleAnimation = Tween<double>(
      begin: initialScale,
      end: 1.0,
    ).animate(curvedAnimation);

    // بدء الحركة تلقائياً مع مراعاة التأخير
    if (widget.delayInMs > 0) {
      Future.delayed(Duration(milliseconds: widget.delayInMs), () {
        if (mounted) _controller.forward();
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_slideAnimation == null) {
      final isRtl = Directionality.maybeOf(context) == TextDirection.rtl;
      Offset beginOffset = Offset.zero;
      final fraction = widget.offsetFraction;

      switch (widget.type) {
        case AppAnimateType.bottomToTop:
          beginOffset = Offset(0.0, fraction);
          break;
        case AppAnimateType.topToBottom:
          beginOffset = Offset(0.0, -fraction);
          break;
        case AppAnimateType.startToEnd:
          beginOffset = Offset(isRtl ? fraction : -fraction, 0.0);
          break;
        case AppAnimateType.endToStart:
          beginOffset = Offset(isRtl ? -fraction : fraction, 0.0);
          break;
        case AppAnimateType.scaleUp:
          beginOffset = Offset(0.0, fraction * 0.2);
          break;
        case AppAnimateType.scaleFromZero:
        case AppAnimateType.fadeInOnly:
          beginOffset = Offset.zero;
          break;
      }

      final curvedAnimation = CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      );

      _slideAnimation = Tween<Offset>(
        begin: beginOffset,
        end: Offset.zero,
      ).animate(curvedAnimation);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildInteractiveChild() {
    if (!widget.enableHover) return widget.child;

    final theme = Theme.of(context);
    final activeGlowColor = widget.glowColor ?? theme.colorScheme.primary;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.r16.rW),
          boxShadow: (_isHovered && widget.enableGlow)
              ? [
                  BoxShadow(
                    color: activeGlowColor.withValues(alpha: 0.25),
                    blurRadius: 16,
                    spreadRadius: 4,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          scale: _isHovered ? widget.hoverScale : 1.0,
          child: widget.child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slide =
        _slideAnimation ?? const AlwaysStoppedAnimation<Offset>(Offset.zero);

    return RepaintBoundary(
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: slide,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: _buildInteractiveChild(),
          ),
        ),
      ),
    );
  }
}

/// ✍️ ويدجت كتابة النصوص حرفاً بحرف (Typewriter Effect)
/// تمنح إحساساً سينمائياً وتفاعلياً وكأن النص يُكتب مباشرة أمام المستخدم
class AppTypewriterText extends StatefulWidget {
  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final int delayInMs;
  final Duration characterDuration;
  final bool showCursor;
  final String cursor;
  final VoidCallback? onFinished;

  const AppTypewriterText({
    super.key,
    required this.text,
    this.style,
    this.textAlign,
    this.delayInMs = 0,
    this.characterDuration = const Duration(milliseconds: 55),
    this.showCursor = true,
    this.cursor = '|',
    this.onFinished,
  });

  @override
  State<AppTypewriterText> createState() => _AppTypewriterTextState();
}

class _AppTypewriterTextState extends State<AppTypewriterText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<int> _characterCount;

  @override
  void initState() {
    super.initState();
    _initAnimation();
  }

  void _initAnimation() {
    final length = widget.text.length;
    final totalDuration = length > 0
        ? widget.characterDuration * length
        : Duration.zero;

    _controller = AnimationController(
      vsync: this,
      duration: totalDuration,
    );

    _characterCount = StepTween(
      begin: 0,
      end: length,
    ).animate(_controller);

    if (widget.onFinished != null) {
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.onFinished!();
        }
      });
    }

    if (widget.delayInMs > 0) {
      Future.delayed(Duration(milliseconds: widget.delayInMs), () {
        if (mounted) _controller.forward();
      });
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void didUpdateWidget(covariant AppTypewriterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.text != widget.text) {
      _controller.dispose();
      _initAnimation();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.text.isEmpty) return const SizedBox.shrink();

    return AnimatedBuilder(
      animation: _characterCount,
      builder: (context, _) {
        final count = _characterCount.value.clamp(0, widget.text.length);
        final displayedText = widget.text.substring(0, count);
        final isDone = count >= widget.text.length;

        return Text(
          widget.showCursor && !isDone
              ? '$displayedText${widget.cursor}'
              : displayedText,
          style: widget.style,
          textAlign: widget.textAlign,
        );
      },
    );
  }
}
