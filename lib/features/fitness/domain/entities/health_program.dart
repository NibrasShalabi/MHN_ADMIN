import 'package:equatable/equatable.dart';

import 'dynamic_form_field.dart';

class HealthProgram extends Equatable {
  final String id;
  final String title;
  final String intro;
  final List<DynamicFormField> fields;
  final String coachWhatsappUrl;
  final List<String> suggestedProgramIds;

  // ===== The intro page the customer reads before the form =====
  final String about;
  final String howItWorks;

  /// One note per line, numbered by the app.
  final List<String> notes;
  final String hours;
  final String price;
  final String slogan;

  /// What the customer pays (Sham Cash) before reaching the coach; null = free.
  final double? priceUsd;

  const HealthProgram({
    required this.id,
    required this.title,
    this.intro = '',
    this.fields = const [],
    this.coachWhatsappUrl = '',
    this.suggestedProgramIds = const [],
    this.about = '',
    this.howItWorks = '',
    this.notes = const [],
    this.hours = '',
    this.price = '',
    this.slogan = '',
    this.priceUsd,
  });

  bool get hasIntroPage => about.isNotEmpty || howItWorks.isNotEmpty || notes.isNotEmpty;

  HealthProgram copyWith({
    String? title,
    String? intro,
    List<DynamicFormField>? fields,
    String? coachWhatsappUrl,
    List<String>? suggestedProgramIds,
    String? about,
    String? howItWorks,
    List<String>? notes,
    String? hours,
    String? price,
    String? slogan,
    double? Function()? priceUsd,
  }) {
    return HealthProgram(
      id: id,
      title: title ?? this.title,
      intro: intro ?? this.intro,
      fields: fields ?? this.fields,
      coachWhatsappUrl: coachWhatsappUrl ?? this.coachWhatsappUrl,
      suggestedProgramIds: suggestedProgramIds ?? this.suggestedProgramIds,
      about: about ?? this.about,
      howItWorks: howItWorks ?? this.howItWorks,
      notes: notes ?? this.notes,
      hours: hours ?? this.hours,
      price: price ?? this.price,
      slogan: slogan ?? this.slogan,
      priceUsd: priceUsd == null ? this.priceUsd : priceUsd(),
    );
  }

  @override
  List<Object?> get props => [id, title, intro, fields, coachWhatsappUrl, suggestedProgramIds, about, howItWorks, notes, hours, price, slogan, priceUsd];
}