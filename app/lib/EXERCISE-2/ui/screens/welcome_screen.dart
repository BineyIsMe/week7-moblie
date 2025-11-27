import 'package:app/EXERCISE-2/ui/screens/temperature_screen.dart';
import 'package:flutter/material.dart';


class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
  
}


class _WelcomeScreenState extends State<WelcomeScreen> {
  bool showTempScreen = false;
  void change(){
    setState(() {
      showTempScreen = !showTempScreen;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: showTempScreen
        ? const TemperatureScreen():Center(
          child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Padding(
            padding: EdgeInsets.all(20.0),
            child: Icon(
              Icons.thermostat_outlined,
              size: 120,
              color: Colors.white,
            ),
          ),
          const Text(
            "Welcome !",
            style: TextStyle(
              color: Colors.white,
              fontSize: 50,
            ),
          ),
          const SizedBox(height: 15),
          OutlinedButton(
            onPressed:change,
            style: OutlinedButton.styleFrom(
                side: const BorderSide(width: 1.0, color: Colors.white)),
            child: const Text('Start to convert',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                )),
          )
        ],
      )),
    );
  }
}
