import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/controllers/statistiquecontroller.dart';

class DocumentSigningLineChart extends StatelessWidget {
  const DocumentSigningLineChart({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatistiqueController>(
      builder: (controller) {
        return FutureBuilder<List<int>>(
          future:Get.find<SessionVariablesController>().isAdmin()?controller.getChartDataforadmin(DateTime.now().year) :controller.getChartData(DateTime.now().year),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else {
              return Container(
                padding: const EdgeInsets.only(
                  left: 1,
                  right: 20,
                  top: 16,
                  bottom: 10,
                ),
                decoration: BoxDecoration(
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      spreadRadius: 2,
                    ),
                  ],
                  borderRadius: BorderRadius.circular(12),
                  color: Theme.of(context).colorScheme.primary,
                ),
                child: AspectRatio(
                  aspectRatio: 2.0,
                  child: LineChart(
                    LineChartData(
                      lineBarsData: [
                        LineChartBarData(
                          spots: List.generate(
                            snapshot.data!.length,
                            (index) => FlSpot((index + 1).toDouble(), snapshot.data![index].toDouble()),
                          ),
                          isCurved: true,
                          barWidth: 3,
                          belowBarData: BarAreaData(
                            show: true,
                            gradient: LinearGradient(
                              colors: gradientColors
                                  .map((color) => color.withOpacity(0.3))
                                  .toList(),
                            ),
                          ),
                          gradient: LinearGradient(
                            colors: gradientColors,
                          ),
                          preventCurveOverShooting: true,
                          dotData: const FlDotData(
                            show: false
                          )
                        ),
                      ],
                      titlesData: FlTitlesData(
                        leftTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            reservedSize: 30,
                            interval: 1,
                            getTitlesWidget: (value, meta) {
                              const style = TextStyle(
                                fontWeight: FontWeight.bold,
                              );
                              Widget text;
                              switch (value.toInt()) {
                                case 13:
                                  text = Text("13".tr, style: style);
                                  break;
                                case 20:
                                  text = Text("20".tr, style: style);
                                  break;
                                case 30:
                                  text = Text("30".tr, style: style);
                                  break;
                                case 5:
                                  text = Text("5".tr, style: style);
                                  break;
                                default:
                                  text = const Text('');
                                  break;
                              }

                              return SideTitleWidget(
                                axisSide: meta.axisSide,
                                space: 10,
                                child: text,
                              );
                            },
                          )
                        ),
                        bottomTitles: AxisTitles(
                          sideTitles: bottomTitles,
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: false,
                          ),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: false,
                          ),
                        ),
                      ),
                      borderData: FlBorderData(show: true, border: Border.all(color: Colors.black, width: 1)),
                      minY: 0,
                      maxY: snapshot.data!.reduce((a, b) => a > b ? a : b) + 2,
                    ),
                  ),
                ),
              );
            }
          },
        );
      },
    );
  }
  final List<Color> gradientColors = const [
    Color(0xFF50E4FF),
    Color(0xFF2196F3),
  ];

  SideTitles get bottomTitles => SideTitles(
    showTitles: true,
    reservedSize: 30,
    interval: 1,
    getTitlesWidget: bottomTitleWidgets,
  );
   Widget bottomTitleWidgets(double value, TitleMeta meta) {
    const style = TextStyle(
      fontWeight: FontWeight.bold,
    );
    Widget text;
    switch (value.toInt()) {
      case 3:
        text = Text("Mar".tr, style: style);
        break;
      case 6:
        text = Text("Jun".tr, style: style);
        break;
      case 9:
        text = Text("Sep".tr, style: style);
        break;
      
      default:
        text = const Text('');
        break;
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 10,
      child: text,
    );
  }
}

