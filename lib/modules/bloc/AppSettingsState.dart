abstract class AppSettingsState {}

class AppSettingsInitial extends AppSettingsState {}

class AppLoadAppInfoState extends AppSettingsState {}

class AppGetAppInfoState extends AppSettingsState {}

class AppInfoErrorState extends AppSettingsState {
  final String error;
  AppInfoErrorState(this.error);
}
