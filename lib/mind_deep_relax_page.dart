import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MindDeepRelaxPage extends StatelessWidget {
  const MindDeepRelaxPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Главное меню',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: false,
        child: Column(
          children: [
            // Status Bar
            Container(
              height: MediaQuery.of(context).padding.top,
              color: Colors.transparent,
              child: const StatusBar(),
            ),
            // Main Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Illustration Section
                    _buildIllustration(),
                    
                    const SizedBox(height: 20),
                    
                    // Content Section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Author
                          const Text(
                            'Peter Mach',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          
                          // Title
                          const Text(
                            'Mind Deep Relax',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 16),
                          
                          // Description
                          const Text(
                            'Join the Community as we prepare over 33 days to relax and feel joy with the mind and happnies session across the World.',
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 16,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 24),
                          
                          // Play Next Session Button
                          Container(
                            width: double.infinity,
                            height: 56,
                            decoration: BoxDecoration(
                              color: const Color(0xFF4DD0E1), // Teal/Turquoise
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: const [
                                Icon(
                                  Icons.play_arrow,
                                  color: Colors.white,
                                  size: 28,
                                ),
                                SizedBox(width: 8),
                                Text(
                                  'Play Next Session',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          
                          // Sessions List
                          _buildSessionItem(
                            'Sweet Memories',
                            'December 29 Pre-Launch',
                            Colors.blue,
                          ),
                          const SizedBox(height: 16),
                          _buildSessionItem(
                            'A Day Dream',
                            'December 29 Pre-Launch',
                            const Color(0xFF4DD0E1), // Teal
                          ),
                          const SizedBox(height: 16),
                          _buildSessionItem(
                            'Mind Explore',
                            'December 29 Pre-Launch',
                            Colors.orange,
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration() {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final height = width * 398 / 467; // Соотношение сторон из SVG
            
            return SizedBox(
              width: width,
              height: height,
              child: SvgPicture.asset(
                'lib/assets/mind_deep_relax_illustration.svg',
                fit: BoxFit.cover,
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSessionItem(String title, String subtitle, Color iconColor) {
    return Row(
      children: [
        // Icon
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            color: iconColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.play_arrow,
            color: Colors.white,
            size: 32,
          ),
        ),
        const SizedBox(width: 16),
        // Text
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        // Ellipsis
        const Icon(
          Icons.more_vert,
          color: Colors.grey,
          size: 24,
        ),
      ],
    );
  }
}

// Status Bar Widget
class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Text(
            '9:41',
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: [
              // Cellular signal
              Row(
                children: [
                  Container(width: 3, height: 4, color: Colors.black),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 6, color: Colors.black),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 8, color: Colors.black),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 10, color: Colors.black),
                ],
              ),
              const SizedBox(width: 6),
              // Wi-Fi icon
              CustomPaint(
                size: const Size(16, 12),
                painter: WiFiIconPainter(),
              ),
              const SizedBox(width: 6),
              // Battery
              Container(
                width: 24,
                height: 12,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black, width: 1.5),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Stack(
                  children: [
                    Container(
                      width: 20,
                      decoration: const BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(1),
                          bottomLeft: Radius.circular(1),
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 3,
                      child: Container(
                        width: 2,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(1),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Custom Painter for Meditation Scene
class MeditationScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    
    // Draw horizontal line separating sky and water
    paint.color = Colors.black.withOpacity(0.1);
    paint.strokeWidth = 2;
    canvas.drawLine(
      Offset(0, size.height * 0.6),
      Offset(size.width, size.height * 0.6),
      paint,
    );
    
    // Draw clouds
    paint.color = Colors.white;
    _drawCloud(canvas, size.width * 0.15, size.height * 0.15, 30);
    _drawCloud(canvas, size.width * 0.5, size.height * 0.1, 35);
    _drawCloud(canvas, size.width * 0.75, size.height * 0.2, 28);
    
    // Draw birds (V-shapes)
    paint.color = Colors.black;
    paint.strokeWidth = 2;
    paint.style = PaintingStyle.stroke;
    _drawBird(canvas, size.width * 0.2, size.height * 0.25);
    _drawBird(canvas, size.width * 0.4, size.height * 0.2);
    _drawBird(canvas, size.width * 0.65, size.height * 0.3);
    
    // Draw mountains/landmass on the right
    paint.color = const Color(0xFF424242); // Dark grey/blue
    paint.style = PaintingStyle.fill;
    final mountainPath = Path();
    mountainPath.moveTo(size.width * 0.7, size.height * 0.6);
    mountainPath.lineTo(size.width * 0.75, size.height * 0.4);
    mountainPath.lineTo(size.width * 0.8, size.height * 0.45);
    mountainPath.lineTo(size.width * 0.85, size.height * 0.35);
    mountainPath.lineTo(size.width * 0.9, size.height * 0.4);
    mountainPath.lineTo(size.width * 0.95, size.height * 0.5);
    mountainPath.lineTo(size.width, size.height * 0.6);
    mountainPath.lineTo(size.width * 0.7, size.height * 0.6);
    mountainPath.close();
    canvas.drawPath(mountainPath, paint);
    
    // Draw dock
    paint.color = const Color(0xFF424242); // Dark grey/blue
    final dockPath = Path();
    dockPath.moveTo(size.width * 0.3, size.height * 0.6);
    dockPath.lineTo(size.width * 0.5, size.height * 0.95);
    dockPath.lineTo(size.width * 0.7, size.height * 0.6);
    dockPath.close();
    canvas.drawPath(dockPath, paint);
    
    // Draw dock posts
    paint.color = const Color(0xFF616161); // Lighter grey for posts
    final postWidth = 8.0;
    final postHeight = 40.0;
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.35, size.height * 0.6, postWidth, postHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.45, size.height * 0.6, postWidth, postHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.55, size.height * 0.6, postWidth, postHeight),
      paint,
    );
    canvas.drawRect(
      Rect.fromLTWH(size.width * 0.65, size.height * 0.6, postWidth, postHeight),
      paint,
    );
    
    // Draw person
    final personX = size.width * 0.5;
    final personY = size.height * 0.75;
    
    // Head
    paint.color = const Color(0xFFFFB74D); // Skin tone
    canvas.drawCircle(Offset(personX, personY - 25), 12, paint);
    
    // Dark hair
    paint.color = Colors.black87;
    final hairPath = Path();
    hairPath.addArc(
      Rect.fromCenter(
        center: Offset(personX, personY - 30),
        width: 20,
        height: 15,
      ),
      math.pi,
      math.pi,
    );
    canvas.drawPath(hairPath, paint);
    
    // Headphones
    paint.color = Colors.black87;
    paint.strokeWidth = 3;
    paint.style = PaintingStyle.stroke;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(personX, personY - 25),
        width: 24,
        height: 18,
      ),
      0,
      math.pi,
      false,
      paint,
    );
    
    // White hoodie
    paint.color = Colors.white;
    paint.style = PaintingStyle.fill;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(personX, personY - 5),
          width: 28,
          height: 40,
        ),
        const Radius.circular(4),
      ),
      paint,
    );
    
    // Hood
    final hoodPath = Path();
    hoodPath.moveTo(personX - 12, personY - 15);
    hoodPath.quadraticBezierTo(
      personX,
      personY - 30,
      personX + 12,
      personY - 15,
    );
    hoodPath.lineTo(personX + 12, personY - 5);
    hoodPath.lineTo(personX - 12, personY - 5);
    hoodPath.close();
    canvas.drawPath(hoodPath, paint);
    
    // Dark grey/black pants
    paint.color = const Color(0xFF424242);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(personX, personY + 20),
          width: 24,
          height: 30,
        ),
        const Radius.circular(3),
      ),
      paint,
    );
    
    // Arms behind back
    paint.color = Colors.white;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(personX - 18, personY, 6, 25),
        const Radius.circular(3),
      ),
      paint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(personX + 12, personY, 6, 25),
        const Radius.circular(3),
      ),
      paint,
    );
    
    // Draw reeds/grass on left
    paint.color = const Color(0xFF4CAF50); // Green
    _drawReeds(canvas, size.width * 0.15, size.height * 0.65, 5);
    
    // Draw seagull
    paint.color = Colors.white;
    paint.style = PaintingStyle.fill;
    // Seagull body
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.75, size.height * 0.7),
        width: 20,
        height: 12,
      ),
      paint,
    );
    // Seagull wings (grey)
    paint.color = Colors.grey[400]!;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.75, size.height * 0.68),
        width: 24,
        height: 8,
      ),
      paint,
    );
    // Orange beak
    paint.color = Colors.orange;
    final beakPath = Path();
    beakPath.moveTo(size.width * 0.8, size.height * 0.7);
    beakPath.lineTo(size.width * 0.85, size.height * 0.68);
    beakPath.lineTo(size.width * 0.85, size.height * 0.72);
    beakPath.close();
    canvas.drawPath(beakPath, paint);
    // Orange legs
    paint.strokeWidth = 2;
    paint.style = PaintingStyle.stroke;
    canvas.drawLine(
      Offset(size.width * 0.75, size.height * 0.76),
      Offset(size.width * 0.75, size.height * 0.8),
      paint,
    );
    canvas.drawLine(
      Offset(size.width * 0.78, size.height * 0.76),
      Offset(size.width * 0.78, size.height * 0.8),
      paint,
    );
    
    // Light grey patch under seagull
    paint.color = Colors.grey[300]!;
    paint.style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.75, size.height * 0.8),
        width: 16,
        height: 8,
      ),
      paint,
    );
    
    // Draw reeds/grass on right
    _drawReeds(canvas, size.width * 0.85, size.height * 0.65, 4);
  }
  
  void _drawCloud(Canvas canvas, double x, double y, double size) {
    final paint = Paint()..color = Colors.white;
    canvas.drawCircle(Offset(x, y), size * 0.3, paint);
    canvas.drawCircle(Offset(x + size * 0.25, y), size * 0.35, paint);
    canvas.drawCircle(Offset(x + size * 0.5, y), size * 0.3, paint);
    canvas.drawCircle(Offset(x + size * 0.25, y - size * 0.2), size * 0.25, paint);
  }
  
  void _drawBird(Canvas canvas, double x, double y) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawLine(
      Offset(x, y),
      Offset(x - 8, y - 8),
      paint,
    );
    canvas.drawLine(
      Offset(x, y),
      Offset(x + 8, y - 8),
      paint,
    );
  }
  
  void _drawReeds(Canvas canvas, double x, double y, int count) {
    final paint = Paint()
      ..color = const Color(0xFF4CAF50)
      ..style = PaintingStyle.fill;
    
    for (int i = 0; i < count; i++) {
      final reedX = x + (i * 8.0);
      final reedPath = Path();
      reedPath.moveTo(reedX, y);
      reedPath.quadraticBezierTo(
        reedX + 3,
        y - 15,
        reedX,
        y - 30,
      );
      reedPath.quadraticBezierTo(
        reedX - 3,
        y - 15,
        reedX,
        y,
      );
      canvas.drawPath(reedPath, paint);
    }
    
    // White reflection/base
    paint.color = Colors.white;
    canvas.drawOval(
      Rect.fromLTWH(x - 5, y - 5, count * 8.0 + 10, 10),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// WiFi Icon Painter
class WiFiIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    // Draw WiFi signal arcs
    final centerX = size.width / 2;
    final centerY = size.height;
    
    // Top arc
    final path1 = Path();
    path1.moveTo(centerX - 4, centerY - 2);
    path1.quadraticBezierTo(centerX, centerY - 6, centerX + 4, centerY - 2);
    canvas.drawPath(path1, paint);
    
    // Middle arc
    final path2 = Path();
    path2.moveTo(centerX - 6, centerY - 4);
    path2.quadraticBezierTo(centerX, centerY - 10, centerX + 6, centerY - 4);
    canvas.drawPath(path2, paint);
    
    // Bottom arc
    final path3 = Path();
    path3.moveTo(centerX - 8, centerY - 6);
    path3.quadraticBezierTo(centerX, centerY - 14, centerX + 8, centerY - 6);
    canvas.drawPath(path3, paint);
    
    // Dot at center
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(centerX, centerY - 1), 1.5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

