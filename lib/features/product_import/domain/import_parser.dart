import 'dart:convert';
import 'dart:typed_data';

import 'package:archive/archive.dart';

import '../../../core/constants/admin_strings.dart';
import '../../../core/data/search_keys.dart';
import 'import_draft.dart';

/// Reads an import ZIP: products.json (the cleaned list, see
/// docs/product_import.md) plus one folder of pictures per product.
abstract final class ImportParser {
  /// [colorIds] maps a colour's name to its palette id.
  static List<ImportDraft> parse(Uint8List zip, {required String batchId, required Map<String, String> colorIds}) {
    final files = <String, Uint8List>{};
    List? lines;
    for (final f in ZipDecoder().decodeBytes(zip).files) {
      if (!f.isFile) continue;
      final parts = f.name.replaceAll('\\', '/').split('/');
      final bytes = Uint8List.fromList(f.content);
      if (parts.last == 'products.json') {
        lines = jsonDecode(utf8.decode(bytes)) as List;
      } else if (parts.length > 1) {
        files['${_folderKey(parts[parts.length - 2])}/${parts.last}'] = bytes;
      }
    }
    if (lines == null) throw Exception(AdminStrings.importNoJson);

    final colors = {for (final e in colorIds.entries) SearchKeys.normalize(e.key.trim()): e.value};
    final groups = <String, List<Map<String, dynamic>>>{};
    for (final line in lines.cast<Map<String, dynamic>>()) {
      groups.putIfAbsent('${line['groupId'] ?? line['folder']}', () => []).add(line);
    }
    return [for (final g in groups.entries) _draft('$batchId-${g.key}', g.value, files, colors)];
  }

  /// "001 - اسم…" → "001": the number survives any filename encoding.
  static String _folderKey(String folder) => folder.split(' - ').first.trim();

  static ImportDraft _draft(
    String key,
    List<Map<String, dynamic>> lines,
    Map<String, Uint8List> files,
    Map<String, String> colors,
  ) {
    final first = lines.first;
    final notes = <String>[
      for (final l in lines)
        if ('${l['review'] ?? ''}'.trim() case final r when r.isNotEmpty) r,
    ];
    final sizes = <String>[];
    final sizePrices = <String, double>{};
    final colorIds = <String>{};
    for (final l in lines) {
      final option = l['option'] as Map?;
      final value = '${option?['value'] ?? ''}'.trim();
      if (value.isEmpty) continue;
      if (option!['kind'] == 'color') {
        final id = colors[SearchKeys.normalize(value)];
        if (id == null) {
          notes.add(AdminStrings.importUnknownColor(value));
        } else {
          colorIds.add(id);
        }
      } else {
        sizes.add(value);
        sizePrices[value] = _num(l['price']);
      }
    }
    if (lines.length > 1 && sizes.isEmpty && colorIds.isEmpty) notes.add(AdminStrings.importDuplicate);

    final images = [
      for (final l in lines)
        for (final name in l['images'] as List? ?? const [])
          ?files['${_folderKey('${l['folder']}')}/$name'],
    ];
    if (images.isEmpty) notes.add(AdminStrings.importNoImages);

    final prices = [for (final l in lines) _num(l['price'])];
    final costs = [for (final l in lines) _num(l['basePrice'])].where((c) => c > 0);
    final benefits = [for (final b in first['benefits'] as List? ?? const []) '$b'.trim()].where((b) => b.isNotEmpty);

    return ImportDraft(
      key: key.replaceAll(RegExp(r'[^A-Za-z0-9_-]'), '_'),
      name: '${first['name'] ?? ''}'.trim(),
      price: prices.reduce((a, b) => a < b ? a : b),
      costPrice: costs.isEmpty ? null : costs.reduce((a, b) => a < b ? a : b),
      sourceUrl: _text(first['url']),
      sizes: sizes,
      sizePrices: sizePrices,
      colorIds: colorIds,
      images: images,
      description: _text(first['description']) ?? '',
      // Numbered like the product form writes them.
      benefits: benefits.isEmpty ? null : benefits.indexed.map((e) => '${e.$1 + 1}. ${e.$2}').join('\n'),
      usage: _text(first['usage']),
      ingredients: _text(first['ingredients']),
      warnings: _text(first['warnings']),
      notes: notes,
    );
  }

  static double _num(Object? v) => v is num ? v.toDouble() : double.tryParse('$v'.replaceAll(r'$', '')) ?? 0;

  static String? _text(Object? v) => switch ('${v ?? ''}'.trim()) { '' => null, final t => t };
}
