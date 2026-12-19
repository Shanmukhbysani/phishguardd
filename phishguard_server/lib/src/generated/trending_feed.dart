/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:phishguard_server/src/generated/protocol.dart' as _iqv1n1u4;
import 'package:serverpod/serverpod.dart' as _is;
import 'scam_type_count.dart' as _iymgw86e;
import 'trending_item.dart' as _ichze7ea;

/// Public community feed for the last 7 days.
abstract class TrendingFeed
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TrendingFeed._({
    required this.counts,
    required this.items,
  });

  factory TrendingFeed({
    required List<_iymgw86e.ScamTypeCount> counts,
    required List<_ichze7ea.TrendingItem> items,
  }) = _TrendingFeedImpl;

  factory TrendingFeed.fromJson(Map<String, dynamic> jsonSerialization) {
    return TrendingFeed(
      counts: _iqv1n1u4.Protocol().deserialize<List<_iymgw86e.ScamTypeCount>>(
        jsonSerialization['counts'],
      ),
      items: _iqv1n1u4.Protocol().deserialize<List<_ichze7ea.TrendingItem>>(
        jsonSerialization['items'],
      ),
    );
  }

  List<_iymgw86e.ScamTypeCount> counts;

  List<_ichze7ea.TrendingItem> items;

  /// Returns a shallow copy of this [TrendingFeed]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TrendingFeed copyWith({
    List<_iymgw86e.ScamTypeCount>? counts,
    List<_ichze7ea.TrendingItem>? items,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TrendingFeed',
      'counts': counts.toJson(valueToJson: (v) => v.toJson()),
      'items': items.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TrendingFeed',
      'counts': counts.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'items': items.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _TrendingFeedImpl extends TrendingFeed {
  _TrendingFeedImpl({
    required List<_iymgw86e.ScamTypeCount> counts,
    required List<_ichze7ea.TrendingItem> items,
  }) : super._(
         counts: counts,
         items: items,
       );

  /// Returns a shallow copy of this [TrendingFeed]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TrendingFeed copyWith({
    List<_iymgw86e.ScamTypeCount>? counts,
    List<_ichze7ea.TrendingItem>? items,
  }) {
    return TrendingFeed(
      counts: counts ?? this.counts.map((e0) => e0.copyWith()).toList(),
      items: items ?? this.items.map((e0) => e0.copyWith()).toList(),
    );
  }
}
