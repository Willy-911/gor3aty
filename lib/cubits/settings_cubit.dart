import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final String languageCode; // 'ar' or 'en'
  final bool largeText;
  final String patientName;

  const SettingsState({
    this.languageCode = 'ar',
    this.largeText = false,
    this.patientName = 'أحمد',
  });

  SettingsState copyWith({
    String? languageCode,
    bool? largeText,
    String? patientName,
  }) {
    return SettingsState(
      languageCode: languageCode ?? this.languageCode,
      largeText: largeText ?? this.largeText,
      patientName: patientName ?? this.patientName,
    );
  }
}

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  static const _langKey = 'gor3aty_lang';
  static const _largeTextKey = 'gor3aty_large_text';
  static const _nameKey = 'gor3aty_patient_name';

  Future<void> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final lang = prefs.getString(_langKey) ?? 'ar';
    final largeText = prefs.getBool(_largeTextKey) ?? false;
    final name = prefs.getString(_nameKey) ?? (lang == 'ar' ? 'أحمد' : 'Ahmed');
    emit(SettingsState(
      languageCode: lang,
      largeText: largeText,
      patientName: name,
    ));
  }

  Future<void> setLanguage(String code) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_langKey, code);
    emit(state.copyWith(languageCode: code));
  }

  Future<void> toggleLargeText(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_largeTextKey, enabled);
    emit(state.copyWith(largeText: enabled));
  }

  Future<void> setPatientName(String name) async {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, trimmed);
    emit(state.copyWith(patientName: trimmed));
  }
}
