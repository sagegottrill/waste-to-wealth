import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ScheduleScreen extends StatefulWidget {
  const ScheduleScreen({super.key});

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  int _selectedDateIndex = 0;
  int _selectedTypeIndex = -1;
  int _selectedTimeIndex = -1;

  final List<String> _wasteTypes = [
    'PLASTIC',
    'ORGANIC',
    'GLASS',
    'PAPER',
    'E-WASTE',
    'METAL',
  ];

  final List<IconData> _typeIcons = [
    LucideIcons.flaskConical,
    LucideIcons.apple,
    LucideIcons.wine,
    LucideIcons.file,
    LucideIcons.cpu,
    LucideIcons.hammer,
  ];

  final List<String> _timeSlots = ['09:00', '11:00', '14:00', '16:00'];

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
          'SCHEDULE',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Date Selector (Technical Strip)
            FadeInDown(
              child: Text(
                'DATE SELECTOR',
                style: GoogleFonts.manrope(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 15),

            FadeInRight(
              child: SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 7,
                  itemBuilder: (context, index) {
                    final isSelected = _selectedDateIndex == index;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedDateIndex = index),
                      child: Container(
                        width: 70,
                        margin: const EdgeInsets.only(right: 15),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? theme.primaryColor
                              : Colors.transparent,
                          border: Border.all(
                            color: isSelected
                                ? theme.primaryColor
                                : Colors.white.withOpacity(0.1),
                          ),
                          borderRadius: BorderRadius.circular(
                            4,
                          ), // Angular/Industrial
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              [
                                'MON',
                                'TUE',
                                'WED',
                                'THU',
                                'FRI',
                                'SAT',
                                'SUN',
                              ][index],
                              style: GoogleFonts.manrope(
                                color: isSelected
                                    ? Colors.black
                                    : Colors.white.withOpacity(0.5),
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${10 + index}',
                              style: GoogleFonts.syne(
                                color: isSelected ? Colors.black : Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 40),

            FadeInDown(
              delay: const Duration(milliseconds: 200),
              child: Text(
                'WASTE CLASS',
                style: GoogleFonts.manrope(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 15),

            // Waste Grid (Industrial Cards)
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.9,
              ),
              itemCount: _wasteTypes.length,
              itemBuilder: (context, index) {
                final isSelected = _selectedTypeIndex == index;
                return FadeInUp(
                  delay: Duration(milliseconds: 200 + (index * 50)),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTypeIndex = index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? theme.primaryColor.withOpacity(0.1)
                            : Colors.white.withOpacity(0.02),
                        border: Border.all(
                          color: isSelected
                              ? theme.primaryColor
                              : Colors.white.withOpacity(0.1),
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _typeIcons[index],
                            color: isSelected
                                ? theme.primaryColor
                                : Colors.white,
                            size: 28,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _wasteTypes[index],
                            style: GoogleFonts.manrope(
                              color: isSelected
                                  ? theme.primaryColor
                                  : Colors.white.withOpacity(0.7),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 40),

            FadeInDown(
              delay: const Duration(milliseconds: 400),
              child: Text(
                'TIME WINDOW',
                style: GoogleFonts.manrope(
                  color: Colors.white.withOpacity(0.5),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ),
            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: List.generate(_timeSlots.length, (index) {
                final isSelected = _selectedTimeIndex == index;
                return FadeInUp(
                  delay: Duration(milliseconds: 500 + (index * 50)),
                  child: GestureDetector(
                    onTap: () => setState(() => _selectedTimeIndex = index),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.white : Colors.transparent,
                        border: Border.all(
                          color: isSelected
                              ? Colors.white
                              : Colors.white.withOpacity(0.2),
                        ),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: Text(
                        _timeSlots[index],
                        style: GoogleFonts.syne(
                          color: isSelected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),

            const SizedBox(height: 40),

            FadeInUp(
              delay: const Duration(milliseconds: 700),
              child: Container(
                width: double.infinity,
                height: 60,
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(8), // Slight angular
                ),
                child: Center(
                  child: Text(
                    'CONFIRM / SCHEDULE',
                    style: GoogleFonts.manrope(
                      color: Colors.black,
                      fontSize: 14,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1,
                    ),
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
