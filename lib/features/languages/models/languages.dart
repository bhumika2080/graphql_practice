import 'package:freezed_annotation/freezed_annotation.dart';

part 'languages.freezed.dart';
part 'languages.g.dart';

@freezed
sealed class LanguagesModel with _$LanguagesModel {
  const factory LanguagesModel({Country? country}) = _LanguagesModel;

  factory LanguagesModel.fromJson(Map<String, dynamic> json) =>
      _$LanguagesModelFromJson(json);
}

@freezed
sealed class Country with _$Country {
  const factory Country({List<Language>? languages}) = _Country;

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);
}

@freezed
sealed class Language with _$Language {
  const factory Language({
    String? code,
    bool? rtl,
    String? native,
    String? name,
  }) = _Language;

  factory Language.fromJson(Map<String, dynamic> json) =>
      _$LanguageFromJson(json);
}

/*
{
  "data": {
   "country": {
    "languages": [
     {
      "code": "en",
      "rtl": false,
      "native": "English"
     }
    ]
   }
  }
}*/
