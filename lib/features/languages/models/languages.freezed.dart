// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'languages.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LanguagesModel {
  Country? get country;

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LanguagesModelCopyWith<LanguagesModel> get copyWith =>
      _$LanguagesModelCopyWithImpl<LanguagesModel>(
          this as LanguagesModel, _$identity);

  /// Serializes this LanguagesModel to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LanguagesModel &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, country);

  @override
  String toString() {
    return 'LanguagesModel(country: $country)';
  }
}

/// @nodoc
abstract mixin class $LanguagesModelCopyWith<$Res> {
  factory $LanguagesModelCopyWith(
          LanguagesModel value, $Res Function(LanguagesModel) _then) =
      _$LanguagesModelCopyWithImpl;
  @useResult
  $Res call({Country? country});

  $CountryCopyWith<$Res>? get country;
}

/// @nodoc
class _$LanguagesModelCopyWithImpl<$Res>
    implements $LanguagesModelCopyWith<$Res> {
  _$LanguagesModelCopyWithImpl(this._self, this._then);

  final LanguagesModel _self;
  final $Res Function(LanguagesModel) _then;

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? country = freezed,
  }) {
    return _then(_self.copyWith(
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as Country?,
    ));
  }

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryCopyWith<$Res>? get country {
    if (_self.country == null) {
      return null;
    }

    return $CountryCopyWith<$Res>(_self.country!, (value) {
      return _then(_self.copyWith(country: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class _LanguagesModel implements LanguagesModel {
  const _LanguagesModel({this.country});
  factory _LanguagesModel.fromJson(Map<String, dynamic> json) =>
      _$LanguagesModelFromJson(json);

  @override
  final Country? country;

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LanguagesModelCopyWith<_LanguagesModel> get copyWith =>
      __$LanguagesModelCopyWithImpl<_LanguagesModel>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LanguagesModelToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _LanguagesModel &&
            (identical(other.country, country) || other.country == country));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, country);

  @override
  String toString() {
    return 'LanguagesModel(country: $country)';
  }
}

/// @nodoc
abstract mixin class _$LanguagesModelCopyWith<$Res>
    implements $LanguagesModelCopyWith<$Res> {
  factory _$LanguagesModelCopyWith(
          _LanguagesModel value, $Res Function(_LanguagesModel) _then) =
      __$LanguagesModelCopyWithImpl;
  @override
  @useResult
  $Res call({Country? country});

  @override
  $CountryCopyWith<$Res>? get country;
}

/// @nodoc
class __$LanguagesModelCopyWithImpl<$Res>
    implements _$LanguagesModelCopyWith<$Res> {
  __$LanguagesModelCopyWithImpl(this._self, this._then);

  final _LanguagesModel _self;
  final $Res Function(_LanguagesModel) _then;

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? country = freezed,
  }) {
    return _then(_LanguagesModel(
      country: freezed == country
          ? _self.country
          : country // ignore: cast_nullable_to_non_nullable
              as Country?,
    ));
  }

  /// Create a copy of LanguagesModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CountryCopyWith<$Res>? get country {
    if (_self.country == null) {
      return null;
    }

    return $CountryCopyWith<$Res>(_self.country!, (value) {
      return _then(_self.copyWith(country: value));
    });
  }
}

/// @nodoc
mixin _$Country {
  List<Language>? get languages;

  /// Create a copy of Country
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountryCopyWith<Country> get copyWith =>
      _$CountryCopyWithImpl<Country>(this as Country, _$identity);

  /// Serializes this Country to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Country &&
            const DeepCollectionEquality().equals(other.languages, languages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(languages));

  @override
  String toString() {
    return 'Country(languages: $languages)';
  }
}

/// @nodoc
abstract mixin class $CountryCopyWith<$Res> {
  factory $CountryCopyWith(Country value, $Res Function(Country) _then) =
      _$CountryCopyWithImpl;
  @useResult
  $Res call({List<Language>? languages});
}

/// @nodoc
class _$CountryCopyWithImpl<$Res> implements $CountryCopyWith<$Res> {
  _$CountryCopyWithImpl(this._self, this._then);

  final Country _self;
  final $Res Function(Country) _then;

