// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => _AppConfig(
  environment: $enumDecode(_$AppEnvironmentEnumMap, json['environment']),
  enableFirebase: json['enable_firebase'] as bool? ?? false,
  appName: json['app_name'] as String? ?? 'Echo Puzzle',
  appVersion: json['app_version'] as String? ?? '0.1.0',
);

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) =>
    <String, dynamic>{
      'environment': _$AppEnvironmentEnumMap[instance.environment]!,
      'enable_firebase': instance.enableFirebase,
      'app_name': instance.appName,
      'app_version': instance.appVersion,
    };

const _$AppEnvironmentEnumMap = {
  AppEnvironment.dev: 'dev',
  AppEnvironment.staging: 'staging',
  AppEnvironment.prod: 'prod',
};
