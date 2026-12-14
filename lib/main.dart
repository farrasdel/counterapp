import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const CounterApp());
}

const _bgEdge = Color(0xFF3A3A3A);
const _textPrimary = Color(0xFFF7FAFF);
const _textSecondary = Color(0xFFC4D1F5);
const _labelColor = Color(0xFFE1E5FF);
const _circleTop = Color(0xFF181818);
const _circleBottom = Color(0xFF111111);
const _pillBg = Color(0xFF111111);
const _pillBorder = Color(0xFF383838);
const _pillText = Color(0xFFEBFFF9);
const _btnBg = Color(0xFF181818);
const _btnBorder = Color(0xFF3D3D3D);
const _btnPrimaryBg = Color(0xFF2B4367);
const _btnPrimaryBorder = Color(0xFF526B91);
const _btnLabel = Color(0xFFE6EEFF);

class CounterApp extends StatelessWidget {
  const CounterApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        useMaterial3: true,
      ),
      home: const CounterPage(),
    );
  }
}

class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  static const int _initialValue = 0;
  static const int _step = 1;

  int _value = _initialValue;

  void _increment() => setState(() => _value += _step);
  void _decrement() => setState(() => _value -= _step);
  void _reset() => setState(() => _value = _initialValue);

  @override
  Widget build(BuildContext context) {
    final isEven = _value.isEven;

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, 0.2),
            radius: 0.85,
            colors: [Colors.black, _bgEdge],
            stops: [0.15, 1.0],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const _Header(),
              Expanded(
                child: Center(
                  child: _ValueCircle(value: _value, isEven: isEven),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _ControlButton(
                      label: '−1',
                      icon: Icons.remove,
                      tooltip: 'Kurangi (-1)',
                      onPressed: _decrement,
                    ),
                    const SizedBox(width: 15),
                    _ControlButton(
                      label: 'Reset',
                      icon: Icons.restart_alt,
                      tooltip: 'Reset ke 0',
                      onPressed: _reset,
                    ),
                    const SizedBox(width: 15),
                    _ControlButton(
                      label: '+1',
                      icon: Icons.add,
                      tooltip: 'Tambah (+1)',
                      primary: true,
                      onPressed: _increment,
                    ),
                  ],
                ),
              ),
              Container(
                width: 106,
                height: 4,
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: const Color(0xC7F7FAFF),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(30, 20, 30, 0),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Counter App',
              style: GoogleFonts.inter(
                fontSize: 34,
                fontWeight: FontWeight.w700,
                letterSpacing: -1.2,
                color: _textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Help ease ur counter activities',
              style: GoogleFonts.inter(
                fontSize: 15,
                color: _textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ValueCircle extends StatefulWidget {
  const _ValueCircle({required this.value, required this.isEven});

  final int value;
  final bool isEven;

  @override
  State<_ValueCircle> createState() => _ValueCircleState();
}

class _ValueCircleState extends State<_ValueCircle>
    with SingleTickerProviderStateMixin {
  late final AnimationController _rippleController;

  @override
  void initState() {
    super.initState();
    _rippleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 650),
    );
  }

  @override
  void didUpdateWidget(covariant _ValueCircle oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value && !_rippleController.isAnimating) {
      _rippleController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _rippleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final diameter = math.min(308.0, MediaQuery.sizeOf(context).width * 0.79);

    return Container(
      width: diameter,
      height: diameter,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [_circleTop, _circleBottom],
        ),
        border: Border.fromBorderSide(
          BorderSide(color: Color(0x14FFFFFF)),
        ),
      ),
      child: ClipOval(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const CustomPaint(painter: _WavePainter()),
            AnimatedBuilder(
              animation: _rippleController,
              builder: (context, child) => CustomPaint(
                painter: _WaterRipplePainter(_rippleController.value),
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Current Values',
                  style: GoogleFonts.inter(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 2.35,
                    color: _labelColor,
                  ),
                ),
                const SizedBox(height: 8),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    switchInCurve: Curves.easeOutBack,
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                    ),
                    child: Text(
                      '${widget.value}',
                      key: ValueKey(widget.value),
                      style: GoogleFonts.bevan(
                        fontSize: 110,
                        letterSpacing: -4,
                        height: 1.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                _ClassificationPill(isEven: widget.isEven),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassificationPill extends StatelessWidget {
  const _ClassificationPill({required this.isEven});

  final bool isEven;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
      decoration: BoxDecoration(
        color: _pillBg,
        border: Border.all(color: _pillBorder),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Text(
        isEven ? 'Even' : 'Odd',
        style: GoogleFonts.inter(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: _pillText,
        ),
      ),
    );
  }
}

class _ControlButton extends StatefulWidget {
  const _ControlButton({
    required this.label,
    required this.icon,
    required this.tooltip,
    required this.onPressed,
    this.primary = false,
  });

  final String label;
  final IconData icon;
  final String tooltip;
  final VoidCallback onPressed;
  final bool primary;
  bool get repeatsOnHold => icon == Icons.add || icon == Icons.remove;

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton> {
  static const _repeatInterval = Duration(milliseconds: 100);

  Timer? _repeatTimer;
  bool _isHovered = false;
  bool _isPressed = false;

  void _handleTapDown(TapDownDetails details) {
    setState(() => _isPressed = true);
  }

  void _handleLongPressStart(LongPressStartDetails details) {
    if (!widget.repeatsOnHold) return;
    setState(() => _isPressed = true);
    widget.onPressed();
    _repeatTimer = Timer.periodic(_repeatInterval, (_) => widget.onPressed());
  }

  void _handleTapUp(TapUpDetails details) {
    _cancelPress();
  }

  void _handleTapCancel() {
    _cancelPress();
  }

  void _cancelPress() {
    _repeatTimer?.cancel();
    _repeatTimer = null;
    if (_isPressed) setState(() => _isPressed = false);
  }

  @override
  void dispose() {
    _repeatTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 88,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Tooltip(
            message: widget.tooltip,
            child: Material(
              color: Colors.transparent,
              child: MouseRegion(
                onEnter: (_) => setState(() => _isHovered = true),
                onExit: (_) => setState(() => _isHovered = false),
                child: AnimatedScale(
                  scale: _isPressed ? 0.94 : (_isHovered ? 1.07 : 1),
                  duration: const Duration(milliseconds: 160),
                  curve: Curves.easeOut,
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: widget.onPressed,
                    onTapDown: _handleTapDown,
                    onTapUp: _handleTapUp,
                    onTapCancel: _handleTapCancel,
                    onLongPressStart:
                        widget.repeatsOnHold ? _handleLongPressStart : null,
                    onLongPressEnd:
                        widget.repeatsOnHold ? (_) => _cancelPress() : null,
                    onLongPressCancel:
                        widget.repeatsOnHold ? _cancelPress : null,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 160),
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: widget.primary
                            ? (_isHovered
                                ? const Color(0xFF385985)
                                : _btnPrimaryBg)
                            : (_isHovered ? const Color(0xFF292929) : _btnBg),
                        border: Border.all(
                          color: widget.primary
                              ? (_isHovered
                                  ? const Color(0xFF8DA8D3)
                                  : _btnPrimaryBorder)
                              : (_isHovered
                                  ? const Color(0xFF686868)
                                  : _btnBorder),
                        ),
                        boxShadow: _isHovered
                            ? [
                                BoxShadow(
                                  color: (widget.primary
                                          ? _btnPrimaryBorder
                                          : Colors.white)
                                      .withValues(alpha: 0.2),
                                  blurRadius: 16,
                                  spreadRadius: 1,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(widget.icon, size: 28, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.label,
            style: GoogleFonts.inter(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: _btnLabel,
            ),
          ),
        ],
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  const _WavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    _drawWave(
      canvas,
      size,
      yRatio: 0.52,
      amplitude: 14,
      phase: 0.6,
      color: const Color(0x0DFFFFFF),
    );
    _drawWave(
      canvas,
      size,
      yRatio: 0.56,
      amplitude: 9,
      phase: 2.2,
      color: const Color(0x08FFFFFF),
    );
  }

  void _drawWave(
    Canvas canvas,
    Size size, {
    required double yRatio,
    required double amplitude,
    required double phase,
    required Color color,
  }) {
    final baseY = size.height * yRatio;
    final path = Path()..moveTo(0, size.height);

    for (double x = 0; x <= size.width; x += 2) {
      final y =
          baseY + amplitude * math.sin((x / size.width) * 2 * math.pi + phase);
      path.lineTo(x, y);
    }

    path
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _WavePainter oldDelegate) => false;
}

class _WaterRipplePainter extends CustomPainter {
  const _WaterRipplePainter(this.progress);

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.53);
    final maxRadius = size.shortestSide * 0.48;

    for (var index = 0; index < 3; index++) {
      final rippleProgress = progress - index * 0.16;
      if (rippleProgress < 0) continue;

      final normalizedProgress = (rippleProgress / (1 - index * 0.16)).clamp(
        0.0,
        1.0,
      );
      final radius = 12 + maxRadius * normalizedProgress;
      final opacity = (1 - normalizedProgress) * 0.32;
      final paint = Paint()
        ..color = const Color(0xFF8BE9FF).withValues(alpha: opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4 - normalizedProgress
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 2.5);

      canvas.drawCircle(center, radius, paint);
      canvas.drawOval(
        Rect.fromCenter(
          center: center,
          width: radius * 2.15,
          height: radius * 1.75,
        ),
        paint
          ..color = const Color(0xFF8BE9FF).withValues(alpha: opacity * 0.45),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _WaterRipplePainter oldDelegate) =>
      oldDelegate.progress != progress;
}
