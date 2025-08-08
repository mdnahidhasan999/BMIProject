import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_gauges/gauges.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      home: BMICalculator(),
    );
  }
}

class BMICalculator extends StatefulWidget {
  const BMICalculator({super.key});

  @override
  State<BMICalculator> createState() => _BMICalculatorState();
}

class _BMICalculatorState extends State<BMICalculator> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BMI Calculator'),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(onPressed: () {}, icon: Icon(Icons.replay_outlined)),
          IconButton(onPressed: () {}, icon: Icon(Icons.more_vert_rounded)),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                SizedBox(
                  width: 60,
                  child: TextFormField(
                    decoration: InputDecoration(labelText: ('Age')),
                  ),
                ),

                SizedBox(
                  width: 60,
                  child: TextFormField(
                    decoration: InputDecoration(labelText: ('Ht (ft)')),
                  ),
                ),
                SizedBox(
                  width: 60,
                  child: TextFormField(
                    decoration: InputDecoration(labelText: ('Ht (in)')),
                  ),
                ),
              ],
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(onPressed: () {}, icon: Icon(Icons.male, size: 24)),
                Icon(Icons.import_export),
                IconButton(
                  onPressed: () {},
                  icon: Icon(Icons.female, size: 24),
                ),
                SizedBox(width: 30),
                SizedBox(
                  width: 90,
                  child: TextFormField(
                    decoration: InputDecoration(labelText: ('Weight (kg)')),
                  ),
                ),
                IconButton(onPressed: () {}, icon: Icon(Icons.chevron_right)),
              ],
            ),
            SizedBox(height: 40),
            SfRadialGauge(
              axes: <RadialAxis>[
                RadialAxis(
                  minimum: 15,
                  maximum: 40,
                  ranges: <GaugeRange>[
                    GaugeRange(
                      startValue: 0,
                      endValue: 50,
                      color: Colors.green,
                    ),
                    GaugeRange(
                      startValue: 50,
                      endValue: 100,
                      color: Colors.orange,
                    ),
                    GaugeRange(
                      startValue: 100,
                      endValue: 150,
                      color: Colors.red,
                    ),
                  ],
                  pointers: <GaugePointer>[NeedlePointer(value: 90)],
                  annotations: <GaugeAnnotation>[
                    GaugeAnnotation(
                      widget: Container(
                        child: Text(
                          '90.0',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      angle: 90,
                      positionFactor: 0.5,
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
//52