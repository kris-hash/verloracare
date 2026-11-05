import 'package:flutter/material.dart';
import 'package:verlora_care/data/notifier.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:verlora_care/views/pages2/analysis3_page.dart';
import 'package:verlora_care/views/pages2/progess2_page.dart';
import 'package:verlora_care/views/pages2/routine2_page.dart';

class NavbarWidget extends StatelessWidget {
  const NavbarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    const Color activeColor = Color(0xFF0F3823);
    const Color inactiveColor = Colors.grey;

    return ValueListenableBuilder<int>(
      valueListenable: selectedPageNotifier,
      builder: (context, selectedPage, child) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(10, 0, 10, 20),
          child: Container(
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 16,
                  spreadRadius: 4,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(40),
              child: NavigationBarTheme(
                data: NavigationBarThemeData(
                  backgroundColor: Colors.white,
                  indicatorColor: Colors.transparent,
                  height: 70,
                  labelTextStyle: WidgetStateProperty.resolveWith((states) {
                    final selected = states.contains(WidgetState.selected);
                    return GoogleFonts.inter(
                      fontSize: 10,
                      fontWeight: selected
                          ? FontWeight.w600
                          : FontWeight.normal,
                      color: selected ? activeColor : inactiveColor,
                    );
                  }),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: NavigationBar(
                    selectedIndex: selectedPage,
                    onDestinationSelected: (int value) {
                      if (value == 1) {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) => const Analysis3Page(),
                          ),
                        );
                      } else if (value == 2) {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) => const Routine2Page(),
                          ),
                        );
                      } else if (value == 3) {
                        Navigator.of(context, rootNavigator: true).push(
                          MaterialPageRoute(
                            builder: (context) => const Progess2Page(),
                          ),
                        );
                      } else {
                        selectedPageNotifier.value = value;
                      }
                    },
                    destinations: [
                      NavigationDestination(
                        icon: Image(
                          image: AssetImage(
                            selectedPage == 0
                                ? 'images/home icon2.png'
                                : 'images/home icon.png',
                          ),
                          width: 17,
                          height: 17,
                          color: selectedPage == 0
                              ? activeColor
                              : inactiveColor,
                        ),
                        label: 'Home',
                      ),
                      NavigationDestination(
                        icon: Image(
                          image: const AssetImage('images/scan.png'),
                          width: 17,
                          height: 17,
                          color: selectedPage == 1
                              ? activeColor
                              : inactiveColor,
                        ),
                        label: 'Analysis',
                      ),
                      NavigationDestination(
                        icon: Image(
                          image: const AssetImage('images/routine icon.png'),
                          width: 17,
                          height: 17,
                          color: selectedPage == 2
                              ? activeColor
                              : inactiveColor,
                        ),
                        label: 'Routine',
                      ),
                      NavigationDestination(
                        icon: Image(
                          image: AssetImage(
                            selectedPage == 3
                                ? 'images/progress icon.png'
                                : 'images/progress.png',
                          ),
                          width: 17,
                          height: 17,
                          color: selectedPage == 3
                              ? activeColor
                              : inactiveColor,
                        ),
                        label: 'Progress',
                      ),
                      NavigationDestination(
                        icon: Image(
                          image: AssetImage(
                            selectedPage == 4
                                ? 'images/person icon.png'
                                : 'images/person.png',
                          ),
                          width: 17,
                          height: 17,
                          color: selectedPage == 4
                              ? activeColor
                              : inactiveColor,
                        ),
                        label: 'Profile',
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
