import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sih/services/dataset_reader_service.dart';
import 'package:sih/ui/results/results_screen.dart';
import 'package:sih/ui/symptoms/multichoice_options.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:sih/ui/widgets/custom_appbar.dart';
import 'package:sih/ui/widgets/secondary_button.dart';

class SymptomsScreen extends StatefulWidget {
  const SymptomsScreen({super.key});

  @override
  State<SymptomsScreen> createState() => _SymptomsScreenState();
}

class _SymptomsScreenState extends State<SymptomsScreen> {
  var currentStep = 1;
  final totalSteps = 3;
  bool canContinue = false;

  DatasetReaderService datasetReaderService = DatasetReaderService();

  List<String> locations = [];
  List<String> selectedLocations = [];
  List<String> symptoms = [];
  List<String> selectedSymptoms = [];
  List<String> uniqueness = [];
  List<String> selectedUniqueness = [];

  List<String> predictedDiseases = [];

  void checkCanContinue() {
    switch (currentStep) {
      case 1:
        canContinue = selectedLocations.isNotEmpty;
      case 2:
        canContinue = selectedSymptoms.isNotEmpty;
      case 3:
        canContinue = selectedUniqueness.isNotEmpty;
      default:
        canContinue = false;
    }
  }

  Widget _contents() {
    switch (currentStep) {
      case 1:
        return MultiChoiceOptions(locations, selectedLocations, (index) {
          setState(() {
            if (selectedLocations.contains(locations[index])) {
              selectedLocations.remove(locations[index]);
            } else {
              selectedLocations.add(locations[index]);
            }
          });
        });
      case 2:
        return MultiChoiceOptions(symptoms, selectedSymptoms, (index) {
          setState(() {
            if (selectedSymptoms.contains(symptoms[index])) {
              selectedSymptoms.remove(symptoms[index]);
            } else {
              selectedSymptoms.add(symptoms[index]);
            }
          });
        });
      case 3:
        return MultiChoiceOptions(uniqueness, selectedUniqueness, (index) {
          setState(() {
            if (selectedUniqueness.contains(uniqueness[index])) {
              selectedUniqueness.remove(uniqueness[index]);
            } else {
              selectedUniqueness.add(uniqueness[index]);
            }
          });
        });
      default:
        return const Text('Error');
    }
  }

  @override
  void initState() {
    super.initState();

    getLocations();
  }

  void getLocations() async {
    locations = (await datasetReaderService.getLocationsAffected())
        .map((e) => e.toString())
        .toList();
    log(locations.toString());
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    checkCanContinue();
    return Scaffold(
      extendBody: true,
      backgroundColor: bgColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset("assets/BG.png", fit: BoxFit.cover),
          Scaffold(
            appBar: const CustomAppBar(
              title: "Symptoms",
              leadingIcon: Icon(Iconsax.health),
            ),
            body: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 16,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Tell us about your condition",
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium!
                            .copyWith(fontSize: 18),
                      ),
                      Text(
                        '$currentStep/$totalSteps',
                        style: const TextStyle(color: Colors.grey),
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: _contents(),
                ),
                Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Divider(
                          height: 0.7,
                          thickness: 0.7,
                          color: dividerColor,
                        ),
                        const SizedBox(height: 12),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: SecondaryButton(
                            backgroundColor: canContinue
                                ? secondaryColor
                                : Colors.grey.withOpacity(0.5),
                            onPressed: canContinue
                                ? () async {
                                    Map locationFilteredDiseases =
                                        await datasetReaderService
                                            .filterDiseasesByLocation(
                                                selectedLocations);

                                    if (currentStep == 1) {
                                      log(locationFilteredDiseases.keys
                                          .toString());
                                      List collectedSymptoms =
                                          await datasetReaderService
                                              .getSymptoms(
                                                  locationFilteredDiseases);
                                      symptoms = collectedSymptoms
                                          .map((e) => e.toString())
                                          .toList();
                                      log(symptoms.toString());
                                    } else if (currentStep == 2) {
                                      Map symptomFilteredDiseases =
                                          await datasetReaderService
                                              .filterDiseasesBySymptoms(
                                                  locationFilteredDiseases,
                                                  selectedSymptoms);
                                      log(symptomFilteredDiseases.keys
                                          .toString());
                                      uniqueness = (await datasetReaderService
                                              .getUniqueness(
                                                  symptomFilteredDiseases))
                                          .map((e) => e.toString())
                                          .toList();
                                    } else if (currentStep == 3) {
                                      Map symptomFilteredDiseases =
                                          await datasetReaderService
                                              .filterDiseasesBySymptoms(
                                                  locationFilteredDiseases,
                                                  selectedSymptoms);
                                      log(symptomFilteredDiseases.keys
                                          .toString());
                                      predictedDiseases =
                                          await datasetReaderService
                                              .filterDiseasesByUniqueness(
                                                  symptomFilteredDiseases,
                                                  selectedUniqueness);
                                      log(predictedDiseases.toString());
                                    }
                                    setState(() {
                                      if (currentStep < totalSteps) {
                                        currentStep++;
                                      } else {
                                        print("Navigating to New Screen");
                                        Navigator.of(context).pushReplacement(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    ResultsScreen(
                                                        predictedDiseases)));
                                      }
                                    });
                                  }
                                : null,
                            child: Center(
                              child: Text(
                                currentStep < totalSteps ? 'Next' : 'Confirm',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                      color: Colors.white,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    )),
              ],
            ),
          )
        ],
      ),
    );
  }
}
