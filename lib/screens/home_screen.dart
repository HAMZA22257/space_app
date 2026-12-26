import 'package:material_ui/material_ui.dart';
import 'package:space_app/data/planets_data.dart';
import 'package:space_app/widgets/circle_button.dart';
import 'package:space_app/widgets/red_button.dart';
import 'package:space_app/widgets/space_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  PageController pageController = PageController();
  int currentIndex = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  void goToNextPlanet() {
    if (currentIndex < planets.length - 1) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void goToPreviousPlanet() {
    if (currentIndex > 0) {
      pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Column(
        children: [
          SpaceHeader(
            title: 'Explore',
            subtitle: 'Which planet\nwould you like to explore?',
            height: screenHeight * 0.3,
          ),
          const SizedBox(height: 24),
          Expanded(
            child: PageView.builder(
              controller: pageController,
              itemCount: planets.length,
              onPageChanged: (index) {
                setState(() {
                  currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Image.asset(planets[index].image),
                );
              },
            ),
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CircleButton(
                  icon: Icons.arrow_back,
                  onPressed: goToPreviousPlanet,
                ),
                Text(
                  planets[currentIndex].name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                CircleButton(
                  icon: Icons.arrow_forward,
                  onPressed: goToNextPlanet,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: RedButton(
                text: 'Explore ${planets[currentIndex].name}',
                onPressed: () {
                  // send the selected planet to the details screen
                  Navigator.pushNamed(
                    context,
                    '/details',
                    arguments: planets[currentIndex],
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
