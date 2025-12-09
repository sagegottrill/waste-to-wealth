import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'REWARDS',
          style: GoogleFonts.syne(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Points Header - Industrial Block
            FadeInDown(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: theme.primaryColor, // Electric Neon
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Column(
                  children: [
                    Icon(LucideIcons.trophy, color: Colors.black, size: 40),
                    const SizedBox(height: 10),
                    Text(
                      '1,240',
                      style: GoogleFonts.syne(
                        color: Colors.black,
                        fontSize: 60,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      'TOTAL ECO POINTS',
                      style: GoogleFonts.manrope(
                        color: Colors.black.withOpacity(0.7),
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 20),
                    LinearProgressIndicator(
                      value: 0.7,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation(Colors.black),
                      minHeight: 12,
                      borderRadius: BorderRadius.circular(0), // Sharp
                    ),
                    const SizedBox(height: 10),
                    Text(
                      '760 PTS TO GOLD TIER',
                      style: GoogleFonts.manrope(
                        color: Colors.black54,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 40),

            FadeInDown(
              delay: const Duration(milliseconds: 200),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'REDEEM',
                  style: GoogleFonts.manrope(
                    color: Colors.white.withOpacity(0.5),
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Rewards Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.8,
              children: [
                _buildRewardCard(
                  theme,
                  'AMAZON\nGIFT CARD',
                  '500 PTS',
                  LucideIcons.shoppingBag,
                  0,
                ),
                _buildRewardCard(
                  theme,
                  'CINEMA\nTICKET',
                  '300 PTS',
                  LucideIcons.ticket,
                  100,
                ),
                _buildRewardCard(
                  theme,
                  'FREE\nPICKUP',
                  '200 PTS',
                  LucideIcons.truck,
                  200,
                ),
                _buildRewardCard(
                  theme,
                  'DONATE\nCREDITS',
                  '100 PTS',
                  LucideIcons.heart,
                  300,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRewardCard(
    ThemeData theme,
    String title,
    String points,
    IconData icon,
    int delay,
  ) {
    return FadeInUp(
      delay: Duration(milliseconds: delay),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.02),
          border: Border.all(color: Colors.white.withOpacity(0.1)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 28),
            const SizedBox(height: 20),
            Text(
              title,
              style: GoogleFonts.manrope(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
                height: 1.5,
                letterSpacing: 1,
              ),
            ),
            const Spacer(),
            Text(
              points,
              style: GoogleFonts.syne(
                color: theme.primaryColor,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.white24),
              ),
              child: Center(
                child: Text(
                  'CLAIM',
                  style: GoogleFonts.manrope(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
