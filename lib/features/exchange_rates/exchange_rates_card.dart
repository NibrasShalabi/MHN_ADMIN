import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:intl/intl.dart';

import '../../core/constants/admin_constants.dart';
import '../../core/constants/admin_strings.dart';
import '../../core/error/admin_error.dart';
import '../../core/theme/admin_text_styles.dart';
import '../../core/widgets/admin_button.dart';
import '../../core/widgets/admin_card.dart';
import '../../core/widgets/admin_field.dart';
import '../../core/widgets/admin_text_input.dart';
import 'exchange_rates_repository.dart';

/// The rates the app's currency converter starts from.
class ExchangeRatesCard extends StatefulWidget {
  const ExchangeRatesCard({super.key});

  @override
  State<ExchangeRatesCard> createState() => _ExchangeRatesCardState();
}

class _ExchangeRatesCardState extends State<ExchangeRatesCard> {
  final _repo = GetIt.instance<ExchangeRatesRepository>();
  final _fields = {for (final c in ExchangeRatesRepository.currencies.keys) c: TextEditingController()};
  DateTime? _updatedAt;
  bool _busy = true;

  @override
  void initState() {
    super.initState();
    _run(() async {
      final (rates, at) = await _repo.get();
      for (final e in rates.entries) {
        _fields[e.key]!.text = NumberFormat('#.####').format(e.value);
      }
      _updatedAt = at;
    });
  }

  @override
  void dispose() {
    for (final c in _fields.values) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() => _run(() async {
        await _repo.save({
          for (final e in _fields.entries)
            if (double.tryParse(e.value.text.trim().replaceAll(',', '')) case final v? when v > 0) e.key: v,
        });
        _updatedAt = DateTime.now();
        _toast(AdminStrings.saved);
      });

  Future<void> _run(Future<void> Function() body) async {
    setState(() => _busy = true);
    try {
      await body();
    } catch (e) {
      _toast(AdminError.message(e));
    }
    if (mounted) setState(() => _busy = false);
  }

  void _toast(String m) {
    if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(m)));
  }

  @override
  Widget build(BuildContext context) {
    return AdminCard(
      title: AdminStrings.exchangeRates,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            [AdminStrings.exchangeRatesHint, if (_updatedAt case final d?) AdminStrings.lastUpdate(DateFormat('yyyy/MM/dd HH:mm').format(d))]
                .join('\n'),
            style: AdminTextStyles.caption,
          ),
          const SizedBox(height: AdminConstants.spacingMd),
          Wrap(
            spacing: AdminConstants.spacingMd,
            runSpacing: AdminConstants.spacingSm,
            children: [
              for (final e in ExchangeRatesRepository.currencies.entries)
                SizedBox(
                  width: 200,
                  child: AdminField(
                    label: '1\$ = ? ${e.value}',
                    child: AdminTextInput(controller: _fields[e.key]!, keyboardType: TextInputType.number),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AdminConstants.spacingSm),
          AdminButton(label: AdminStrings.save, onPressed: _busy ? null : _save),
        ],
      ),
    );
  }
}
