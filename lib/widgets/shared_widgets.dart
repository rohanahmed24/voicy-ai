import 'package:flutter/material.dart';
import '../theme/voicy_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double borderRadius;
  final Color? borderColor;
  final Color? bgColor;
  final List<BoxShadow>? shadows;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius = 16,
    this.borderColor,
    this.bgColor,
    this.shadows,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        color: bgColor ?? VoicyColors.surfaceDark.withOpacity(0.6),
        border: Border.all(
          color: borderColor ?? VoicyColors.glassBorder,
          width: 1,
        ),
        boxShadow: shadows ??
            [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius),
        child: child,
      ),
    );
  }
}

class GoldGradientText extends StatelessWidget {
  final String text;
  final double fontSize;
  final FontWeight fontWeight;
  final TextAlign? textAlign;

  const GoldGradientText(
    this.text, {
    super.key,
    this.fontSize = 24,
    this.fontWeight = FontWeight.w900,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) =>
          VoicyColors.goldGradient.createShader(bounds),
      child: Text(
        text,
        textAlign: textAlign,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: Colors.white,
          letterSpacing: -0.5,
          height: 1.2,
        ),
      ),
    );
  }
}

class CosmicBackground extends StatelessWidget {
  final Widget child;

  const CosmicBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: VoicyColors.cosmicBg),
      child: Stack(
        children: [
          // Subtle Alpona radial glow
          Positioned(
            top: -100,
            left: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    VoicyColors.primary.withOpacity(0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -100,
            right: -100,
            child: Container(
              width: 400,
              height: 400,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    VoicyColors.neonCyan.withOpacity(0.04),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class WaveformWidget extends StatelessWidget {
  final Color primaryColor;
  final Color? secondaryColor;
  final int barCount;
  final double height;

  const WaveformWidget({
    super.key,
    required this.primaryColor,
    this.secondaryColor,
    this.barCount = 20,
    this.height = 40,
  });

  @override
  Widget build(BuildContext context) {
    final heights = [0.4, 0.7, 0.5, 0.9, 0.6, 1.0, 0.8, 0.55, 0.75, 0.45,
                     0.65, 0.85, 0.5, 0.7, 0.35, 0.95, 0.6, 0.4, 0.8, 0.5];
    return SizedBox(
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(barCount, (i) {
          final color = secondaryColor != null && i.isEven
              ? secondaryColor!
              : primaryColor;
          return Container(
            width: 3,
            height: height * heights[i % heights.length],
            margin: const EdgeInsets.symmetric(horizontal: 1),
            decoration: BoxDecoration(
              color: color.withOpacity(0.8),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
            ),
          );
        }),
      ),
    );
  }
}

class VoicyLogo extends StatelessWidget {
  final double size;
  final Color? color;

  const VoicyLogo({super.key, this.size = 28, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        image: const DecorationImage(
          image: AssetImage('assets/logo.png'),
          fit: BoxFit.cover,
        ),
        boxShadow: [
          BoxShadow(
            color: (color ?? VoicyColors.primary).withOpacity(0.3),
            blurRadius: size / 2,
          ),
        ],
      ),
    );
  }
}

class NeonBorderButton extends StatelessWidget {
  final String label;
  final Color glowColor;
  final VoidCallback? onTap;
  final double? width;

  const NeonBorderButton({
    super.key,
    required this.label,
    required this.glowColor,
    this.onTap,
    this.width,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: glowColor, width: 1.5),
          color: glowColor.withOpacity(0.05),
          boxShadow: [
            BoxShadow(color: glowColor.withOpacity(0.3), blurRadius: 12),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: glowColor,
              fontSize: 13,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }
}
