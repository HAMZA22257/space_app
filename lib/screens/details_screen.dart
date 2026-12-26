import 'package:flutter_3d_controller/flutter_3d_controller.dart';
import 'package:material_ui/material_ui.dart';
import 'package:space_app/models/planet.dart';
import 'package:space_app/utils/app_colors.dart';
import 'package:space_app/widgets/space_header.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Planet planet = ModalRoute.of(context)!.settings.arguments as Planet;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SpaceHeader(
              title: planet.name,
              subtitle: planet.title,
              height: screenHeight * 0.22,
              showBackButton: true,
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: screenHeight * 0.4,
              child: Flutter3DViewer(
                src: planet.model,
                progressBarColor: AppColors.red,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(
                    planet.about,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  buildInfo('Distance from Sun (km)', planet.distanceFromSun),
                  buildInfo('Length of Day (hours)', planet.lengthOfDay),
                  buildInfo(
                    'Orbital Period (Earth years)',
                    planet.orbitalPeriod,
                  ),
                  buildInfo('Radius (km)', planet.radius),
                  buildInfo('Mass (kg)', planet.mass),
                  buildInfo('Gravity (m/s²)', planet.gravity),
                  buildInfo('Surface Area (km²)', planet.surfaceArea),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // one line of the planet info
  Widget buildInfo(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
              decoration: TextDecoration.underline,
              decorationColor: AppColors.white,
            ),
          ),
          Text(
            ' : $value',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}
