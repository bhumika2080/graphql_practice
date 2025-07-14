import 'package:json_annotation/json_annotation.dart';

part 'languages.g.dart';

@JsonSerializable()
class LanguagesModel {
  LanguagesModel({
    required this.country,
  });

  final Country? country;

  factory LanguagesModel.fromJson(Map<String, dynamic> json) =>
      _$LanguagesModelFromJson(json);

  Map<String, dynamic> toJson() => _$LanguagesModelToJson(this);
}

@JsonSerializable()
class Country {
  Country({
    required this.languages,
  });

  final List<Language>? languages;

  factory Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  Map<String, dynamic> toJson() => _$CountryToJson(this);

  @override
  String toString() {
    return "$languages, ";
  }
}

@JsonSerializable()
class Language {
  Language({
    required this.code,
    required this.rtl,
    required this.native,
  });

  final String? code;
  final bool? rtl;
  final String? native;

  Language copyWith({
    String? code,
    bool? rtl,
    String? native,
  }) {
    return Language(
      code: code ?? this.code,
      rtl: rtl ?? this.rtl,
      native: native ?? this.native,
    );
  }

  factory Language.fromJson(Map<String, dynamic> json) =>
      _$LanguageFromJson(json);

  Map<String, dynamic> toJson() => _$LanguageToJson(this);

  @override
  String toString() {
    return "$code, $rtl, $native, ";
  }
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
