import 'package:flutter/material.dart';

class SliderClass extends StatefulWidget {
  const SliderClass({super.key});

  @override
  State<SliderClass> createState() => _SliderClassState();
}

class _SliderClassState extends State<SliderClass> {
  double _currentSliderValue = 20;
  double _currentDiscreteSliderValue = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Slider')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                showValueIndicator: ShowValueIndicator.onlyForContinuous,
                valueIndicatorTextStyle:
                    const TextStyle(color: Colors.white, fontSize: 12),
              ),
              child: Slider(
                value: _currentSliderValue,
                min: 0,
                max: 100,

                label: _currentSliderValue.toStringAsFixed(0),
                onChanged: (double value) {
                  setState(() {
                    _currentSliderValue = value;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            Slider(
              value: _currentDiscreteSliderValue,
              min: 0,
              max: 100,
              divisions: 5,
              label: _currentDiscreteSliderValue.round().toString(),
              onChanged: (double value) {
                setState(() {
                  _currentDiscreteSliderValue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
