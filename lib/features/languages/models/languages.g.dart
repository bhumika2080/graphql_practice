// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'languages.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LanguagesModel _$LanguagesModelFromJson(Map<String, dynamic> json) =>
    _LanguagesModel(
      country: json['country'] == null
          ? null
          : Country.fromJson(json['country'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$LanguagesModelToJson(_LanguagesModel instance) =>
    <String, dynamic>{
      'country': instance.country,
    };

_Country _$CountryFromJson(Map<String, dynamic> json) => _Country(
      languages: (json['languages'] as List<dynamic>?)
          ?.map((e) => Language.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$CountryToJson(_Country instance) => <String, dynamic>{
      'languages': instance.languages,
    };

_Language _$LanguageFromJson(Map<String, dynamic> json) => _Language(
      code: json['code'] as String?,
      rtl: json['rtl'] as bool?,
      native: json['native'] as String?,
      name: json['name'] as String?,
    );

Map<String, dynamic> _$LanguageToJson(_Language instance) => <String, dynamic>{
      'code': instance.code,
      'rtl': instance.rtl,
      'native': instance.native,
      'name': instance.name,
    };
