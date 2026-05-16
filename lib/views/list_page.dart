import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';
import '../models/spaceflight_model.dart';
import '../theme/app_theme.dart';
import '../theme/font.dart';
import 'detail_page.dart';

class ListPage extends StatefulWidget {
  final String endpoint;
  final String menuTitle;

  const ListPage({Key? key, required this.endpoint, required this.menuTitle})
    : super(key: key);

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final ApiService _apiService = ApiService();
  late Future<List<SpaceflightItem>> _futureItems;

  @override
  void initState() {
    super.initState();
    _futureItems = _apiService.fetchItems(widget.endpoint);
  }

  // DINAMIS: Otomatis membaca bulan menjadi "Jan", "Feb", dsb memakai intl
  String _getMonth(String isoDate) {
    if (isoDate.isEmpty) return '-';
    try {
      final DateTime date = DateTime.parse(isoDate);
      return DateFormat('MMM').format(date); // Misal: "Oct"
    } catch (e) {
      return '-';
    }
  }

  // DINAMIS: Otomatis membaca angka tanggal
  String _getDay(String isoDate) {
    if (isoDate.isEmpty) return '-';
    try {
      final DateTime date = DateTime.parse(isoDate);
      return DateFormat('d').format(date); // Misal: "24"
    } catch (e) {
      return '-';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLight,
      extendBody: true, // Membiarkan body menembus navbar
      body: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: AppColors.surfaceWhite,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            size: 16,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                  ),
                  const CircleAvatar(
                    radius: 18,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/150?img=11',
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Spaceflight ${widget.menuTitle}', style: AppFont.h1),
                  const SizedBox(height: 4),
                  Text(
                    'Latest updates from the cosmos.',
                    style: AppFont.body.copyWith(fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: FutureBuilder<List<SpaceflightItem>>(
                future: _futureItems,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryBlack,
                      ),
                    );
                  } else if (snapshot.hasError) {
                    return Center(
                      child: Text('Terjadi kesalahan: ${snapshot.error}'),
                    );
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return const Center(
                      child: Text('Tidak ada data ditemukan.'),
                    );
                  }

                  final items = snapshot.data!;
                  return ListView.builder(
                    padding: const EdgeInsets.only(
                      left: 24.0,
                      right: 24.0,
                      top: 8.0,
                      bottom: 100.0,
                    ), // Padding ekstra bawah
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      return _buildFeedCard(items[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(
            left: 24,
            right: 24,
            bottom: 24,
          ), // Tampilan navbar melayang
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(40),
              boxShadow: AppStyles.floatingNavShadow,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavIcon(context, Icons.home_outlined, 'Home', false, ''),
                _buildNavIcon(
                  context,
                  Icons.newspaper_rounded,
                  'News',
                  widget.menuTitle == 'News',
                  'articles',
                ),
                _buildNavIcon(
                  context,
                  Icons.article_rounded,
                  'Blog',
                  widget.menuTitle == 'Blog',
                  'blogs',
                ),
                _buildNavIcon(
                  context,
                  Icons.bar_chart_rounded,
                  'Reports',
                  widget.menuTitle == 'Reports' || widget.menuTitle == 'Report',
                  'reports',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeedCard(SpaceflightItem item) {
    return Container(
      height: 480,
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: AppColors.primaryBlack,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          DarkGradientOverlay(
            child: CachedNetworkImage(
              imageUrl: item.imageUrl,
              fit: BoxFit.cover,
              placeholder: (context, url) =>
                  Container(color: AppColors.primaryBlack),
              errorWidget: (context, url, error) =>
                  const Icon(Icons.image_not_supported, color: Colors.white54),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Spacer(),
                    Text(
                      'SPACE ${widget.menuTitle.toUpperCase()}',
                      style: AppFont.h3.copyWith(
                        color: Colors.white70,
                        letterSpacing: 2,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          Text(
                            _getMonth(item.publishedAt),
                            style: AppFont.caption.copyWith(
                              color: Colors.white,
                              fontSize: 11,
                            ),
                          ),
                          Text(
                            _getDay(item.publishedAt),
                            style: AppFont.h3.copyWith(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                Text(
                  item.title,
                  style: AppFont.h1.copyWith(color: Colors.white, height: 1.1),
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Text(
                  item.summary,
                  style: AppFont.body.copyWith(color: Colors.white70),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildTagChip(item.newsSite),
                    const SizedBox(width: 8),
                    _buildTagChip(widget.menuTitle),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailPage(
                            id: item.id,
                            endpoint: widget.endpoint,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'Read More',
                      style: AppFont.buttonText.copyWith(
                        color: AppColors.primaryBlack,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTagChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Text(
        label,
        style: AppFont.caption.copyWith(
          color: Colors.white,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildNavIcon(
    BuildContext context,
    IconData icon,
    String label,
    bool isActive,
    String endpoint,
  ) {
    return GestureDetector(
      onTap: () {
        if (label == 'Home') {
          Navigator.popUntil(context, (route) => route.isFirst);
        } else if (!isActive) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ListPage(endpoint: endpoint, menuTitle: label),
            ),
          );
        }
      },
      child: isActive
          ? Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.primaryBlack,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Icon(Icons.circle, color: Colors.white, size: 6),
                  const SizedBox(width: 8),
                  Text(label, style: AppFont.buttonText.copyWith(fontSize: 12)),
                ],
              ),
            )
          : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, color: AppColors.textSecondary, size: 22),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: AppFont.caption.copyWith(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
    );
  }
}
