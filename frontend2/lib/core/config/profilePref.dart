import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';


class ProfilePref {
  ProfilePref._internal();
  static final ProfilePref _instance = ProfilePref._internal();
  factory ProfilePref() => _instance;
  static ProfilePref get instance => _instance;

  static SharedPreferences? prefs;

  // health tracking (dashboard)
  static const track_weight         = 'track_weight';
  static const track_blood_glucose  = 'track_blood_glucose';
  static const track_blood_pressure = 'track_blood_pressure';
  static const track_heart_rate     = 'track_heart_rate';

  // AI personalization
  static const ai_medications       = 'ai_medications';
  static const ai_weight            = 'ai_weight';
  static const ai_blood_glucose     = 'ai_blood_glucose';
  static const ai_blood_pressure    = 'ai_blood_pressure';
  static const ai_heart_rate        = 'ai_heart_rate';

  // notifications
  static const medication_reminders = 'medication_reminders';

  static const List<String> keys = [
    track_weight,track_blood_glucose,track_blood_pressure,track_heart_rate,
    ai_medications,ai_weight,ai_blood_glucose,ai_blood_pressure,ai_heart_rate,
    medication_reminders,
  ];

  static Future<SharedPreferences> getPrefs() async {
    if(prefs != null){
      return prefs!;
    }
    prefs = await SharedPreferences.getInstance();
    return prefs!;
  }


  Future<bool> getPreference(String key) async {
    final p = await getPrefs();
    return p.getBool(key) ?? true;
  }

  Future<bool> setPreference(String key,bool value) async {
    try{
      final p = await getPrefs();
      return await p.setBool(key, value);
    }
    catch(e,stacktrace){
      print('$e --> $stacktrace');
      return false;
    }
  }

  Future<Map<String,bool>> getPreferences() async {
    Map<String,bool> data = {};
    for (var key in keys) {
        data[key] = await getPreference(key);
    }
    return data;
  }
}



class ProfilePrefCubit extends Cubit<Map<String,bool>>{
  ProfilePrefCubit() : super({});

  Future<void> loadPreferences() async {
    emit(await ProfilePref.instance.getPreferences());
  }

  Future<void> _setPreference(String key,String value) async{
    List<String> valueList = ['on','off'];
     if(!valueList.contains(value)){
      return ;
     }
     bool newValue = value == 'on';
     if(await ProfilePref.instance.setPreference(key, newValue)){
      emit({...state,key:newValue});
     }
     return;
  }

  bool _getPreference(String key){
     return state[key] ?? true;
  }


  // health tracking 
  Future<void> setTrackWeight(String value) => _setPreference(ProfilePref.track_weight, value);
  bool getTrackWeight() => _getPreference(ProfilePref.track_weight);

  Future<void> setTrackBloodGlucose(String value) => _setPreference(ProfilePref.track_blood_glucose, value);
  bool getTrackBloodGlucose() => _getPreference(ProfilePref.track_blood_glucose);

  Future<void> setTrackBloodPressure(String value) => _setPreference(ProfilePref.track_blood_pressure, value);
  bool getTrackBloodPressure() => _getPreference(ProfilePref.track_blood_pressure);

  Future<void> setTrackHeartRate(String value) => _setPreference(ProfilePref.track_heart_rate, value);
  bool getTrackHeartRate() => _getPreference(ProfilePref.track_heart_rate);


  // ai personalization
  Future<void> setAiMedications(String value) => _setPreference(ProfilePref.ai_medications, value);
  bool getAiMedications() => _getPreference(ProfilePref.ai_medications);

  Future<void> setAiWeight(String value) => _setPreference(ProfilePref.ai_weight, value);
  bool getAiWeight() => _getPreference(ProfilePref.ai_weight);

  Future<void> setAiBloodGlucose(String value) => _setPreference(ProfilePref.ai_blood_glucose, value);
  bool getAiBloodGlucose() => _getPreference(ProfilePref.ai_blood_glucose);

  Future<void> setAiBloodPressure(String value) => _setPreference(ProfilePref.ai_blood_pressure, value);
  bool getAiBloodPressure() => _getPreference(ProfilePref.ai_blood_pressure);

  Future<void> setAiHeartRate(String value) => _setPreference(ProfilePref.ai_heart_rate, value);
  bool getAiHeartRate() => _getPreference(ProfilePref.ai_heart_rate);


  // notifications 
  Future<void> setMedicationReminders(String value) => _setPreference(ProfilePref.medication_reminders, value);
  bool getMedicationReminders() => _getPreference(ProfilePref.medication_reminders);

}
