/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:phishguard_client/src/protocol/chat_message.dart' as _ilqu3wqx;
import 'package:phishguard_client/src/protocol/scam_case.dart' as _ixfslcz5;
import 'package:phishguard_client/src/protocol/scan_link.dart' as _i9hadg3v;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'account_credentials.dart' as _i681cstu;
import 'action_link.dart' as _ipgztt6x;
import 'app_user.dart' as _i2j2xfrn;
import 'case_update.dart' as _idl61rz9;
import 'chat_message.dart' as _ivuncx2e;
import 'check_result.dart' as _ikygzqpv;
import 'confirmed_scam.dart' as _ij5frr1p;
import 'device_token.dart' as _ilggw95u;
import 'greetings/greeting.dart' as _izw8z7ou;
import 'phishguard_exception.dart' as _i3an62zb;
import 'scam_case.dart' as _ijfq3gos;
import 'scam_type_count.dart' as _iymgw86e;
import 'scan_link.dart' as _iacaptt5;
import 'trending_feed.dart' as _iu127v0f;
import 'trending_item.dart' as _ichze7ea;
export 'account_credentials.dart';
export 'action_link.dart';
export 'app_user.dart';
export 'case_update.dart';
export 'chat_message.dart';
export 'check_result.dart';
export 'confirmed_scam.dart';
export 'device_token.dart';
export 'greetings/greeting.dart';
export 'phishguard_exception.dart';
export 'scam_case.dart';
export 'scam_type_count.dart';
export 'scan_link.dart';
export 'trending_feed.dart';
export 'trending_item.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_i681cstu.AccountCredentials>,
          _isc.getType<_ipgztt6x.ActionLink>,
          _isc.getType<_i2j2xfrn.AppUser>,
          _isc.getType<_idl61rz9.CaseUpdate>,
          _isc.getType<_ivuncx2e.ChatMessage>,
          _isc.getType<_ikygzqpv.CheckResult>,
          _isc.getType<_ij5frr1p.ConfirmedScam>,
          _isc.getType<_ilggw95u.DeviceToken>,
          _isc.getType<_izw8z7ou.Greeting>,
          _isc.getType<_i3an62zb.PhishGuardException>,
          _isc.getType<_ijfq3gos.ScamCase>,
          _isc.getType<_iymgw86e.ScamTypeCount>,
          _isc.getType<_iacaptt5.ScanLink>,
          _isc.getType<_iu127v0f.TrendingFeed>,
          _isc.getType<_ichze7ea.TrendingItem>,
          _isc.getType<_i681cstu.AccountCredentials?>,
          _isc.getType<_ipgztt6x.ActionLink?>,
          _isc.getType<_i2j2xfrn.AppUser?>,
          _isc.getType<_idl61rz9.CaseUpdate?>,
          _isc.getType<_ivuncx2e.ChatMessage?>,
          _isc.getType<_ikygzqpv.CheckResult?>,
          _isc.getType<_ij5frr1p.ConfirmedScam?>,
          _isc.getType<_ilggw95u.DeviceToken?>,
          _isc.getType<_izw8z7ou.Greeting?>,
          _isc.getType<_i3an62zb.PhishGuardException?>,
          _isc.getType<_ijfq3gos.ScamCase?>,
          _isc.getType<_iymgw86e.ScamTypeCount?>,
          _isc.getType<_iacaptt5.ScanLink?>,
          _isc.getType<_iu127v0f.TrendingFeed?>,
          _isc.getType<_ichze7ea.TrendingItem?>,
          _isc.getType<List<_ivuncx2e.ChatMessage>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_ipgztt6x.ActionLink>>,
          _isc.getType<List<_ikygzqpv.CheckResult>>,
          _isc.getType<List<_iymgw86e.ScamTypeCount>>,
          _isc.getType<List<_ichze7ea.TrendingItem>>,
          _isc.getType<List<_ixfslcz5.ScamCase>>,
          _isc.getType<List<_ilqu3wqx.ChatMessage>>,
          _isc.getType<List<_i9hadg3v.ScanLink>>,
          _isc.getType<List<_i9hadg3v.ScanLink>?>,
        ],
        modules: const [
          _iaic.Protocol.new,
          _iacc.Protocol.new,
        ],
        classNames: const [
          'AccountCredentials',
          'ActionLink',
          'AppUser',
          'CaseUpdate',
          'ChatMessage',
          'CheckResult',
          'ConfirmedScam',
          'DeviceToken',
          'Greeting',
          'PhishGuardException',
          'ScamCase',
          'ScamTypeCount',
          'ScanLink',
          'TrendingFeed',
          'TrendingItem',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i681cstu.AccountCredentials) {
      return _i681cstu.AccountCredentials.fromJson(data) as T;
    }
    if (t == _ipgztt6x.ActionLink) {
      return _ipgztt6x.ActionLink.fromJson(data) as T;
    }
    if (t == _i2j2xfrn.AppUser) {
      return _i2j2xfrn.AppUser.fromJson(data) as T;
    }
    if (t == _idl61rz9.CaseUpdate) {
      return _idl61rz9.CaseUpdate.fromJson(data) as T;
    }
    if (t == _ivuncx2e.ChatMessage) {
      return _ivuncx2e.ChatMessage.fromJson(data) as T;
    }
    if (t == _ikygzqpv.CheckResult) {
      return _ikygzqpv.CheckResult.fromJson(data) as T;
    }
    if (t == _ij5frr1p.ConfirmedScam) {
      return _ij5frr1p.ConfirmedScam.fromJson(data) as T;
    }
    if (t == _ilggw95u.DeviceToken) {
      return _ilggw95u.DeviceToken.fromJson(data) as T;
    }
    if (t == _izw8z7ou.Greeting) {
      return _izw8z7ou.Greeting.fromJson(data) as T;
    }
    if (t == _i3an62zb.PhishGuardException) {
      return _i3an62zb.PhishGuardException.fromJson(data) as T;
    }
    if (t == _ijfq3gos.ScamCase) {
      return _ijfq3gos.ScamCase.fromJson(data) as T;
    }
    if (t == _iymgw86e.ScamTypeCount) {
      return _iymgw86e.ScamTypeCount.fromJson(data) as T;
    }
    if (t == _iacaptt5.ScanLink) {
      return _iacaptt5.ScanLink.fromJson(data) as T;
    }
    if (t == _iu127v0f.TrendingFeed) {
      return _iu127v0f.TrendingFeed.fromJson(data) as T;
    }
    if (t == _ichze7ea.TrendingItem) {
      return _ichze7ea.TrendingItem.fromJson(data) as T;
    }
    if (t == _isc.getType<_i681cstu.AccountCredentials?>()) {
      return (data != null ? _i681cstu.AccountCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ipgztt6x.ActionLink?>()) {
      return (data != null ? _ipgztt6x.ActionLink.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_idl61rz9.CaseUpdate?>()) {
      return (data != null ? _idl61rz9.CaseUpdate.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ivuncx2e.ChatMessage?>()) {
      return (data != null ? _ivuncx2e.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ikygzqpv.CheckResult?>()) {
      return (data != null ? _ikygzqpv.CheckResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ij5frr1p.ConfirmedScam?>()) {
      return (data != null ? _ij5frr1p.ConfirmedScam.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ilggw95u.DeviceToken?>()) {
      return (data != null ? _ilggw95u.DeviceToken.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i3an62zb.PhishGuardException?>()) {
      return (data != null
              ? _i3an62zb.PhishGuardException.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ijfq3gos.ScamCase?>()) {
      return (data != null ? _ijfq3gos.ScamCase.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iymgw86e.ScamTypeCount?>()) {
      return (data != null ? _iymgw86e.ScamTypeCount.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iacaptt5.ScanLink?>()) {
      return (data != null ? _iacaptt5.ScanLink.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_iu127v0f.TrendingFeed?>()) {
      return (data != null ? _iu127v0f.TrendingFeed.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ichze7ea.TrendingItem?>()) {
      return (data != null ? _ichze7ea.TrendingItem.fromJson(data) : null) as T;
    }
    if (t == List<_ivuncx2e.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ivuncx2e.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_ipgztt6x.ActionLink>) {
      return (data as List)
              .map((e) => deserialize<_ipgztt6x.ActionLink>(e))
              .toList()
          as T;
    }
    if (t == List<_ikygzqpv.CheckResult>) {
      return (data as List)
              .map((e) => deserialize<_ikygzqpv.CheckResult>(e))
              .toList()
          as T;
    }
    if (t == List<_iymgw86e.ScamTypeCount>) {
      return (data as List)
              .map((e) => deserialize<_iymgw86e.ScamTypeCount>(e))
              .toList()
          as T;
    }
    if (t == List<_ichze7ea.TrendingItem>) {
      return (data as List)
              .map((e) => deserialize<_ichze7ea.TrendingItem>(e))
              .toList()
          as T;
    }
    if (t == List<_ixfslcz5.ScamCase>) {
      return (data as List)
              .map((e) => deserialize<_ixfslcz5.ScamCase>(e))
              .toList()
          as T;
    }
    if (t == List<_ilqu3wqx.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_ilqu3wqx.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_i9hadg3v.ScanLink>) {
      return (data as List)
              .map((e) => deserialize<_i9hadg3v.ScanLink>(e))
              .toList()
          as T;
    }
    if (t == _isc.getType<List<_i9hadg3v.ScanLink>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i9hadg3v.ScanLink>(e))
                    .toList()
              : null)
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i681cstu.AccountCredentials => 'AccountCredentials',
      _ipgztt6x.ActionLink => 'ActionLink',
      _i2j2xfrn.AppUser => 'AppUser',
      _idl61rz9.CaseUpdate => 'CaseUpdate',
      _ivuncx2e.ChatMessage => 'ChatMessage',
      _ikygzqpv.CheckResult => 'CheckResult',
      _ij5frr1p.ConfirmedScam => 'ConfirmedScam',
      _ilggw95u.DeviceToken => 'DeviceToken',
      _izw8z7ou.Greeting => 'Greeting',
      _i3an62zb.PhishGuardException => 'PhishGuardException',
      _ijfq3gos.ScamCase => 'ScamCase',
      _iymgw86e.ScamTypeCount => 'ScamTypeCount',
      _iacaptt5.ScanLink => 'ScanLink',
      _iu127v0f.TrendingFeed => 'TrendingFeed',
      _ichze7ea.TrendingItem => 'TrendingItem',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('phishguard.', '');
    }

    switch (data) {
      case _i681cstu.AccountCredentials():
        return 'AccountCredentials';
      case _ipgztt6x.ActionLink():
        return 'ActionLink';
      case _i2j2xfrn.AppUser():
        return 'AppUser';
      case _idl61rz9.CaseUpdate():
        return 'CaseUpdate';
      case _ivuncx2e.ChatMessage():
        return 'ChatMessage';
      case _ikygzqpv.CheckResult():
        return 'CheckResult';
      case _ij5frr1p.ConfirmedScam():
        return 'ConfirmedScam';
      case _ilggw95u.DeviceToken():
        return 'DeviceToken';
      case _izw8z7ou.Greeting():
        return 'Greeting';
      case _i3an62zb.PhishGuardException():
        return 'PhishGuardException';
      case _ijfq3gos.ScamCase():
        return 'ScamCase';
      case _iymgw86e.ScamTypeCount():
        return 'ScamTypeCount';
      case _iacaptt5.ScanLink():
        return 'ScanLink';
      case _iu127v0f.TrendingFeed():
        return 'TrendingFeed';
      case _ichze7ea.TrendingItem():
        return 'TrendingItem';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AccountCredentials') {
      return deserialize<_i681cstu.AccountCredentials>(data['data']);
    }
    if (dataClassName == 'ActionLink') {
      return deserialize<_ipgztt6x.ActionLink>(data['data']);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2j2xfrn.AppUser>(data['data']);
    }
    if (dataClassName == 'CaseUpdate') {
      return deserialize<_idl61rz9.CaseUpdate>(data['data']);
    }
    if (dataClassName == 'ChatMessage') {
      return deserialize<_ivuncx2e.ChatMessage>(data['data']);
    }
    if (dataClassName == 'CheckResult') {
      return deserialize<_ikygzqpv.CheckResult>(data['data']);
    }
    if (dataClassName == 'ConfirmedScam') {
      return deserialize<_ij5frr1p.ConfirmedScam>(data['data']);
    }
    if (dataClassName == 'DeviceToken') {
      return deserialize<_ilggw95u.DeviceToken>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_izw8z7ou.Greeting>(data['data']);
    }
    if (dataClassName == 'PhishGuardException') {
      return deserialize<_i3an62zb.PhishGuardException>(data['data']);
    }
    if (dataClassName == 'ScamCase') {
      return deserialize<_ijfq3gos.ScamCase>(data['data']);
    }
    if (dataClassName == 'ScamTypeCount') {
      return deserialize<_iymgw86e.ScamTypeCount>(data['data']);
    }
    if (dataClassName == 'ScanLink') {
      return deserialize<_iacaptt5.ScanLink>(data['data']);
    }
    if (dataClassName == 'TrendingFeed') {
      return deserialize<_iu127v0f.TrendingFeed>(data['data']);
    }
    if (dataClassName == 'TrendingItem') {
      return deserialize<_ichze7ea.TrendingItem>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iaic.Protocol().registerHostProtocol('phishguard', this);
    _iacc.Protocol().registerHostProtocol('phishguard', this);
  }

  @override
  String getModuleName() => 'phishguard';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
