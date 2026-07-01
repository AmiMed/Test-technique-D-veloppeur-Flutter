import 'package:flutter/material.dart';
import '../../../core/constants/app_spacing.dart';
import '../../widgets/common/section_header.dart';

// Un widget qui affiche un carrousel de vidéos avec un titre, une durée et un bouton de lecture.
class VideoCarousel extends StatelessWidget {
  const VideoCarousel({super.key});

  //  Liste de vidéos factices pour le carrousel
  final List<Map<String, String>> _fakeVideos = const [
    {'title': 'Comment la BCE impacte vos placements', 'duration': '04:32'},
    {'title': 'Bitcoin : analyse technique du jour', 'duration': '06:15'},
    {'title': 'Immobilier : faut-il acheter en 2024 ?', 'duration': '08:45'},
    {'title': 'Bourse de Paris : les valeurs à suivre', 'duration': '03:20'},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xl),
      child: Column(
        children: [
          SectionHeader(
            title: 'Les vidéos du Revenu',
            onSeeAll: () {},
          ),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 180,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: _fakeVideos.length,
              separatorBuilder: (_, __) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, index) {
                final video = _fakeVideos[index];
                return GestureDetector(
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Lecture : ${video['title']}')),
                    );
                  },
                  child: Container(
                    width: 260,
                    decoration: BoxDecoration(
                      color: Colors.black87,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Stack(
                      children: [
                        const Center(
                          child: Icon(Icons.video_library, size: 40, color: Colors.white24),
                        ),
                        Center(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.play_arrow, color: Colors.white, size: 30),
                          ),
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.6),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              video['duration']!,
                              style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                        Positioned(
                          left: 12,
                          right: 12,
                          bottom: 12,
                          child: Text(
                            video['title']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}