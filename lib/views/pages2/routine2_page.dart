import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// One product step inside a routine (Morning / Evening / Weekly).
class RoutineStep {
  final String category; // e.g. "Serum"
  final String name; // product name
  final String note; // small grey text under the name
  final String image; // asset path
  final List<String> howTo; // bullet list inside "How to use"

  const RoutineStep({
    required this.category,
    required this.name,
    required this.note,
    required this.image,
    required this.howTo,
  });
}

class Routine2Page extends StatefulWidget {
  const Routine2Page({super.key});

  @override
  State<Routine2Page> createState() => _Routine2PageState();
}

class _Routine2PageState extends State<Routine2Page> {
  String activeRoutineTab = 'Morning';
  int selectedDay = 1;

  // Remember which steps are ticked / collapsed. Key = "<tab>-<index>".
  final Set<String> _checked = {};
  final Set<String> _collapsed = {};

  // How many "How to use" lines stay visible when collapsed.
  static const int _collapsedLines = 2;

  // TODO: replace the image paths with your own product images.
  static const String _img =
      'images/La Roche-Posay Vitamin C Serum Bottle 2.png';

  // ---------------------------------------------------------------------------
  // CONTENT FOR EACH TAB: edit / add / remove steps here.
  // ---------------------------------------------------------------------------
  static const Map<String, List<RoutineStep>> _routines = {
    'Morning': [
      RoutineStep(
        category: 'Serum',
        name: 'TIAM Vita B3 Source\nSerum, 30ml',
        note: 'Use before washing face\nAM Only',
        image: _img,
        howTo: [
          'Wet your face with lukewarm water',
          'Apply a small amount of cleanser to your\nhands and work into a gentle lather.',
          'Massage the cleanser onto your face in a\ncircular motion, avoiding the eye area.',
          'Rinse thoroughly with water',
          'Pat your face with a clean towel.',
        ],
      ),
    ],
    'Evening': [
      RoutineStep(
        category: 'Liquid',
        name: 'Use after washing face',
        note: 'PM Only',
        image: "images/Anua Heartleaf 77+ Toner Set 1.png",
        howTo: [
          'Wet your face with lukewarm water',
          'Work a small amount of cleanser into a\nlather between your palms.',
          'Massage onto your face in circular motions,\navoiding the eye area.',
          'Rinse thoroughly with water',
          'Pat your face dry with a clean towel.',
        ],
      ),
      RoutineStep(
        category: 'Gel',
        name: 'Use after Anua toner',
        note: 'PM Only',
        image: "images/Aloe Vera Gel Bottle with Water Splash 2.png",
        howTo: [
          'After applying Toner to the face use this',
          'Apply an amount of gel to your\n hands and work into a gentle lather to\nthe face',
          'Massage the gel onto your face,till face\nabsorbs properly',
          'Do not rinse with water',
        ],
      ),
    ],
    'Weekly': [
      RoutineStep(
        category: 'Serum',
        name: 'Use after washing face',
        note: 'PM Only',
        image: _img,
        howTo: [
          'Cleanse your face and pat it dry',
          'Apply a few drops to a cotton pad',
          'Sweep gently across your face, avoiding\nthe eye area.',
          'Do not rinse off',
          'Always apply sunscreen the next morning',
        ],
      ),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final steps = _routines[activeRoutineTab] ?? const <RoutineStep>[];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6F6),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 80),
              Text(
                'Routine',
                style: GoogleFonts.inter(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  height: 1.2,
                  color: const Color(0xFF113322),
                ),
              ),
              const SizedBox(height: 20),

