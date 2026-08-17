import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maezum/models/AppSettingModel.dart';
import 'package:maezum/shared/network/locale/cash_helper.dart';
import 'package:maezum/shared/network/online/dio_helper.dart';
import 'AppSettingsState.dart';

class AppSettingsCubit extends Cubit<AppSettingsState> {
  AppSettingsCubit() : super(AppSettingsInitial());

  AppSettingModel? appSetting;

  Future<void> getAppInfo() async {
    emit(AppLoadAppInfoState());

    try {
      final response = await DioHelper.getData(url: '/settings');
      final jsonData = response.data['data'];

      appSetting = AppSettingModel.fromJson(jsonData);

      // مثال حفظ اسم التطبيق
      CacheHelper.saveData(key: 'app_name', value: appSetting!.nameAr);
      CacheHelper.saveData(key: 'app_phone', value: appSetting!.phone);

      CacheHelper.saveData(key: 'app_email', value: appSetting!.email);

      CacheHelper.saveData(key: 'app_address', value: appSetting!.country);
      print("Settings : ${appSetting!.nameAr}");

      emit(AppGetAppInfoState());
    } catch (error) {
      print("App Setting error : $error");
      emit(AppInfoErrorState(error.toString()));
    }
  }
}
