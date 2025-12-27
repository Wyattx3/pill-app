import 'package:flutter/material.dart';
import '../data/mock_sdui_data.dart';
import '../widgets/sdui_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<dynamic> widgets = mockSduiData['widgets'];

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F172A),
              Color(0xFF1E293B),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
            child: Column(
              children: [
                // App Bar / Greeting
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Hello, User",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.notifications_outlined, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 20),
                
                // SDUI List
                Expanded(
                  child: ListView.builder(
                    itemCount: widgets.length,
                    itemBuilder: (context, index) {
                      final widgetData = widgets[index];
                      return _buildSDUIWidget(widgetData);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSDUIWidget(Map<String, dynamic> widgetData) {
    final type = widgetData['type'];
    final data = widgetData['data'] ?? {};

    switch (type) {
      case 'toggle_header':
        return SDUIToggleHeader(data: data);
      case 'match_card':
        return SDUIMatchCard(data: data);
      case 'dashboard_grid':
        return SDUIDashboardGrid(data: data);
      case 'spacer':
        return SizedBox(height: (data['height'] as num).toDouble());
      default:
        return const SizedBox.shrink();
    }
  }
}
