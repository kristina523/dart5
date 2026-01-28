import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MedinowSignInPage extends StatelessWidget {
  const MedinowSignInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF4DD0E1), 
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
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
            Expanded(
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  
                  const Text(
                    'medinow',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Meditate With Us!',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                  
                  const Spacer(flex: 1),
                  
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'Sign in with Apple',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        Container(
                          width: double.infinity,
                          height: 56,
                          decoration: BoxDecoration(
                            color: const Color(0xFF80DEEA), 
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'Continue with Email or Phone',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        
                        const Text(
                          'Continue With Google',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const Spacer(flex: 2),

                  Expanded(
                    flex: 3,
                    child: Container(
                      color: const Color(0xFF4DD0E1),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: LayoutBuilder(
                          builder: (context, constraints) {

                            final screenWidth = MediaQuery.of(context).size.width;
                            final svgAspectRatio = 284.34 / 377.48;
                            final svgWidth = screenWidth * 0.97; 
                            final svgHeight = svgWidth * svgAspectRatio;
                            
                            return SvgPicture.asset(
                              'lib/assets/medinow_illustration.svg',
                              width: svgWidth,
                              height: svgHeight,
                              fit: BoxFit.contain,
                              alignment: Alignment.bottomCenter,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: [
              Row(
                children: [
                  Container(width: 3, height: 4, color: Colors.white),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 6, color: Colors.white),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 8, color: Colors.white),
                  const SizedBox(width: 1),
                  Container(width: 3, height: 10, color: Colors.white),
                ],
              ),
              const SizedBox(width: 6),
              CustomPaint(
                size: const Size(16, 12),
                painter: WiFiIconPainterWhite(),
              ),
              const SizedBox(width: 6),
              Container(
                width: 24,
                height: 12,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 1.5),
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Stack(
                  children: [
                    Container(
                      width: 20,
                      decoration: const BoxDecoration(
                        color: Colors.white,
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
                          color: Colors.white,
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


class WiFiIconPainterWhite extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    
    final centerX = size.width / 2;
    final centerY = size.height;
    
    final path1 = Path();
    path1.moveTo(centerX - 4, centerY - 2);
    path1.quadraticBezierTo(centerX, centerY - 6, centerX + 4, centerY - 2);
    canvas.drawPath(path1, paint);
        final path2 = Path();
    path2.moveTo(centerX - 6, centerY - 4);
    path2.quadraticBezierTo(centerX, centerY - 10, centerX + 6, centerY - 4);
    canvas.drawPath(path2, paint);
    
    final path3 = Path();
    path3.moveTo(centerX - 8, centerY - 6);
    path3.quadraticBezierTo(centerX, centerY - 14, centerX + 8, centerY - 6);
    canvas.drawPath(path3, paint);
    
    paint.style = PaintingStyle.fill;
    canvas.drawCircle(Offset(centerX, centerY - 1), 1.5, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

