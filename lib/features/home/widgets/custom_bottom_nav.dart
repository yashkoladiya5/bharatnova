import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/constants.dart';
import '../providers/home_provider.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    final activeIndex = provider.activeBottomNavIndex;

    return BottomAppBar(
      color: Colors.white,
      shape: const CircularNotchedRectangle(),
      notchMargin: 6.0,
      elevation: 8.0,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      padding: EdgeInsets.zero,
      height: 60,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(
            child: Icon(
              activeIndex == 0 ? Icons.home : Icons.home_outlined,
              color: activeIndex == 0
                  ? AppColors.primary
                  : const Color(0xFFB0B3B8),
              size: 25,
            ),
            onTap: () => provider.selectBottomNav(0),
          ),
          _buildNavItem(
            child: Icon(
              Icons.search,
              color: activeIndex == 1
                  ? AppColors.primary
                  : const Color(0xFFB0B3B8),
              size: 25,
            ),
            onTap: () => provider.selectBottomNav(1),
          ),
          _buildNavItem(
            child: _buildBnLogo(activeIndex == 2),
            onTap: () => provider.selectBottomNav(2),
          ),
          const SizedBox(width: 56),
          _buildNavItem(
            child: _buildPlayIcon(activeIndex == 3),
            onTap: () => provider.selectBottomNav(3),
          ),
          _buildNavItem(
            child: Icon(
              activeIndex == 4
                  ? Icons.notifications
                  : Icons.notifications_none_outlined,
              color: activeIndex == 4
                  ? AppColors.primary
                  : const Color(0xFFB0B3B8),
              size: 25,
            ),
            onTap: () => provider.selectBottomNav(4),
          ),
          _buildProfileNavItem(
            imageUrl:
                'https://images.unsplash.com/photo-1539571696357-5a69c17a67c6?w=150',
            isActive: activeIndex == 5,
            onTap: () => provider.selectBottomNav(5),
          ),
        ],
      ),
    );
  }

  Widget _buildBnLogo(bool isActive) {
    final color = isActive ? AppColors.primary : const Color(0xFFB0B3B8);
    return SizedBox(
      width: 28,
      height: 24,
      child: Stack(
        children: [
          Positioned(
            left: 0,
            top: 0,
            child: Text(
              'B',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: color,
                height: 1.0,
              ),
            ),
          ),
          Positioned(
            left: 11,
            top: 0,
            child: Text(
              'N',
              style: TextStyle(
                fontFamily: 'serif',
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: color,
                height: 1.0,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlayIcon(bool isActive) {
    final color = isActive ? AppColors.primary : const Color(0xFFB0B3B8);
    return SizedBox(
      width: 25,
      height: 25,
      child: CustomPaint(
        painter: _PlayIconPainter(color: color),
      ),
    );
  }

  Widget _buildNavItem({
    required Widget child,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: SizedBox(
          height: double.infinity,
          child: Center(child: child),
        ),
      ),
    );
  }

  Widget _buildProfileNavItem({
    required String imageUrl,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        child: SizedBox(
          height: double.infinity,
          child: Center(
            child: Container(
              padding: const EdgeInsets.all(1.5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isActive
                      ? AppColors.primary
                      : const Color(0xFFD1D5DB),
                  width: 1.5,
                ),
              ),
              child: CircleAvatar(
                radius: 13,
                backgroundColor: AppColors.border,
                backgroundImage: NetworkImage(imageUrl),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlayIconPainter extends CustomPainter {
  final Color color;
  _PlayIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.8;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 1;
    canvas.drawCircle(center, radius, paint);

    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final trianglePath = Path();
    final double triLeft = size.width * 0.38;
    final double triRight = size.width * 0.72;
    final double triTop = size.height * 0.28;
    final double triBottom = size.height * 0.72;
    final double triMidY = size.height / 2;

    trianglePath.moveTo(triLeft, triTop);
    trianglePath.lineTo(triRight, triMidY);
    trianglePath.lineTo(triLeft, triBottom);
    trianglePath.close();

    canvas.drawPath(trianglePath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _PlayIconPainter oldDelegate) =>
      color != oldDelegate.color;
}