              // ---------- Scan info card ----------
              Container(
                width: double.infinity,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: Container(
                        width: 55,
                        height: 65,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Image(
                          image: AssetImage('images/Frame 73.png'),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 10),
                        Text(
                          'Scan Date: 12th jun,2026 | 12:00PM',
                          style: GoogleFonts.inter(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            height: 1.2,
                            color: const Color(0xFF113322),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              'Goal:',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: const Color(0xFF113322),
                              ),
                            ),
                            const SizedBox(width: 2),
                            Text(
                              'Post acne,black spots,pimples.',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            Text(
                              'Budget: \$',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: const Color(0xFF113322),
                              ),
                            ),
                            Text(
                              '70',
                              style: GoogleFonts.inter(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                height: 1.2,
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              // ---------- Day selector + tabs ----------
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: List.generate(7, (index) {
                            int dayNumber = index + 1;
                            bool isActive = selectedDay == dayNumber;

                            final List<String> weekdays = [
                              'Mon',
                              'Tue',
                              'Wed',
                              'Thu',
                              'Fri',
                              'Sat',
                              'Sun',
                            ];
                            String dayLabel = weekdays[index % 7];

                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  selectedDay = dayNumber;
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(right: 10),
                                width: 50,
                                height: 65,
                                decoration: BoxDecoration(
                                  color: isActive
                                      ? const Color(0xFF113322)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const SizedBox(height: 10),
                                    Text(
                                      dayLabel,
                                      style: GoogleFonts.inclusiveSans(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                        color: isActive
                                            ? Colors.white
                                            : const Color(0xFF113322),
                                      ),
                                    ),
                                    const SizedBox(height: 15),
                                    Text(
                                      '$dayNumber',
                                      style: GoogleFonts.inclusiveSans(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        height: 1.2,
                                        color: isActive
                                            ? Colors.white
                                            : const Color(0xFF113322),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: ['Morning', 'Evening', 'Weekly'].map((
                          tabName,
                        ) {
                          bool isActive = activeRoutineTab == tabName;

                          IconData getTabIcon() {
                            switch (tabName) {
                              case 'Morning':
                                return Icons.wb_sunny_rounded;
                              case 'Evening':
                                return Icons.nightlight;
                              case 'Weekly':
                                return Icons.calendar_month_rounded;
                              default:
                                return Icons.wb_sunny_rounded;
                            }
                          }

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                activeRoutineTab = tabName;
                              });
                            },
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: 80,
                              height: 25,
                              decoration: BoxDecoration(
                                color: isActive
                                    ? const Color(0xFFE8F5E9)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isActive
                                      ? const Color(0xFF81C784)
                                      : Colors.transparent,
                                  width: 1,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    getTabIcon(),
                                    size: 10,
                                    color: isActive
                                        ? const Color(0xFF0F3823)
                                        : Colors.grey,
                                  ),
                                  const SizedBox(width: 3),
                                  Text(
                                    tabName,
                                    style: GoogleFonts.inter(
                                      fontSize: 9,
                                      fontWeight: isActive
                                          ? FontWeight.w600
                                          : FontWeight.normal,
                                      color: isActive
                                          ? const Color(0xFF0F3823)
                                          : Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              // ---------- Steps for the selected tab ----------
              for (int i = 0; i < steps.length; i++) _buildStep(steps[i], i),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // One step: "Step N" + checkbox row, then the product card.
  // ---------------------------------------------------------------------------
  Widget _buildStep(RoutineStep step, int index) {
    final key = '$activeRoutineTab-$index';
    final bool isChecked = _checked.contains(key);
    final bool isExpanded = !_collapsed.contains(key);
    final bool canCollapse = step.howTo.length > _collapsedLines;
    final List<String> visibleLines = isExpanded
        ? step.howTo
        : step.howTo.take(_collapsedLines).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header row
        Row(
          children: [
            const SizedBox(width: 10),
            Text(
              'Step ${index + 1}',
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                height: 1.2,
                color: const Color(0xFF113322),
              ),
            ),
            const Spacer(),
            Checkbox(
              side: BorderSide(color: Colors.grey.shade400, width: 1),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
              fillColor: WidgetStateProperty.resolveWith<Color>((states) {
                if (states.contains(WidgetState.selected)) {
                  return const Color(0xFF113322);
                }
                return Colors.grey.shade300;
              }),
              value: isChecked,
              onChanged: (bool? value) {
                setState(() {
                  if (value == true) {
                    _checked.add(key);
                  } else {
                    _checked.remove(key);
                  }
                });
              },
            ),
          ],
        ),

        // Product card
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
          child: Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    step.category,
                    style: GoogleFonts.inclusiveSans(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      children: [
                        Image(image: AssetImage(step.image)),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                step.name,
                                style: GoogleFonts.inter(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  height: 1.3,
                                  color: const Color(0xFF113322),
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                step.note,
                                style: GoogleFonts.inclusiveSans(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  height: 1.4,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),

                  // ---------- Collapsible "How to use" ----------
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header (always visible, tappable)
                        InkWell(
                          borderRadius: BorderRadius.circular(10),
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: canCollapse
                              ? () => setState(() {
                                  if (isExpanded) {
                                    _collapsed.add(key);
                                  } else {
                                    _collapsed.remove(key);
                                  }
                                })
                              : null,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            child: Row(
                              children: [
                                Text(
                                  'How to use',
                                  style: GoogleFonts.inclusiveSans(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFF113322),
                                  ),
                                ),
                                const Spacer(),
                                if (canCollapse)
                                  Icon(
                                    isExpanded
                                        ? Icons.keyboard_arrow_up
                                        : Icons.keyboard_arrow_down,
                                    color: const Color(0xFF113322),
                                  ),
                              ],
                            ),
                          ),
                        ),

                        // Collapsible body
                        ClipRect(
                          child: AnimatedSize(
                            duration: const Duration(seconds: 20),
                            curve: Curves.easeInOut,
                            alignment: Alignment.topCenter,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(30, 8, 20, 6),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  for (final line in visibleLines)
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 10,
                                      ),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 4,
                                            ),
                                            child: Container(
                                              width: 4,
                                              height: 4,
                                              decoration: const BoxDecoration(
                                                color: Color(0xFF113322),
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 5),
                                          Expanded(
                                            child: Text(
                                              line,
                                              style: GoogleFonts.inclusiveSans(
                                                fontSize: 9,
                                                fontWeight: FontWeight.w500,
                                                height: 1.3,
                                                color: const Color(0xFF113322),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
