import 'package:test/test.dart';
import 'package:typesense/typesense.dart';

void main() {
  test('curation upserts only send a description when supplied', () {
    final request = CurationSetUpsertSchema(items: [], description: 'Sale');
    expect(request.description, 'Sale');
    expect(request.toJson(), {'items': [], 'description': 'Sale'});
    expect(CurationSetUpsertSchema(items: []).toJson(), {'items': []});
  });

  test('single and listed curation sets read optional descriptions', () {
    for (final description in ['Sale', null]) {
      final json = {
        'name': 'offers',
        'items': [],
        if (description != null) 'description': description,
      };
      expect(CurationSetSchema.fromJson(json).description, description);
      expect(
          CurationSetsListEntrySchema.fromJson(json).description, description);
    }
  });

  test('synonym set names are read from responses and omitted on upsert', () {
    for (final name in ['shoes', null]) {
      final json = {'items': [], if (name != null) 'name': name};
      final upserted = SynonymSetCreateSchema.fromJson(json);
      expect(upserted.name, name);
      expect(upserted.toJson(), {'items': []});
      expect(SynonymSetRetrieveSchema.fromJson(json).name, name);
    }
  });
}
