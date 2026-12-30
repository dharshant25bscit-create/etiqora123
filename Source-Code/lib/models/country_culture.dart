import 'package:flutter/material.dart';

class EtiquetteNote {
  const EtiquetteNote({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class CountryCulture {
  const CountryCulture({
    required this.id,
    required this.name,
    required this.region,
    required this.capital,
    required this.flag,
    required this.tagline,
    required this.overview,
    required this.accentColor,
    required this.greeting,
    required this.greetingMeaning,
    required this.etiquette,
    required this.traditions,
    required this.customs,
    required this.heritage,
    required this.dos,
    required this.donts,
    this.culturalExamples = const [],
    this.interestingFacts = const [],
  });

  final String id;
  final String name;
  final String region;
  final String capital;
  final String flag;
  final String tagline;
  final String overview;
  final Color accentColor;
  final String greeting;
  final String greetingMeaning;
  final List<EtiquetteNote> etiquette;
  final List<EtiquetteNote> traditions;
  final List<EtiquetteNote> customs;
  final List<EtiquetteNote> heritage;
  final List<String> dos;
  final List<String> donts;
  final List<EtiquetteNote> culturalExamples;
  final List<String> interestingFacts;
}
