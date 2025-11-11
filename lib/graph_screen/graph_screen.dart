import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'graph_model.dart';

class GraphScreen extends StatelessWidget {
  const GraphScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Energy Consumption Chart'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Summary cards
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'Total kWh',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${energyData['total_kWh_all_dates']}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'Max kWh',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${energyData['overall_max_kWh']}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.red,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          const Text(
                            'Min kWh',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${energyData['overall_min_kWh']}',
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.green,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            // Chart
            Expanded(
              child: SfCartesianChart(
                zoomPanBehavior: ZoomPanBehavior(
                  enablePinching: true,
                  enablePanning: true,
                  enableMouseWheelZooming: true,
                  zoomMode: ZoomMode.x,
                ),
                primaryXAxis: CategoryAxis(
                  labelRotation: 45,
                  labelStyle: const TextStyle(fontSize: 10),
                  majorGridLines: const MajorGridLines(width: 0),
                ),
                primaryYAxis: NumericAxis(
                  minimum: energyData['overall_min_kWh'] - 0.5,
                  maximum: energyData['overall_max_kWh'] + 0.5,
                  interval: 1.0,
                  labelFormat: '{value} kWh',
                  majorGridLines: const MajorGridLines(
                    width: 1,
                    color: Colors.grey,
                  ),
                ),
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.bottom,
                ),
                tooltipBehavior: TooltipBehavior(
                  enable: true,
                  builder: (
                    dynamic data,
                    dynamic point,
                    dynamic series,
                    int pointIndex,
                    int seriesIndex,
                  ) {
                    EnergyDataPoint dataPoint = data as EnergyDataPoint;
                    return Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Date: ${_formatDate(dataPoint.date)}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Time: ${_formatTime(dataPoint.timestamp)}',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Energy: ${dataPoint.kWh.toStringAsFixed(2)} kWh',
                            style: const TextStyle(
                              color: Colors.cyan,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                series: _getChartSeries(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<CartesianSeries<EnergyDataPoint, String>> _getChartSeries() {
    List<CartesianSeries<EnergyDataPoint, String>> series = [];

    // Get all dates from the data
    List<String> dates = energyData['data'].keys.toList();

    // Create a series for each date
    for (String date in dates) {
      List<EnergyDataPoint> dataPoints = [];

      // Convert hourly data to chart data points
      for (var hourlyData in energyData['data'][date]['hourly_data']) {
        dataPoints.add(
          EnergyDataPoint(
            timestamp: hourlyData['timestamp'],
            kWh: hourlyData['kWh'].toDouble(),
            date: date,
          ),
        );
      }

      // Create bar series for this date
      series.add(
        ColumnSeries<EnergyDataPoint, String>(
          name: _formatDate(date),
          dataSource: dataPoints,
          xValueMapper:
              (EnergyDataPoint data, _) => _formatTime(data.timestamp),
          yValueMapper: (EnergyDataPoint data, _) => data.kWh,
          color: _getDateColor(date),
          borderRadius: BorderRadius.circular(4),
          width: 0.8,
          spacing: 0.2,
        ),
      );
    }

    return series;
  }

  String _formatDate(String dateString) {
    DateTime date = DateTime.parse(dateString);
    return '${date.day}/${date.month}/${date.year}';
  }

  String _formatTime(String timestamp) {
    DateTime dateTime = DateTime.parse(timestamp);
    return '${dateTime.hour.toString().padLeft(2, '0')}:00';
  }

  Color _getDateColor(String date) {
    // Generate different colors for different dates
    List<Color> colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
      Colors.red,
      Colors.teal,
      Colors.indigo,
      Colors.pink,
    ];

    int index = DateTime.parse(date).day % colors.length;
    return colors[index];
  }
}

class EnergyDataPoint {
  final String timestamp;
  final double kWh;
  final String date;

  EnergyDataPoint({
    required this.timestamp,
    required this.kWh,
    required this.date,
  });
}

  
// import 'package:flutter/material.dart';
// import 'package:syncfusion_flutter_charts/charts.dart';
// import 'graph_model.dart';

// class GraphScreen extends StatelessWidget {
//   const GraphScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Energy Consumption Chart'),
//         backgroundColor: Colors.blue,
//         foregroundColor: Colors.white,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // Summary cards
//             Row(
//               children: [
//                 Expanded(
//                   child: Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         children: [
//                           const Text(
//                             'Total kWh',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             '${energyData['total_kWh_all_dates']}',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         children: [
//                           const Text(
//                             'Max kWh',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             '${energyData['overall_max_kWh']}',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.red,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: Card(
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         children: [
//                           const Text(
//                             'Min kWh',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                           const SizedBox(height: 8),
//                           Text(
//                             '${energyData['overall_min_kWh']}',
//                             style: const TextStyle(
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                               color: Colors.green,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 24),
//             // Chart
//             Expanded(
//               child: SfCartesianChart(
//                 zoomPanBehavior: ZoomPanBehavior(
//                   enablePinching: true,
//                   enablePanning: true,
//                   enableMouseWheelZooming: true,
//                   zoomMode: ZoomMode.x,
//                 ),
//                 primaryXAxis: CategoryAxis(
//                   labelRotation: 45,
//                   labelStyle: const TextStyle(fontSize: 10),
//                   majorGridLines: const MajorGridLines(width: 0),
//                   interval: 1,
//                   arrangeByIndex: true,
//                 ),
//                 primaryYAxis: NumericAxis(
//                   minimum: energyData['overall_min_kWh'] - 0.5,
//                   maximum: energyData['overall_max_kWh'] + 0.5,
//                   interval: 1.0,
//                   labelFormat: '{value} kWh',
//                   majorGridLines: const MajorGridLines(
//                     width: 1,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 legend: Legend(
//                   isVisible: true,
//                   position: LegendPosition.bottom,
//                 ),
//                 tooltipBehavior: TooltipBehavior(
//                   enable: true,
//                   format: 'point.x : point.y kWh',
//                 ),
//                 series: _getChartSeries(),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   List<CartesianSeries<EnergyDataPoint, String>> _getChartSeries() {
//     List<CartesianSeries<EnergyDataPoint, String>> series = [];

//     // Get all dates from the data
//     List<String> dates = energyData['data'].keys.toList();

//     // Create a series for each date
//     for (String date in dates) {
//       List<EnergyDataPoint> dataPoints = [];

//       // Convert hourly data to chart data points
//       for (var hourlyData in energyData['data'][date]['hourly_data']) {
//         dataPoints.add(
//           EnergyDataPoint(
//             timestamp: hourlyData['timestamp'],
//             kWh: hourlyData['kWh'].toDouble(),
//           ),
//         );
//       }

//       // Create bar series for this date
//       series.add(
//         ColumnSeries<EnergyDataPoint, String>(
//           name: _formatDate(date),
//           dataSource: dataPoints,
//           xValueMapper:
//               (EnergyDataPoint data, _) => _formatTimeWithDate(data.timestamp),
//           yValueMapper: (EnergyDataPoint data, _) => data.kWh,
//           color: _getDateColor(date),
//           borderRadius: BorderRadius.circular(4),
//           width: 0.6,
//           spacing: 0.1,
//         ),
//       );
//     }

//     return series;
//   }

//   String _formatDate(String dateString) {
//     DateTime date = DateTime.parse(dateString);
//     return '${date.day}/${date.month}/${date.year}';
//   }

//   String _formatTime(String timestamp) {
//     DateTime dateTime = DateTime.parse(timestamp);
//     return '${dateTime.hour.toString().padLeft(2, '0')}:00';
//   }

//   String _formatTimeWithDate(String timestamp) {
//     DateTime dateTime = DateTime.parse(timestamp);
//     // String date = '${dateTime.day}/${dateTime.month}';
//     String time = '${dateTime.hour.toString().padLeft(2, '0')}:00';
//     return ' $time';
//     // this is to preven data loss
//   }

//   Color _getDateColor(String date) {
//     // Generate different colors for different dates
//     List<Color> colors = [
//       Colors.blue,
//       Colors.green,
//       Colors.orange,
//       Colors.purple,
//       Colors.red,
//       Colors.teal,
//       Colors.indigo,
//       Colors.pink,
//     ];

//     int index = DateTime.parse(date).day % colors.length;
//     return colors[index];
//   }
// }

// class EnergyDataPoint {
//   final String timestamp;
//   final double kWh;

//   EnergyDataPoint({required this.timestamp, required this.kWh});
// }