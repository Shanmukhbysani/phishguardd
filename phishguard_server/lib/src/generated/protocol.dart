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
import 'package:phishguard_server/src/generated/chat_message.dart' as _i0pfr8mp;
import 'package:phishguard_server/src/generated/scam_case.dart' as _i4m6p1qt;
import 'package:phishguard_server/src/generated/scan_link.dart' as _ixkifhru;
import 'package:serverpod/protocol.dart' as _isp;
import 'package:serverpod/serverpod.dart' as _is;
import 'package:serverpod_auth_core_server/serverpod_auth_core_server.dart'
    as _iacs;
import 'package:serverpod_auth_idp_server/serverpod_auth_idp_server.dart'
    as _iais;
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

class Protocol extends _is.DatabaseSerializationManager
    implements _is.DatabaseProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _is.ProtocolDeserialization get deserializationMetadata =>
      _is.ProtocolDeserialization.cached(
        this,
        types: const [
          _is.getType<_i681cstu.AccountCredentials>,
          _is.getType<_ipgztt6x.ActionLink>,
          _is.getType<_i2j2xfrn.AppUser>,
          _is.getType<_idl61rz9.CaseUpdate>,
          _is.getType<_ivuncx2e.ChatMessage>,
          _is.getType<_ikygzqpv.CheckResult>,
          _is.getType<_ij5frr1p.ConfirmedScam>,
          _is.getType<_ilggw95u.DeviceToken>,
          _is.getType<_izw8z7ou.Greeting>,
          _is.getType<_i3an62zb.PhishGuardException>,
          _is.getType<_ijfq3gos.ScamCase>,
          _is.getType<_iymgw86e.ScamTypeCount>,
          _is.getType<_iacaptt5.ScanLink>,
          _is.getType<_iu127v0f.TrendingFeed>,
          _is.getType<_ichze7ea.TrendingItem>,
          _is.getType<_i681cstu.AccountCredentials?>,
          _is.getType<_ipgztt6x.ActionLink?>,
          _is.getType<_i2j2xfrn.AppUser?>,
          _is.getType<_idl61rz9.CaseUpdate?>,
          _is.getType<_ivuncx2e.ChatMessage?>,
          _is.getType<_ikygzqpv.CheckResult?>,
          _is.getType<_ij5frr1p.ConfirmedScam?>,
          _is.getType<_ilggw95u.DeviceToken?>,
          _is.getType<_izw8z7ou.Greeting?>,
          _is.getType<_i3an62zb.PhishGuardException?>,
          _is.getType<_ijfq3gos.ScamCase?>,
          _is.getType<_iymgw86e.ScamTypeCount?>,
          _is.getType<_iacaptt5.ScanLink?>,
          _is.getType<_iu127v0f.TrendingFeed?>,
          _is.getType<_ichze7ea.TrendingItem?>,
          _is.getType<List<_ivuncx2e.ChatMessage>>,
          _is.getType<List<String>>,
          _is.getType<List<_ipgztt6x.ActionLink>>,
          _is.getType<List<_ikygzqpv.CheckResult>>,
          _is.getType<List<_iymgw86e.ScamTypeCount>>,
          _is.getType<List<_ichze7ea.TrendingItem>>,
          _is.getType<List<_i4m6p1qt.ScamCase>>,
          _is.getType<List<_i0pfr8mp.ChatMessage>>,
          _is.getType<List<_ixkifhru.ScanLink>>,
          _is.getType<List<_ixkifhru.ScanLink>?>,
        ],
        modules: const [
          _iais.Protocol.new,
          _iacs.Protocol.new,
          _isp.Protocol.new,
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

  static List<_isp.TableDefinition> get targetTableDefinitions => [
    ..._ownTableDefinitions,
    ..._iais.Protocol().getOwnTableDefinitions(),
    ..._iacs.Protocol().getOwnTableDefinitions(),
    ..._isp.Protocol.targetTableDefinitions,
  ];

  static List<_isp.TableDefinition> get _ownTableDefinitions => [
    _isp.TableDefinition(
      name: 'app_user',
      dartName: 'AppUser',
      schema: 'public',
      module: 'phishguard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'pairingCode',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'app_user_pairing_code_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'pairingCode',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'app_user_token_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'chat_message',
      dartName: 'ChatMessage',
      schema: 'public',
      module: 'phishguard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'caseId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'role',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'text',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'chat_message_case_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'caseId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'confirmed_scam',
      dartName: 'ConfirmedScam',
      schema: 'public',
      module: 'phishguard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'indicatorType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'indicatorValue',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'scamType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedBy',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'seenCount',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'lastSeenAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: true,
          dartType: 'DateTime?',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'confirmed_scam_indicator_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'indicatorType',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'indicatorValue',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'device_token',
      dartName: 'DeviceToken',
      schema: 'public',
      module: 'phishguard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'tokenHash',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'kind',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'device_token_hash_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'tokenHash',
            ),
          ],
          type: 'btree',
          isUnique: true,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'device_token_user_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
    _isp.TableDefinition(
      name: 'scam_case',
      dartName: 'ScamCase',
      schema: 'public',
      module: 'phishguard',
      columns: [
        _isp.ColumnDefinition(
          name: 'id',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int?',
          columnDefault: 'serial',
        ),
        _isp.ColumnDefinition(
          name: 'userId',
          columnType: _isp.ColumnType.bigint,
          isNullable: false,
          dartType: 'int',
        ),
        _isp.ColumnDefinition(
          name: 'source',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'inputType',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'status',
          columnType: _isp.ColumnType.text,
          isNullable: false,
          dartType: 'String',
        ),
        _isp.ColumnDefinition(
          name: 'maskedText',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'urls',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'domains',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'upiIds',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'score',
          columnType: _isp.ColumnType.bigint,
          isNullable: true,
          dartType: 'int?',
        ),
        _isp.ColumnDefinition(
          name: 'verdict',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'scamType',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'language',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reasons',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'userReason',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'nextSteps',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'whatHappensNext',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'actions',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:ActionLink>',
        ),
        _isp.ColumnDefinition(
          name: 'urgentSteps',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<String>',
        ),
        _isp.ColumnDefinition(
          name: 'breakdown',
          columnType: _isp.ColumnType.json,
          isNullable: false,
          dartType: 'List<protocol:CheckResult>',
        ),
        _isp.ColumnDefinition(
          name: 'checksCompleted',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'disagreement',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'matchedConfirmed',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'verifiedBy',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'reviewerDecision',
          columnType: _isp.ColumnType.text,
          isNullable: true,
          dartType: 'String?',
        ),
        _isp.ColumnDefinition(
          name: 'published',
          columnType: _isp.ColumnType.boolean,
          isNullable: false,
          dartType: 'bool',
        ),
        _isp.ColumnDefinition(
          name: 'createdAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
        _isp.ColumnDefinition(
          name: 'updatedAt',
          columnType: _isp.ColumnType.timestampWithoutTimeZone,
          isNullable: false,
          dartType: 'DateTime',
        ),
      ],
      foreignKeys: [],
      indexes: [
        _isp.IndexDefinition(
          indexName: 'scam_case_user_created_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'userId',
            ),
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'createdAt',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
        _isp.IndexDefinition(
          indexName: 'scam_case_published_idx',
          tableSpace: null,
          elements: [
            _isp.IndexElementDefinition(
              type: _isp.IndexElementDefinitionType.column,
              definition: 'published',
            ),
          ],
          type: 'btree',
          isUnique: false,
          isPrimary: false,
        ),
      ],
      managed: true,
    ),
  ];

  static String? getClassNameFromObjectJson(dynamic data) =>
      _is.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _is.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _is.DeserializationClassNameNotFoundException catch (_) {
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
    if (t == _is.getType<_i681cstu.AccountCredentials?>()) {
      return (data != null ? _i681cstu.AccountCredentials.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ipgztt6x.ActionLink?>()) {
      return (data != null ? _ipgztt6x.ActionLink.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i2j2xfrn.AppUser?>()) {
      return (data != null ? _i2j2xfrn.AppUser.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_idl61rz9.CaseUpdate?>()) {
      return (data != null ? _idl61rz9.CaseUpdate.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ivuncx2e.ChatMessage?>()) {
      return (data != null ? _ivuncx2e.ChatMessage.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ikygzqpv.CheckResult?>()) {
      return (data != null ? _ikygzqpv.CheckResult.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ij5frr1p.ConfirmedScam?>()) {
      return (data != null ? _ij5frr1p.ConfirmedScam.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_ilggw95u.DeviceToken?>()) {
      return (data != null ? _ilggw95u.DeviceToken.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_izw8z7ou.Greeting?>()) {
      return (data != null ? _izw8z7ou.Greeting.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_i3an62zb.PhishGuardException?>()) {
      return (data != null
              ? _i3an62zb.PhishGuardException.fromJson(data)
              : null)
          as T;
    }
    if (t == _is.getType<_ijfq3gos.ScamCase?>()) {
      return (data != null ? _ijfq3gos.ScamCase.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iymgw86e.ScamTypeCount?>()) {
      return (data != null ? _iymgw86e.ScamTypeCount.fromJson(data) : null)
          as T;
    }
    if (t == _is.getType<_iacaptt5.ScanLink?>()) {
      return (data != null ? _iacaptt5.ScanLink.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_iu127v0f.TrendingFeed?>()) {
      return (data != null ? _iu127v0f.TrendingFeed.fromJson(data) : null) as T;
    }
    if (t == _is.getType<_ichze7ea.TrendingItem?>()) {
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
    if (t == List<_i4m6p1qt.ScamCase>) {
      return (data as List)
              .map((e) => deserialize<_i4m6p1qt.ScamCase>(e))
              .toList()
          as T;
    }
    if (t == List<_i0pfr8mp.ChatMessage>) {
      return (data as List)
              .map((e) => deserialize<_i0pfr8mp.ChatMessage>(e))
              .toList()
          as T;
    }
    if (t == List<_ixkifhru.ScanLink>) {
      return (data as List)
              .map((e) => deserialize<_ixkifhru.ScanLink>(e))
              .toList()
          as T;
    }
    if (t == _is.getType<List<_ixkifhru.ScanLink>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_ixkifhru.ScanLink>(e))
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
      } on _is.DeserializationTypeNotFoundException catch (_) {}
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
    className = _iais.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    className = _iacs.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _isp.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.') ? className : 'serverpod.$className';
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
      return _iais.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacs.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod.')) {
      return _isp.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(10),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iais.Protocol().registerHostProtocol('phishguard', this);
    _iacs.Protocol().registerHostProtocol('phishguard', this);
  }

  @override
  _is.Table? getTableForType(Type t) {
    {
      var table = _iais.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _iacs.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    {
      var table = _isp.Protocol().getTableForType(t);
      if (table != null) {
        return table;
      }
    }
    switch (t) {
      case _i2j2xfrn.AppUser:
        return _i2j2xfrn.AppUser.t;
      case _ivuncx2e.ChatMessage:
        return _ivuncx2e.ChatMessage.t;
      case _ij5frr1p.ConfirmedScam:
        return _ij5frr1p.ConfirmedScam.t;
      case _ilggw95u.DeviceToken:
        return _ilggw95u.DeviceToken.t;
      case _ijfq3gos.ScamCase:
        return _ijfq3gos.ScamCase.t;
    }
    return null;
  }

  @override
  List<_isp.TableDefinition> getTargetTableDefinitions() =>
      targetTableDefinitions;

  @override
  List<_isp.TableDefinition> getOwnTableDefinitions() => _ownTableDefinitions;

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
      return _iais.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iacs.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
