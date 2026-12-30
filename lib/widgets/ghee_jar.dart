import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class GheeJar extends StatelessWidget {
  const GheeJar({super.key, this.height = 128});

  final double height;

  @override
  Widget build(BuildContext context) {
    final width = height * 0.72;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: height * 0.12,
            left: width * 0.12,
            right: width * 0.12,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFD968), Color(0xFFE9A92F)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(height * 0.13),
                border: Border.all(color: const Color(0xFFC99027), width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF5B4620).withValues(alpha: 0.16),
                    blurRadius: 6,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: width * 0.72,
                  height: height * 0.4,
                  padding: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF8E3),
                    border: Border.all(color: const Color(0xFFD8B962)),
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'm',
                        style: TextStyle(
                          color: MithilaColors.maroon,
                          fontFamily: 'Lora',
                          fontWeight: FontWeight.bold,
                          fontSize: height * 0.105,
                          height: 0.9,
                        ),
                      ),
                      Text(
                        'Mithila\nGhee',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.black87,
                          fontFamily: 'Lora',
                          fontWeight: FontWeight.w600,
                          fontSize: height * 0.075,
                          height: 0.95,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: height * 0.08,
            child: Container(
              width: width * 0.58,
              height: height * 0.09,
              decoration: BoxDecoration(
                color: const Color(0xFFFFE18A),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: const Color(0xFFCA9B37)),
              ),
            ),
          ),
          Positioned(
            top: 0,
            child: Container(
              width: width * 0.78,
              height: height * 0.15,
              decoration: BoxDecoration(
                color: const Color(0xFF22513D),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(color: const Color(0xFF173B2C)),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  7,
                  (index) => Container(
                    width: 1,
                    margin: const EdgeInsets.symmetric(vertical: 3),
                    color: const Color(0xFF65836D),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
