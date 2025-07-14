// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'languages.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LanguagesModel _$LanguagesModelFromJson(Map<String, dynamic> json) =>
    LanguagesModel(
      country: json['country'] == null
          ? null
          : Country.fromJson(json['country'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LanguagesModelToJson(LanguagesModel instance) =>
    <String, dynamic>{
      'country': instance.country,
    };

Country _$CountryFromJson(Map<String, dynamic> json) => Country(
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CountryToJson(Country instance) => <String, dynamic>{
      'languages': instance.languages,
    };

Language _$LanguageFromJson(Map<String, dynamic> json) => Language(
      code: json['code'] as String?,
      rtl: json['rtl'] as bool?,
      native: json['native'] as String?,
    );

Map<String, dynamic> _$LanguageToJson(Language instance) => <String, dynamic>{
      'code': instance.code,
      'rtl': instance.rtl,
      'native': instance.native,
    };
