import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter BMI Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtControllwer = TextEditingController();
  var ftControllwer = TextEditingController();
  var inControllwer = TextEditingController();

  var result = "";
  Color bgColor = Colors.amber;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Container(
        color: bgColor,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                const Text(
                  'BIM',
                  style: TextStyle(fontSize: 36, fontWeight: FontWeight.w700),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: wtControllwer,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter your weight in kg',
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: ftControllwer,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter your height in feet',
                    prefixIcon: Icon(Icons.height),
                  ),
                ),
                SizedBox(height: 16),
                TextField(
                  controller: inControllwer,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: 'Enter your height in inches',
                    prefixIcon: Icon(Icons.height),
                  ),
                ),
                SizedBox(height: 16),
                ElevatedButton(
                    onPressed: () {
                      var wt = wtControllwer.text.toString();
                      var ft = ftControllwer.text.toString();
                      var inch = inControllwer.text.toString();

                      if (wt != "" && ft != "" && inch != "") {
                        var iWt = int.parse(wt);
                        var iFt = int.parse(ft);
                        var iInch = int.parse(inch);

                        var tInch = (iFt * 12) + iInch;
                        var tCm = tInch * 2.54;
                        var tM = tCm / 100;

                        var bmi = iWt / (tM * tM);

                        if (bmi > 25) {
                          result = "You are overweight";
                          bgColor = Colors.orange.shade200;
                        } else if (bmi < 18.5) {
                          result = "You are underweight";
                          bgColor = Colors.red.shade200;
                        } else {
                          result = "You are at a healthy weight";
                          bgColor = Colors.green.shade200;
                        }

                        debugPrint(bmi.toStringAsFixed(2));
                        result = bmi.toStringAsFixed(2);
                      } else {
                        result = "Please fill all the required blanks";
                        debugPrint("Please fill all the required blanks");
                      }
                      setState(() {});
                    },
                    child: const Text('Calculate')),
                SizedBox(height: 16),
                Text(
                  'Your BMI is: $result',
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
