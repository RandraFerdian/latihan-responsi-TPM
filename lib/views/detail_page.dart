import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:intl/intl.dart';
import '../services/api_service.dart';
import '../models/spaceflight_model.dart';
import '../theme/app_theme.dart';
import '../theme/font.dart';

class DetailPage extends StatefulWidget {
  final int id;
  final String endpoint;

  const DetailPage({Key? key, required this.id, required this.endpoint})
    : super(key: key);

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final ApiService _apiService = ApiService();
  late Future<SpaceflightItem> _futureDetail;

  @override
  void initState() {
    super.initState();
    _futureDetail = _apiService.fetchDetail(widget.endpoint, widget.id);
  }

  String _formatDateFull(String isoDate) {
    if (isoDate.isEmpty) return 'No Date';
    try {
      return DateFormat('MMMM d, yyyy').format(DateTime.parse(isoDate));
    } catch (e) {
      return isoDate.split('T')[0];
    }
  }

  Future<void> _launchInBrowser(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal membuka link artikel')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceWhite,
      extendBody: true, // Biarkan artikel di-scroll hingga dasar
      body: FutureBuilder<SpaceflightItem>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: AppColors.primaryBlack),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Terjadi kesalahan:\n${snapshot.error}',
                style: AppFont.body,
                textAlign: TextAlign.center,
              ),
            );
          } else if (!snapshot.hasData) {
            return Center(
              child: Text('Data tidak ditemukan', style: AppFont.body),
            );
          }

          final item = snapshot.data!;

          return Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).size.height * 0.45,
                child: CachedNetworkImage(
                  imageUrl: item.imageUrl,
                  fit: BoxFit.cover,
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.backgroundLight,
                    child: const Icon(
                      Icons.broken_image,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              SingleChildScrollView(
                child: Column(
                  children: [
                    SizedBox(height: MediaQuery.of(context).size.height * 0.38),
                    Container(
                      width: double.infinity,
                      // Padding bawah dilebarkan (120) supaya konten tidak tertutup tombol baca
                      padding: const EdgeInsets.fromLTRB(24, 32, 24, 120),
                      decoration: const BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.backgroundLight,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              item.newsSite.toUpperCase(),
                              style: AppFont.h3.copyWith(
                                fontSize: 11,
                                color: AppColors.textSecondary,
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            item.title,
                            style: AppFont.h1.copyWith(
                              fontSize: 26,
                              letterSpacing: -0.5,
                              height: 1.2,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_month_rounded,
                                size: 16,
                                color: AppColors.textSecondary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _formatDateFull(item.publishedAt),
                                style: AppFont.caption.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 24),
                            child: Divider(
                              color: AppColors.borderLight,
                              height: 1,
                            ),
                          ),
                          Text(
                            item.summary,
                            style: AppFont.body.copyWith(
                              fontSize: 16,
                              height: 1.8,
                              color: AppColors.textPrimary.withOpacity(0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 16,
                left: 24,
                child: GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite,
                      shape: BoxShape.circle,
                      boxShadow: AppStyles.softShadow,
                    ),
                    child: const Padding(
                      padding: EdgeInsets.only(left: 6.0),
                      child: Icon(
                        Icons.arrow_back_ios,
                        size: 18,
                        color: AppColors.primaryBlack,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
      // TOMBOL FLOATING BACA ARTIKEL
      bottomNavigationBar: FutureBuilder<SpaceflightItem>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox.shrink();
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(left: 24, right: 24, bottom: 24),
              child: Container(
                height: 60,
                decoration: BoxDecoration(
                  boxShadow: AppStyles.floatingNavShadow,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlack,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () => _launchInBrowser(snapshot.data!.url),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Read Full Article',
                        style: AppFont.buttonText.copyWith(fontSize: 16),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.open_in_new_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
