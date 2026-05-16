import 'package:flutter/material.dart';
import '../controllers/auth_controller.dart';
import '../theme/app_theme.dart';
import '../theme/font.dart';
import 'login_page.dart';
import 'list_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({Key? key}) : super(key: key);

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  final AuthController _authController = AuthController();
  String _username = '';

  @override
  void initState() {
    super.initState();
    _loadUsername();
  }

  void _loadUsername() async {
    String? savedUsername = await _authController.getLoggedUsername();
    if (savedUsername != null && savedUsername.isNotEmpty) {
      setState(() {
        _username = savedUsername;
      });
    }
  }

  void _logout() async {
    await _authController.logout();
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      extendBody: true, // PENTING: Membiarkan body menembus ke belakang navbar
      body: SafeArea(
        bottom: false, // Mematikan safearea bawah agar scroll bisa mentok
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 24.0, 24.0, 12.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(16),
                  border: AppStyles.outlineBorder,
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundImage: NetworkImage(
                        'https://i.pravatar.cc/150?img=11',
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Welcome back', style: AppFont.caption),
                          Text(
                            _username,
                            style: AppFont.h2.copyWith(fontSize: 18),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(
                        Icons.logout_rounded,
                        color: Colors.redAccent,
                        size: 22,
                      ),
                      tooltip: 'Logout',
                      onPressed: _logout,
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                // Tambahkan padding bawah ekstra (100) agar tidak tertutup navbar mengambang
                padding: const EdgeInsets.only(
                  left: 24.0,
                  right: 24.0,
                  bottom: 100.0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 12),
                    Text('Dashboard Overview', style: AppFont.h1),
                    const SizedBox(height: 8),
                    Text(
                      'Access your primary practicum resources, latest updates, and analytical reports from this central hub.',
                      style: AppFont.body.copyWith(fontSize: 14),
                    ),
                    const SizedBox(height: 32),
                    _buildDashboardCard(
                      context: context,
                      title: 'News',
                      subtitle: 'View updates ->',
                      icon: Icons.newspaper_rounded,
                      iconBgColor: AppColors.primaryBlack,
                      iconColor: AppColors.surfaceWhite,
                      endpoint: 'articles',
                      isFullWidth: true,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDashboardCard(
                            context: context,
                            title: 'Blog',
                            subtitle: 'Read articles ->',
                            icon: Icons.article_rounded,
                            iconBgColor: AppColors.borderLight,
                            iconColor: AppColors.textSecondary,
                            endpoint: 'blogs',
                            isFullWidth: false,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildDashboardCard(
                            context: context,
                            title: 'Reports',
                            subtitle: 'Analyze data ->',
                            icon: Icons.analytics_rounded,
                            iconBgColor: AppColors.borderLight,
                            iconColor: AppColors.textSecondary,
                            endpoint: 'reports',
                            isFullWidth: false,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      // NAVBAR MENGAMBANG
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: 24,
          ), // Margin luar
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(40), // Sangat membulat
              boxShadow: AppStyles.floatingNavShadow, // Panggil shadow lembut
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlack,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.home_filled,
                        color: Colors.white,
                        size: 18,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Home',
                        style: AppFont.buttonText.copyWith(fontSize: 12),
                      ),
                    ],
                  ),
                ),
                _buildBottomNavIcon(
                  Icons.newspaper_rounded,
                  'News',
                  'articles',
                ),
                _buildBottomNavIcon(Icons.article_rounded, 'Blog', 'blogs'),
                _buildBottomNavIcon(
                  Icons.bar_chart_rounded,
                  'Reports',
                  'reports',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavIcon(IconData icon, String label, String endpoint) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ListPage(endpoint: endpoint, menuTitle: label),
          ),
        );
      },
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 22),
          const SizedBox(height: 4),
          Text(
            label,
            style: AppFont.caption.copyWith(
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDashboardCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String endpoint,
    required bool isFullWidth,
  }) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                ListPage(endpoint: endpoint, menuTitle: title),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          borderRadius: BorderRadius.circular(20),
          border: AppStyles.outlineBorder,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: iconBgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            SizedBox(height: isFullWidth ? 24 : 16),
            Text(title, style: AppFont.h2),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: AppFont.body.copyWith(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityTile(String title, String time, IconData icon) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: const BoxDecoration(
          color: AppColors.backgroundLight,
          shape: BoxShape.circle,
        ),
        child: Icon(icon, size: 18, color: AppColors.textSecondary),
      ),
      title: Text(
        title,
        style: AppFont.h3.copyWith(letterSpacing: 0, fontSize: 14),
      ),
      subtitle: Text(time, style: AppFont.caption),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: AppColors.textSecondary,
      ),
    );
  }
}
