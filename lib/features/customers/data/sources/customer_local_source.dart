import 'dart:convert';
import 'dart:developer';

import 'package:shared_preferences/shared_preferences.dart';

import '../dtos/saved_customers_dto.dart';

enum SavedCustomersSlot {
  /// The pages the user has scrolled through.
  list('customers.list'),

  /// Every customer, used by filters and insights.
  all('customers.all');

  const SavedCustomersSlot(this.key);

  final String key;
}

/// Keeps customers on the device as JSON. The cache is a convenience, so a
/// failed read counts as "nothing saved" and a failed write is only logged.
class CustomerLocalSource {
  const CustomerLocalSource(this._preferences);

  final SharedPreferencesAsync _preferences;

  Future<SavedCustomersDto?> read(SavedCustomersSlot slot) async {
    try {
      final json = await _preferences.getString(slot.key);
      if (json == null) return null;
      return SavedCustomersDto.fromJson(jsonDecode(json) as Map<String, dynamic>);
    } on Object catch (error) {
      log('Could not read ${slot.key}', error: error);
      return null;
    }
  }

  Future<void> write(SavedCustomersSlot slot, SavedCustomersDto customers) async {
    try {
      await _preferences.setString(slot.key, jsonEncode(customers.toJson()));
    } on Object catch (error) {
      log('Could not save ${slot.key}', error: error);
    }
  }
}
