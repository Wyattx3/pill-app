import 'package:flutter/material.dart';
import 'package:glassmorphism/glassmorphism.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SDUIToggleHeader extends StatefulWidget {
  final Map<String, dynamic> data;
  const SDUIToggleHeader({super.key, required this.data});

  @override
  State<SDUIToggleHeader> createState() => _SDUIToggleHeaderState();
}

class _SDUIToggleHeaderState extends State<SDUIToggleHeader> {
  bool isLeftSelected = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Stack(
        children: [
          AnimatedAlign(
            duration: 250.ms,
            curve: Curves.easeInOut,
            alignment: isLeftSelected ? Alignment.centerLeft : Alignment.centerRight,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.45,
              margin: const EdgeInsets.symmetric(horizontal: 5),
              height: 50,
              decoration: BoxDecoration(
                color: const Color(0xFF38BDF8),
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF38BDF8).withOpacity(0.5),
                    blurRadius: 10,
                    spreadRadius: 2,
                  )
                ],
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => isLeftSelected = true),
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Text(
                        widget.data['left_label'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: isLeftSelected ? Colors.white : Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => isLeftSelected = false),
                  child: Container(
                    color: Colors.transparent,
                    child: Center(
                      child: Text(
                        widget.data['right_label'] ?? '',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: !isLeftSelected ? Colors.white : Colors.white70,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class SDUIMatchCard extends StatelessWidget {
  final Map<String, dynamic> data;
  const SDUIMatchCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Simulate finding match and going to incoming call
        Future.delayed(const Duration(seconds: 2), () {
          Navigator.pushNamed(context, '/incoming');
        });
      },
      child: GlassmorphicContainer(
        width: double.infinity,
        height: 250,
        borderRadius: 20,
        blur: 20,
        alignment: Alignment.center,
        border: 2,
        linearGradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderGradient: LinearGradient(
          colors: [
            Colors.white.withOpacity(0.5),
            Colors.white.withOpacity(0.1),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.1),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF38BDF8).withOpacity(0.3),
                    blurRadius: 30,
                    spreadRadius: 10,
                  )
                ],
              ),
              child: const Icon(
                Icons.search_rounded,
                size: 50,
                color: Color(0xFF38BDF8),
              ),
            )
            .animate(onPlay: (controller) => controller.repeat(reverse: true))
            .scale(begin: const Offset(1, 1), end: const Offset(1.1, 1.1), duration: 1500.ms),
            const SizedBox(height: 20),
            Text(
              data['title'] ?? 'Finding Match',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              data['subtitle'] ?? '',
              style: const TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SDUIDashboardGrid extends StatelessWidget {
  final Map<String, dynamic> data;
  const SDUIDashboardGrid({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final items = data['items'] as List<dynamic>;
    return Row(
      children: items.map((item) {
        return Expanded(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 5),
            height: 120,
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _getIcon(item['icon']),
                  color: Color(int.parse(item['color'])),
                  size: 32,
                ),
                const SizedBox(height: 10),
                Text(
                  item['title'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'mood': return Icons.mood;
      case 'book': return Icons.book;
      default: return Icons.circle;
    }
  }
}

