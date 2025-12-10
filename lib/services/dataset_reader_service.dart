import 'dart:convert';

import 'package:flutter/services.dart';

class DatasetReaderService {
  Future<String> _loadFromAsset(String path) async {
    return await rootBundle.loadString(path);
  }

  Future<Map> getAllDiseases() async {
    final String data = await _loadFromAsset('assets/data/diseases.json');

    Map json = jsonDecode(data);
    return json;
  }

  Future<Map> getDisease(key) async {
    final diseases = await getAllDiseases();
    return diseases[key];
  }

  Future<List> getLocationsAffected() async {
    final diseases = await getAllDiseases();
    dynamic locations = [];

    for (var key in diseases.keys) {
      locations.addAll(diseases[key]['LocationsAffected']);
    }
    locations = locations.toSet();
    return locations.toList();
  }

  Future<Map> filterDiseasesByLocation(List<String> selectedLocations) async {
    final diseases = await getAllDiseases();

    Map filteredDiseases = {};

    for (var location in selectedLocations) {
      for (var key in diseases.keys) {
        if (diseases[key]['LocationsAffected'].contains(location)) {
          filteredDiseases[key] = diseases[key];
        }
      }
    }

    return filteredDiseases;
  }

  Future<List> getSymptoms(Map diseases) async {
    dynamic symptoms = [];

    for (var key in diseases.keys) {
      symptoms.addAll(diseases[key]['Symptoms']);
    }
    symptoms = symptoms.toSet();
    return symptoms.toList();
  }

  Future<Map> filterDiseasesBySymptoms(
      Map locationFilteredDiseases, List<String> selectedSymptoms) async {
    Map filteredDiseases = {};

    for (var symptom in selectedSymptoms) {
      for (var key in locationFilteredDiseases.keys) {
        if (locationFilteredDiseases[key]['Symptoms'].contains(symptom)) {
          filteredDiseases[key] = locationFilteredDiseases[key];
        }
      }
    }

    return filteredDiseases;
  }

  Future<List> getUniqueness(Map diseases) async {
    dynamic uniqueness = [];

    for (var key in diseases.keys) {
      uniqueness.add(diseases[key]['Uniqueness']);
    }
    uniqueness = uniqueness.toSet();
    return uniqueness.toList();
  }

  Future<List<String>> filterDiseasesByUniqueness(
      Map symptomFilteredDiseases, List<String> selectedUniqueness) async {
    List<String> filteredDiseases = [];

    for (var uniqueness in selectedUniqueness) {
      for (var key in symptomFilteredDiseases.keys) {
        if (symptomFilteredDiseases[key]['Uniqueness'] == uniqueness) {
          filteredDiseases.add(key);
        }
      }
    }

    return filteredDiseases;
  }
}
