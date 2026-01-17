import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
class Pie extends StatefulWidget {
  const Pie({super.key});

  @override
  State<Pie> createState() => _PieState();
}

class _PieState extends State<Pie> {
  int _touchedIndex = -1 ;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: AspectRatio(aspectRatio: 1.6 ,
        child: PieChart(
          PieChartData(
            centerSpaceRadius: 45,
            centerSpaceColor: Colors.grey,
            sectionsSpace: 8,
            pieTouchData: PieTouchData(
              touchCallback:(event ,response){
                setState(() {
                  if (event is FlTapUpEvent || event is FlLongPressEnd) {
                    setState(() {
                      if (response != null &&
                          response.touchedSection != null) {
                        _touchedIndex = response
                            .touchedSection!.touchedSectionIndex;
                      } else {
                        _touchedIndex = -1;
                      }
                    }
                    );
                  }
                });
              }
            ),

            sections: [
              PieChartSectionData(
                value: 10,
                color: Colors.redAccent,
                radius: _touchedIndex == 0 ? 150 : 80 ,
                showTitle: true,
                title: "Aryan 10 %",
                titleStyle: TextStyle(color: Colors.black , fontSize: 18),
                borderSide: BorderSide(color: Colors.white , width: 6)
              ),
              PieChartSectionData(
                value: 28,
                color: Colors.yellow,
                radius:  _touchedIndex == 1 ? 150 : 80 ,
                showTitle: true,
                title: "Dhruv 28 %",
                titleStyle: TextStyle(color: Colors.black , fontSize: 18),
                borderSide: BorderSide(color: Colors.white , width: 6)
              ),
              PieChartSectionData(
                value: 54,
                color: Colors.green,
                radius:  _touchedIndex == 2 ? 150 : 80 ,
                showTitle: true,
                title: "Siya 54%",
                titleStyle: TextStyle(color: Colors.white , fontSize: 18),
                borderSide: BorderSide(color: Colors.white , width: 6)
              )
            ]

          )
        ),
        ),
      ),
    );
  }
}
