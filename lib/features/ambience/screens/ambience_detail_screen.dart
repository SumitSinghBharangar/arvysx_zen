import 'package:arvysx_zen/data/models/ambience_model.dart';
import 'package:arvysx_zen/features/player/player_provider.dart';
import 'package:arvysx_zen/features/player/player_screen.dart';
import 'package:arvysx_zen/features/player/widgets/mini_player.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
// We will create this next

class AmbienceDetailsScreen extends StatelessWidget {
  final Ambience ambience;

  const AmbienceDetailsScreen({super.key, required this.ambience});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              // 1. Premium Expandable Image (Hero)
              SliverAppBar(
                expandedHeight: 300.0,
                pinned: true,
                backgroundColor: const Color(0xFFF4F6F8),
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: ambience.id,
                    child: Image.asset(ambience.imageAsset, fit: BoxFit.cover),
                  ),
                ),
                leading: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.white,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),

              // 2. Details Content
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title & Tag
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            ambience.title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF2D3142),
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE0E5EC),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              ambience.tag.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4F5D75),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      // Duration
                      Row(
                        children: [
                          const Icon(Icons.timer, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text(
                            "${(ambience.durationSec / 60).round()} minutes",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      // Description
                      Text(
                        ambience.description,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.5,
                          color: Color(0xFF4F5D75),
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Sensory Recipe Chips
                      const Text(
                        "Sensory Recipe",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF2D3142),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ambience.sensoryChips.map((chip) {
                          return Chip(
                            label: Text(chip),
                            backgroundColor: Colors.white,
                            surfaceTintColor: Colors.white,
                            side: BorderSide(color: Colors.grey.shade300),
                            labelStyle: const TextStyle(
                              color: Color(0xFF4F5D75),
                            ),
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 100), // Space for floating button
                    ],
                  ),
                ),
              ),
            ],
          ),

          const Positioned(left: 0, right: 0, bottom: 0, child: MiniPlayer()),
        ],
      ),

      // 3. Start Session Button (Floating)
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: () {
              // Start Session Logic
              final playerProvider = Provider.of<PlayerProvider>(
                context,
                listen: false,
              );
              playerProvider.startSession(ambience);

              // Navigate to Player Screen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PlayerScreen()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2D3142),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
            ),
            child: const Text(
              "Start Session",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}
