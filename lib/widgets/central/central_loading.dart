import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:logoboko/providers/px_theme.dart';
import 'package:provider/provider.dart';

class CentralLoading extends StatelessWidget {
  const CentralLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PxTheme>(
      builder: (context, t, _) {
        final indicatorsLength = EasyLoadingIndicatorType.values.length;
        final colorsLength = Colors.primaries.length;
        final randIndicators = Random.secure().nextInt(indicatorsLength);
        final randColors = Random.secure().nextInt(colorsLength);
        return Center(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadiusDirectional.circular(
                t.isDarkTheme ? 8 : 4,
              ),
              border: Border(
                left: BorderSide(
                  color: Colors.primaries[randColors],
                  width: 3,
                ),
              ),
            ),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Builder(
                      builder: (context) {
                        return LoadingIndicator(
                          type: EasyLoadingIndicatorType.values[randIndicators],
                          color: Theme.of(context).colorScheme.secondary,
                          size: 40,
                          lineWidth: 40,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    const Text('Loading...'),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// A built-in animated indicator backed by `flutter_spinkit`.
class LoadingIndicator extends StatelessWidget {
  const LoadingIndicator({
    required this.type,
    required this.color,
    required this.size,
    required this.lineWidth,
    super.key,
  });

  final EasyLoadingIndicatorType type;
  final Color color;
  final double size;
  final double lineWidth;

  @override
  Widget build(BuildContext context) {
    var width = size;
    final Widget indicator;
    switch (type) {
      case EasyLoadingIndicatorType.fadingCircle:
        indicator = SpinKitFadingCircle(color: color, size: size);
      case EasyLoadingIndicatorType.circle:
        indicator = SpinKitCircle(color: color, size: size);
      case EasyLoadingIndicatorType.threeBounce:
        indicator = SpinKitThreeBounce(color: color, size: size);
        width = size * 2;
      case EasyLoadingIndicatorType.chasingDots:
        indicator = SpinKitChasingDots(color: color, size: size);
      case EasyLoadingIndicatorType.wave:
        indicator = SpinKitWave(color: color, size: size, itemCount: 6);
        width = size * 1.25;
      case EasyLoadingIndicatorType.wanderingCubes:
        indicator = SpinKitWanderingCubes(color: color, size: size);
      case EasyLoadingIndicatorType.rotatingPlain:
        indicator = SpinKitRotatingPlain(color: color, size: size);
      case EasyLoadingIndicatorType.doubleBounce:
        indicator = SpinKitDoubleBounce(color: color, size: size);
      case EasyLoadingIndicatorType.fadingFour:
        indicator = SpinKitFadingFour(color: color, size: size);
      case EasyLoadingIndicatorType.fadingCube:
        indicator = SpinKitFadingCube(color: color, size: size);
      case EasyLoadingIndicatorType.pulse:
        indicator = SpinKitPulse(color: color, size: size);
      case EasyLoadingIndicatorType.cubeGrid:
        indicator = SpinKitCubeGrid(color: color, size: size);
      case EasyLoadingIndicatorType.rotatingCircle:
        indicator = SpinKitRotatingCircle(color: color, size: size);
      case EasyLoadingIndicatorType.foldingCube:
        indicator = SpinKitFoldingCube(color: color, size: size);
      case EasyLoadingIndicatorType.pumpingHeart:
        indicator = SpinKitPumpingHeart(color: color, size: size);
      case EasyLoadingIndicatorType.dualRing:
        indicator = SpinKitDualRing(
          color: color,
          size: size,
          lineWidth: lineWidth,
        );
      case EasyLoadingIndicatorType.hourGlass:
        indicator = SpinKitHourGlass(color: color, size: size);
      case EasyLoadingIndicatorType.pouringHourGlass:
        indicator = SpinKitPouringHourGlass(color: color, size: size);
      case EasyLoadingIndicatorType.fadingGrid:
        indicator = SpinKitFadingGrid(color: color, size: size);
      case EasyLoadingIndicatorType.ring:
        indicator = SpinKitRing(color: color, size: size, lineWidth: lineWidth);
      case EasyLoadingIndicatorType.ripple:
        indicator = SpinKitRipple(color: color, size: size);
      case EasyLoadingIndicatorType.spinningCircle:
        indicator = SpinKitSpinningCircle(color: color, size: size);
      case EasyLoadingIndicatorType.squareCircle:
        indicator = SpinKitSquareCircle(color: color, size: size);
      case EasyLoadingIndicatorType.dancingSquare:
        indicator = SpinKitDancingSquare(color: color, size: size);
      case EasyLoadingIndicatorType.pianoWave:
        indicator = SpinKitPianoWave(color: color, size: size);
        width = size * 1.25;
      case EasyLoadingIndicatorType.pouringHourGlassRefined:
        indicator = SpinKitPouringHourGlassRefined(
          color: color,
          size: size,
          strokeWidth: lineWidth,
        );
      case EasyLoadingIndicatorType.pulsingGrid:
        indicator = SpinKitPulsingGrid(color: color, size: size);
      case EasyLoadingIndicatorType.spinningLines:
        indicator = SpinKitSpinningLines(
          color: color,
          size: size,
          lineWidth: lineWidth,
        );
      case EasyLoadingIndicatorType.threeInOut:
        indicator = SpinKitThreeInOut(color: color, size: size);
        width = size * 2;
      case EasyLoadingIndicatorType.waveSpinner:
        indicator = SpinKitWaveSpinner(color: color, size: size);
    }

    return SizedBox(
      width: width,
      height: size,
      child: Center(child: indicator),
    );
  }
}

class ButtonLoadingIndicatior extends StatelessWidget {
  const ButtonLoadingIndicatior({super.key});

  @override
  Widget build(BuildContext context) {
    return LoadingIndicator(
      type: EasyLoadingIndicatorType.fadingCircle,
      color: Theme.of(
        context,
      ).colorScheme.onPrimary,
      size: 24,
      lineWidth: 24,
    );
  }
}
