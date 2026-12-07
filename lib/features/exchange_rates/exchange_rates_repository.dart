import 'package:cloud_firestore/cloud_firestore.dart';

/// What 1 USD is worth in each currency the app converts to — the shop's
/// rate, shown to customers in the converter (they may type their own).
/// Codes must match the app's Currency enum.
class ExchangeRatesRepository {
  final FirebaseFirestore _db;

  ExchangeRatesRepository(this._db);

  static const Map<String, String> currencies = {
    'SYP': 'ليرة سورية',
    'TRY': 'ليرة تركية',
    'EUR': 'يورو',
    'SAR': 'ريال سعودي',
  };

  DocumentReference<Map<String, dynamic>> get _doc => _db.collection('config').doc('rates');

  Future<(Map<String, double>, DateTime?)> get() async {
    final d = (await _doc.get()).data() ?? const {};
    return (
      {for (final c in currencies.keys) if (d[c] case final num v) c: v.toDouble()},
      (d['updatedAt'] as Timestamp?)?.toDate(),
    );
  }

  Future<void> save(Map<String, double> rates) => _doc.set({...rates, 'updatedAt': FieldValue.serverTimestamp()});
}
