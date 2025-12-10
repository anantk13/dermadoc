import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:sih/services/dataset_reader_service.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:sih/ui/widgets/basic_card.dart';
import 'package:sih/ui/widgets/custom_appbar.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen(
    this.predictedDiseases, {
    super.key,
  });

  final List<String> predictedDiseases;

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  DatasetReaderService datasetReaderService = DatasetReaderService();
  Map disease = {};
  String description = '';
  List remedies = [];
  List symptoms = [];
  bool isCommunicable = false;
  String commonName = '';
  String sciName = '';
  String duration = '';
  int confidence = 92;

  @override
  void initState() {
    super.initState();
    // TODO: Preprocess and get only one value
    getDisease();
  }

  void getDisease() async {
    disease =
        await datasetReaderService.getDisease(widget.predictedDiseases[0]);
    description = disease['Description'];
    remedies = disease['Remedies'];
    commonName = disease['CommonName'];
    sciName = disease['ScientificName'];
    symptoms = disease['Symptoms'];
    isCommunicable = disease['Communicable'];
    duration = disease['Duration'];
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: bgColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset("assets/BG.png", fit: BoxFit.cover),
          Scaffold(
            appBar: const CustomAppBar(
              title: "Results",
              leadingIcon: Icon(Iconsax.health),
            ),
            body: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 16,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          "DermaDoc says you have",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium!
                              .copyWith(fontSize: 18),
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset('assets/bcc.jpg',
                                  fit: BoxFit.fill),
                            ),
                          ),
                        ),
                        const SizedBox(
                          height: 24,
                        ),
                        BasicCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                commonName,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge!
                                    .copyWith(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                    ),
                              ),
                              Text(
                                sciName,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      fontSize: 16,
                                      fontStyle: FontStyle.italic,
                                    ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                description,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 16,
                                    ),
                              ),
                              const SizedBox(height: 16),
                              if (isCommunicable)
                                Row(
                                  children: [
                                    Icon(
                                      Iconsax.danger5,
                                      color: Colors.redAccent.shade700,
                                    ),
                                    const SizedBox(
                                      width: 8,
                                    ),
                                    Text(
                                      "Caution: Communicable",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium!
                                          .copyWith(
                                            fontSize: 18,
                                            color: Colors.redAccent.shade700,
                                          ),
                                    ),
                                  ],
                                ),
                              if (isCommunicable) const SizedBox(height: 16),
                              Row(
                                children: [
                                  Text(
                                    "Confidence:",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                  ),
                                  const SizedBox(
                                    width: 12,
                                  ),
                                  Text(
                                    "$confidence%",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium!
                                        .copyWith(
                                          fontSize: 18,
                                          color: Colors.black87,
                                        ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Text(
                                "Symptoms:",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: symptoms
                                    .map((e) => Padding(
                                          padding: const EdgeInsets.only(
                                              top: 8.0, left: 8.0),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text('• '),
                                              Expanded(
                                                child: Text(
                                                  e.toString(),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontSize: 16,
                                                        color: Colors.black87,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ))
                                    .toList(),
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Text(
                                "Duration:",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              Text(
                                duration,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 16,
                                      color: Colors.black87,
                                    ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "Remedies:",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium!
                                    .copyWith(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green,
                                    ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: remedies
                                    .map((e) => Padding(
                                          padding: const EdgeInsets.only(
                                              top: 8.0, left: 8.0),
                                          child: Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              const Text('• '),
                                              Expanded(
                                                child: Text(
                                                  e.toString(),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyMedium!
                                                      .copyWith(
                                                        fontSize: 16,
                                                        color: Colors.black87,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ))
                                    .toList(),
                              ),
                              const SizedBox(height: 16),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