  /// Create a copy of Country
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? languages = freezed,
  }) {
    return _then(_self.copyWith(
      languages: freezed == languages
          ? _self.languages
          : languages // ignore: cast_nullable_to_non_nullable
              as List<Language>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Country implements Country {
  const _Country({final List<Language>? languages}) : _languages = languages;
  factory _Country.fromJson(Map<String, dynamic> json) =>
      _$CountryFromJson(json);

  final List<Language>? _languages;
  @override
  List<Language>? get languages {
    final value = _languages;
    if (value == null) return null;
    if (_languages is EqualUnmodifiableListView) return _languages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  /// Create a copy of Country
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$CountryCopyWith<_Country> get copyWith =>
      __$CountryCopyWithImpl<_Country>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$CountryToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Country &&
            const DeepCollectionEquality()
                .equals(other._languages, _languages));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_languages));

  @override
  String toString() {
    return 'Country(languages: $languages)';
  }
}

/// @nodoc
abstract mixin class _$CountryCopyWith<$Res> implements $CountryCopyWith<$Res> {
  factory _$CountryCopyWith(_Country value, $Res Function(_Country) _then) =
      __$CountryCopyWithImpl;
  @override
  @useResult
  $Res call({List<Language>? languages});
}

/// @nodoc
class __$CountryCopyWithImpl<$Res> implements _$CountryCopyWith<$Res> {
  __$CountryCopyWithImpl(this._self, this._then);

  final _Country _self;
  final $Res Function(_Country) _then;

  /// Create a copy of Country
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? languages = freezed,
  }) {
    return _then(_Country(
      languages: freezed == languages
          ? _self._languages
          : languages // ignore: cast_nullable_to_non_nullable
              as List<Language>?,
    ));
  }
}

/// @nodoc
mixin _$Language {
  String? get code;
  bool? get rtl;
  String? get native;
  String? get name;

  /// Create a copy of Language
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LanguageCopyWith<Language> get copyWith =>
      _$LanguageCopyWithImpl<Language>(this as Language, _$identity);

  /// Serializes this Language to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Language &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.rtl, rtl) || other.rtl == rtl) &&
            (identical(other.native, native) || other.native == native) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, rtl, native, name);

  @override
  String toString() {
    return 'Language(code: $code, rtl: $rtl, native: $native, name: $name)';
  }
}

/// @nodoc
abstract mixin class $LanguageCopyWith<$Res> {
  factory $LanguageCopyWith(Language value, $Res Function(Language) _then) =
      _$LanguageCopyWithImpl;
  @useResult
  $Res call({String? code, bool? rtl, String? native, String? name});
}

/// @nodoc
class _$LanguageCopyWithImpl<$Res> implements $LanguageCopyWith<$Res> {
  _$LanguageCopyWithImpl(this._self, this._then);

  final Language _self;
  final $Res Function(Language) _then;

  /// Create a copy of Language
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? code = freezed,
    Object? rtl = freezed,
    Object? native = freezed,
    Object? name = freezed,
  }) {
    return _then(_self.copyWith(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      rtl: freezed == rtl
          ? _self.rtl
          : rtl // ignore: cast_nullable_to_non_nullable
              as bool?,
      native: freezed == native
          ? _self.native
          : native // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _Language implements Language {
  const _Language({this.code, this.rtl, this.native, this.name});
  factory _Language.fromJson(Map<String, dynamic> json) =>
      _$LanguageFromJson(json);

  @override
  final String? code;
  @override
  final bool? rtl;
  @override
  final String? native;
  @override
  final String? name;

  /// Create a copy of Language
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$LanguageCopyWith<_Language> get copyWith =>
      __$LanguageCopyWithImpl<_Language>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$LanguageToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _Language &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.rtl, rtl) || other.rtl == rtl) &&
            (identical(other.native, native) || other.native == native) &&
            (identical(other.name, name) || other.name == name));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, code, rtl, native, name);

  @override
  String toString() {
    return 'Language(code: $code, rtl: $rtl, native: $native, name: $name)';
  }
}

/// @nodoc
abstract mixin class _$LanguageCopyWith<$Res>
    implements $LanguageCopyWith<$Res> {
  factory _$LanguageCopyWith(_Language value, $Res Function(_Language) _then) =
      __$LanguageCopyWithImpl;
  @override
  @useResult
  $Res call({String? code, bool? rtl, String? native, String? name});
}

/// @nodoc
class __$LanguageCopyWithImpl<$Res> implements _$LanguageCopyWith<$Res> {
  __$LanguageCopyWithImpl(this._self, this._then);

  final _Language _self;
  final $Res Function(_Language) _then;

  /// Create a copy of Language
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? code = freezed,
    Object? rtl = freezed,
    Object? native = freezed,
    Object? name = freezed,
  }) {
    return _then(_Language(
      code: freezed == code
          ? _self.code
          : code // ignore: cast_nullable_to_non_nullable
              as String?,
      rtl: freezed == rtl
          ? _self.rtl
          : rtl // ignore: cast_nullable_to_non_nullable
              as bool?,
      native: freezed == native
          ? _self.native
          : native // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _self.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

// dart format on
