import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/admin_constants.dart';
import '../../../../core/constants/admin_strings.dart';
import '../../../../core/theme/admin_colors.dart';
import '../../../../core/theme/admin_text_styles.dart';
import '../../../../core/widgets/admin_button.dart';
import '../../../../core/widgets/admin_card.dart';
import '../../../../core/widgets/admin_chips.dart';
import '../../../../core/widgets/admin_field.dart';
import '../../../../core/widgets/admin_text_input.dart';
import '../../domain/entities/dynamic_form_field.dart';
import '../../domain/entities/fitness_section.dart';
import '../../domain/entities/health_program.dart';
import '../../domain/entities/program_defaults.dart';
import '../cubits/programs_cubit.dart';
import '../widgets/field_builder.dart';
import '../widgets/form_preview.dart';

class ProgramFormPage extends StatefulWidget {
  /// One of the four sections (saved or still empty) — always given.
  final HealthProgram program;

  const ProgramFormPage({super.key, required this.program});

  @override
  State<ProgramFormPage> createState() => _ProgramFormPageState();
}

class _ProgramFormPageState extends State<ProgramFormPage> {
  late final TextEditingController _titleController;
  late final TextEditingController _introController;
  late final TextEditingController _whatsappController;
  late List<DynamicFormField> _fields;
  late Set<String> _suggestedIds;

  /// The intro page: about, how it works, notes (one per line), hours, price, slogan.
  late final Map<String, TextEditingController> _intro;
  late final TextEditingController _priceUsd;


  @override
  void initState() {
    super.initState();
    // A program without an intro page yet starts from the launch texts.
    final section = FitnessSection.byId(widget.program.id);
    final p = section != null && !widget.program.hasIntroPage
        ? ProgramDefaults.fill(section, widget.program)
        : widget.program;
    _intro = {
      'about': TextEditingController(text: p.about),
      'howItWorks': TextEditingController(text: p.howItWorks),
      'notes': TextEditingController(text: p.notes.join('\n')),
      'hours': TextEditingController(text: p.hours),
      'price': TextEditingController(text: p.price),
      'slogan': TextEditingController(text: p.slogan),
    };
    _priceUsd = TextEditingController(text: p.priceUsd?.toString() ?? '');
    _titleController = TextEditingController(text: p.title);
    _introController = TextEditingController(text: p.intro);
    _whatsappController = TextEditingController(text: p.coachWhatsappUrl);
    _fields = [...p.fields];
    _suggestedIds = {...p.suggestedProgramIds};
  }

  @override
  void dispose() {
    _titleController.dispose();
    _introController.dispose();
    _whatsappController.dispose();
    _priceUsd.dispose();
    for (final c in _intro.values) {
      c.dispose();
    }
    super.dispose();
  }

  String _text(String key) => _intro[key]!.text.trim();

  void _save() {
    final program = HealthProgram(
      id: widget.program.id,
      title: _titleController.text.trim(),
      intro: _introController.text.trim(),
      fields: _fields,
      coachWhatsappUrl: _whatsappController.text.trim(),
      suggestedProgramIds: _suggestedIds.toList(),
      about: _text('about'),
      howItWorks: _text('howItWorks'),
      notes: [for (final l in _text('notes').split('\n')) if (l.trim().isNotEmpty) l.trim()],
      hours: _text('hours'),
      price: _text('price'),
      slogan: _text('slogan'),
      priceUsd: double.tryParse(_priceUsd.text.trim()),
    );
    final cubit = context.read<ProgramsCubit>();
    cubit.saveProgram(program);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final otherPrograms =
    context.watch<ProgramsCubit>().state.programs.where((p) => p.id != widget.program.id).toList();

    return Scaffold(
      backgroundColor: AdminColors.canvas,
      appBar: AppBar(
        backgroundColor: AdminColors.surface,
        elevation: 0,
        iconTheme: const IconThemeData(color: AdminColors.gold),
        title: Text(AdminStrings.editProgram, style: AdminTextStyles.pageTitle),
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AdminConstants.maxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AdminConstants.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AdminCard(
                  title: AdminStrings.basicInfo,
                  child: Column(
                    children: [
                      AdminField(
                        label: AdminStrings.programTitle,
                        isRequired: true,
                        child: AdminTextInput(controller: _titleController, onChanged: (_) => setState(() {})),
                      ),
                      AdminField(
                        label: AdminStrings.programIntro,
                        child: AdminTextInput(controller: _introController, maxLines: 3, onChanged: (_) => setState(() {})),
                      ),
                      AdminField(
                        label: AdminStrings.coachWhatsapp,
                        child: AdminTextInput(controller: _whatsappController),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),
                AdminCard(
                  title: AdminStrings.programIntroPage,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(AdminStrings.programIntroPageHint, style: AdminTextStyles.caption),
                      const SizedBox(height: AdminConstants.spacingMd),
                      AdminField(label: AdminStrings.programAbout, child: AdminTextInput(controller: _intro['about']!, maxLines: 3)),
                      AdminField(label: AdminStrings.programHowItWorks, child: AdminTextInput(controller: _intro['howItWorks']!, maxLines: 6)),
                      AdminField(
                        label: AdminStrings.programNotes,
                        hint: AdminStrings.programNotesHint,
                        child: AdminTextInput(controller: _intro['notes']!, maxLines: 7),
                      ),
                      AdminField(label: AdminStrings.programHours, child: AdminTextInput(controller: _intro['hours']!)),
                      AdminField(label: AdminStrings.programPrice, child: AdminTextInput(controller: _intro['price']!)),
                      AdminField(
                        label: AdminStrings.programPriceUsd,
                        hint: AdminStrings.programPriceUsdHint,
                        child: AdminTextInput(controller: _priceUsd, keyboardType: TextInputType.number),
                      ),
                      AdminField(label: AdminStrings.programSlogan, child: AdminTextInput(controller: _intro['slogan']!)),
                    ],
                  ),
                ),
                const SizedBox(height: AdminConstants.spacingLg),
                if (otherPrograms.isNotEmpty)
                  AdminCard(
                    title: AdminStrings.suggestedProgramsAfterSubmit,
                    child: AdminChoiceChips<String>(
                      options: otherPrograms.map((p) => p.id).toList(),
                      selected: _suggestedIds,
                      labelOf: (id) => otherPrograms.firstWhere((p) => p.id == id).title,
                      onChanged: (ids) => setState(() => _suggestedIds = ids),
                    ),
                  ),
                const SizedBox(height: AdminConstants.spacingLg),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final builder = AdminCard(
                      title: AdminStrings.programFields,
                      child: FieldBuilder(fields: _fields, onChanged: (f) => setState(() => _fields = f)),
                    );
                    final preview = FormPreview(title: _titleController.text, intro: _introController.text, fields: _fields);

                    if (constraints.maxWidth <= 900) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [builder, const SizedBox(height: AdminConstants.spacingLg), preview],
                      );
                    }
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: builder),
                        const SizedBox(width: AdminConstants.spacingLg),
                        Expanded(child: preview),
                      ],
                    ); 
                  },
                ),
                const SizedBox(height: AdminConstants.spacingLg),
                AdminButton(label: AdminStrings.save, onPressed: _save),
                const SizedBox(height: AdminConstants.spacingLg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}