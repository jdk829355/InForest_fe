// This is a generated file - do not edit.
//
// Generated from forest_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class GetSummaryRequest extends $pb.GeneratedMessage {
  factory GetSummaryRequest({
    $core.String? treeId,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    return result;
  }

  GetSummaryRequest._();

  factory GetSummaryRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSummaryRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSummaryRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSummaryRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSummaryRequest copyWith(void Function(GetSummaryRequest) updates) =>
      super.copyWith((message) => updates(message as GetSummaryRequest))
          as GetSummaryRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSummaryRequest create() => GetSummaryRequest._();
  @$core.override
  GetSummaryRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetSummaryRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSummaryRequest>(create);
  static GetSummaryRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);
}

class GetSummaryResponse extends $pb.GeneratedMessage {
  factory GetSummaryResponse({
    $core.String? summary,
    $core.String? status,
  }) {
    final result = create();
    if (summary != null) result.summary = summary;
    if (status != null) result.status = status;
    return result;
  }

  GetSummaryResponse._();

  factory GetSummaryResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSummaryResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSummaryResponse',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'summary')
    ..aOS(2, _omitFieldNames ? '' : 'status')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSummaryResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSummaryResponse copyWith(void Function(GetSummaryResponse) updates) =>
      super.copyWith((message) => updates(message as GetSummaryResponse))
          as GetSummaryResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSummaryResponse create() => GetSummaryResponse._();
  @$core.override
  GetSummaryResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetSummaryResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSummaryResponse>(create);
  static GetSummaryResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get summary => $_getSZ(0);
  @$pb.TagNumber(1)
  set summary($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSummary() => $_has(0);
  @$pb.TagNumber(1)
  void clearSummary() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get status => $_getSZ(1);
  @$pb.TagNumber(2)
  set status($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasStatus() => $_has(1);
  @$pb.TagNumber(2)
  void clearStatus() => $_clearField(2);
}

class GetForestsByUserRequest extends $pb.GeneratedMessage {
  factory GetForestsByUserRequest({
    $core.bool? includeChildren,
  }) {
    final result = create();
    if (includeChildren != null) result.includeChildren = includeChildren;
    return result;
  }

  GetForestsByUserRequest._();

  factory GetForestsByUserRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetForestsByUserRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetForestsByUserRequest',
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'includeChildren')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestsByUserRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestsByUserRequest copyWith(
          void Function(GetForestsByUserRequest) updates) =>
      super.copyWith((message) => updates(message as GetForestsByUserRequest))
          as GetForestsByUserRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetForestsByUserRequest create() => GetForestsByUserRequest._();
  @$core.override
  GetForestsByUserRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetForestsByUserRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetForestsByUserRequest>(create);
  static GetForestsByUserRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get includeChildren => $_getBF(0);
  @$pb.TagNumber(1)
  set includeChildren($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasIncludeChildren() => $_has(0);
  @$pb.TagNumber(1)
  void clearIncludeChildren() => $_clearField(1);
}

class Tree extends $pb.GeneratedMessage {
  factory Tree({
    $core.String? id,
    $core.String? name,
    $core.String? url,
    $core.Iterable<Tree>? children,
    $core.String? summary,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (url != null) result.url = url;
    if (children != null) result.children.addAll(children);
    if (summary != null) result.summary = summary;
    return result;
  }

  Tree._();

  factory Tree.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Tree.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Tree',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..pPM<Tree>(4, _omitFieldNames ? '' : 'children', subBuilder: Tree.create)
    ..aOS(5, _omitFieldNames ? '' : 'summary')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Tree clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Tree copyWith(void Function(Tree) updates) =>
      super.copyWith((message) => updates(message as Tree)) as Tree;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Tree create() => Tree._();
  @$core.override
  Tree createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Tree getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Tree>(create);
  static Tree? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<Tree> get children => $_getList(3);

  @$pb.TagNumber(5)
  $core.String get summary => $_getSZ(4);
  @$pb.TagNumber(5)
  set summary($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSummary() => $_has(4);
  @$pb.TagNumber(5)
  void clearSummary() => $_clearField(5);
}

class CreateTreeResponse extends $pb.GeneratedMessage {
  factory CreateTreeResponse({
    Tree? tree,
    Memo? memo,
  }) {
    final result = create();
    if (tree != null) result.tree = tree;
    if (memo != null) result.memo = memo;
    return result;
  }

  CreateTreeResponse._();

  factory CreateTreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateTreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTreeResponse',
      createEmptyInstance: create)
    ..aOM<Tree>(1, _omitFieldNames ? '' : 'tree', subBuilder: Tree.create)
    ..aOM<Memo>(2, _omitFieldNames ? '' : 'memo', subBuilder: Memo.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTreeResponse copyWith(void Function(CreateTreeResponse) updates) =>
      super.copyWith((message) => updates(message as CreateTreeResponse))
          as CreateTreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateTreeResponse create() => CreateTreeResponse._();
  @$core.override
  CreateTreeResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CreateTreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTreeResponse>(create);
  static CreateTreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Tree get tree => $_getN(0);
  @$pb.TagNumber(1)
  set tree(Tree value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTree() => $_has(0);
  @$pb.TagNumber(1)
  void clearTree() => $_clearField(1);
  @$pb.TagNumber(1)
  Tree ensureTree() => $_ensure(0);

  @$pb.TagNumber(2)
  Memo get memo => $_getN(1);
  @$pb.TagNumber(2)
  set memo(Memo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMemo() => $_has(1);
  @$pb.TagNumber(2)
  void clearMemo() => $_clearField(2);
  @$pb.TagNumber(2)
  Memo ensureMemo() => $_ensure(1);
}

class CreateTreeRequest extends $pb.GeneratedMessage {
  factory CreateTreeRequest({
    $core.String? id,
    $core.String? name,
    $core.String? url,
    $core.String? parentId,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (url != null) result.url = url;
    if (parentId != null) result.parentId = parentId;
    return result;
  }

  CreateTreeRequest._();

  factory CreateTreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateTreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateTreeRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..aOS(4, _omitFieldNames ? '' : 'parentId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateTreeRequest copyWith(void Function(CreateTreeRequest) updates) =>
      super.copyWith((message) => updates(message as CreateTreeRequest))
          as CreateTreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateTreeRequest create() => CreateTreeRequest._();
  @$core.override
  CreateTreeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CreateTreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateTreeRequest>(create);
  static CreateTreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get parentId => $_getSZ(3);
  @$pb.TagNumber(4)
  set parentId($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasParentId() => $_has(3);
  @$pb.TagNumber(4)
  void clearParentId() => $_clearField(4);
}

class Forest extends $pb.GeneratedMessage {
  factory Forest({
    Tree? root,
    $core.String? id,
    $core.String? name,
    $core.String? description,
    $core.int? depth,
    $core.int? totalTrees,
    $core.String? userId,
  }) {
    final result = create();
    if (root != null) result.root = root;
    if (id != null) result.id = id;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (depth != null) result.depth = depth;
    if (totalTrees != null) result.totalTrees = totalTrees;
    if (userId != null) result.userId = userId;
    return result;
  }

  Forest._();

  factory Forest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Forest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Forest',
      createEmptyInstance: create)
    ..aOM<Tree>(1, _omitFieldNames ? '' : 'root', subBuilder: Tree.create)
    ..aOS(2, _omitFieldNames ? '' : 'id')
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..aI(5, _omitFieldNames ? '' : 'depth')
    ..aI(6, _omitFieldNames ? '' : 'totalTrees')
    ..aOS(7, _omitFieldNames ? '' : 'userId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Forest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Forest copyWith(void Function(Forest) updates) =>
      super.copyWith((message) => updates(message as Forest)) as Forest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Forest create() => Forest._();
  @$core.override
  Forest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Forest getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Forest>(create);
  static Forest? _defaultInstance;

  @$pb.TagNumber(1)
  Tree get root => $_getN(0);
  @$pb.TagNumber(1)
  set root(Tree value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoot() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoot() => $_clearField(1);
  @$pb.TagNumber(1)
  Tree ensureRoot() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get id => $_getSZ(1);
  @$pb.TagNumber(2)
  set id($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasId() => $_has(1);
  @$pb.TagNumber(2)
  void clearId() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get depth => $_getIZ(4);
  @$pb.TagNumber(5)
  set depth($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasDepth() => $_has(4);
  @$pb.TagNumber(5)
  void clearDepth() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get totalTrees => $_getIZ(5);
  @$pb.TagNumber(6)
  set totalTrees($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTotalTrees() => $_has(5);
  @$pb.TagNumber(6)
  void clearTotalTrees() => $_clearField(6);

  @$pb.TagNumber(7)
  $core.String get userId => $_getSZ(6);
  @$pb.TagNumber(7)
  set userId($core.String value) => $_setString(6, value);
  @$pb.TagNumber(7)
  $core.bool hasUserId() => $_has(6);
  @$pb.TagNumber(7)
  void clearUserId() => $_clearField(7);
}

class CreateForestRequest extends $pb.GeneratedMessage {
  factory CreateForestRequest({
    $core.String? name,
    $core.String? description,
    Tree? root,
  }) {
    final result = create();
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (root != null) result.root = root;
    return result;
  }

  CreateForestRequest._();

  factory CreateForestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateForestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateForestRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..aOS(2, _omitFieldNames ? '' : 'description')
    ..aOM<Tree>(4, _omitFieldNames ? '' : 'root', subBuilder: Tree.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateForestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateForestRequest copyWith(void Function(CreateForestRequest) updates) =>
      super.copyWith((message) => updates(message as CreateForestRequest))
          as CreateForestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateForestRequest create() => CreateForestRequest._();
  @$core.override
  CreateForestRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static CreateForestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateForestRequest>(create);
  static CreateForestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get description => $_getSZ(1);
  @$pb.TagNumber(2)
  set description($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDescription() => $_has(1);
  @$pb.TagNumber(2)
  void clearDescription() => $_clearField(2);

  @$pb.TagNumber(4)
  Tree get root => $_getN(2);
  @$pb.TagNumber(4)
  set root(Tree value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRoot() => $_has(2);
  @$pb.TagNumber(4)
  void clearRoot() => $_clearField(4);
  @$pb.TagNumber(4)
  Tree ensureRoot() => $_ensure(2);
}

class GetForestsByUserResponse extends $pb.GeneratedMessage {
  factory GetForestsByUserResponse({
    $core.Iterable<Forest>? forests,
  }) {
    final result = create();
    if (forests != null) result.forests.addAll(forests);
    return result;
  }

  GetForestsByUserResponse._();

  factory GetForestsByUserResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetForestsByUserResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetForestsByUserResponse',
      createEmptyInstance: create)
    ..pPM<Forest>(1, _omitFieldNames ? '' : 'forests',
        subBuilder: Forest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestsByUserResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestsByUserResponse copyWith(
          void Function(GetForestsByUserResponse) updates) =>
      super.copyWith((message) => updates(message as GetForestsByUserResponse))
          as GetForestsByUserResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetForestsByUserResponse create() => GetForestsByUserResponse._();
  @$core.override
  GetForestsByUserResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetForestsByUserResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetForestsByUserResponse>(create);
  static GetForestsByUserResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<Forest> get forests => $_getList(0);
}

class GetForestRequest extends $pb.GeneratedMessage {
  factory GetForestRequest({
    $core.String? forestId,
    $core.bool? includeChildren,
  }) {
    final result = create();
    if (forestId != null) result.forestId = forestId;
    if (includeChildren != null) result.includeChildren = includeChildren;
    return result;
  }

  GetForestRequest._();

  factory GetForestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetForestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetForestRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'forestId')
    ..aOB(2, _omitFieldNames ? '' : 'includeChildren')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestRequest copyWith(void Function(GetForestRequest) updates) =>
      super.copyWith((message) => updates(message as GetForestRequest))
          as GetForestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetForestRequest create() => GetForestRequest._();
  @$core.override
  GetForestRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetForestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetForestRequest>(create);
  static GetForestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get forestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set forestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearForestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeChildren => $_getBF(1);
  @$pb.TagNumber(2)
  set includeChildren($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeChildren() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeChildren() => $_clearField(2);
}

class GetForestResponse extends $pb.GeneratedMessage {
  factory GetForestResponse({
    Forest? forest,
  }) {
    final result = create();
    if (forest != null) result.forest = forest;
    return result;
  }

  GetForestResponse._();

  factory GetForestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetForestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetForestResponse',
      createEmptyInstance: create)
    ..aOM<Forest>(1, _omitFieldNames ? '' : 'forest', subBuilder: Forest.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetForestResponse copyWith(void Function(GetForestResponse) updates) =>
      super.copyWith((message) => updates(message as GetForestResponse))
          as GetForestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetForestResponse create() => GetForestResponse._();
  @$core.override
  GetForestResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetForestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetForestResponse>(create);
  static GetForestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  Forest get forest => $_getN(0);
  @$pb.TagNumber(1)
  set forest(Forest value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasForest() => $_has(0);
  @$pb.TagNumber(1)
  void clearForest() => $_clearField(1);
  @$pb.TagNumber(1)
  Forest ensureForest() => $_ensure(0);
}

class UpdateForestRequest extends $pb.GeneratedMessage {
  factory UpdateForestRequest({
    $core.String? forestId,
    $core.String? name,
    $core.String? description,
  }) {
    final result = create();
    if (forestId != null) result.forestId = forestId;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    return result;
  }

  UpdateForestRequest._();

  factory UpdateForestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateForestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateForestRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'forestId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateForestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateForestRequest copyWith(void Function(UpdateForestRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateForestRequest))
          as UpdateForestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateForestRequest create() => UpdateForestRequest._();
  @$core.override
  UpdateForestRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateForestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateForestRequest>(create);
  static UpdateForestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get forestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set forestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearForestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);
}

/// Forest 삭제 RPC
class DeleteForestRequest extends $pb.GeneratedMessage {
  factory DeleteForestRequest({
    $core.String? forestId,
  }) {
    final result = create();
    if (forestId != null) result.forestId = forestId;
    return result;
  }

  DeleteForestRequest._();

  factory DeleteForestRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteForestRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteForestRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'forestId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteForestRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteForestRequest copyWith(void Function(DeleteForestRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteForestRequest))
          as DeleteForestRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteForestRequest create() => DeleteForestRequest._();
  @$core.override
  DeleteForestRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeleteForestRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteForestRequest>(create);
  static DeleteForestRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get forestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set forestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasForestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearForestId() => $_clearField(1);
}

class DeleteForestResponse extends $pb.GeneratedMessage {
  factory DeleteForestResponse({
    $core.bool? success,
  }) {
    final result = create();
    if (success != null) result.success = success;
    return result;
  }

  DeleteForestResponse._();

  factory DeleteForestResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteForestResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteForestResponse',
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'success')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteForestResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteForestResponse copyWith(void Function(DeleteForestResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteForestResponse))
          as DeleteForestResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteForestResponse create() => DeleteForestResponse._();
  @$core.override
  DeleteForestResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeleteForestResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteForestResponse>(create);
  static DeleteForestResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get success => $_getBF(0);
  @$pb.TagNumber(1)
  set success($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuccess() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuccess() => $_clearField(1);
}

class UpdateTreeRequest extends $pb.GeneratedMessage {
  factory UpdateTreeRequest({
    $core.String? treeId,
    $core.String? name,
    $core.String? url,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    if (name != null) result.name = name;
    if (url != null) result.url = url;
    return result;
  }

  UpdateTreeRequest._();

  factory UpdateTreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateTreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateTreeRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'url')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateTreeRequest copyWith(void Function(UpdateTreeRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateTreeRequest))
          as UpdateTreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateTreeRequest create() => UpdateTreeRequest._();
  @$core.override
  UpdateTreeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateTreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateTreeRequest>(create);
  static UpdateTreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get url => $_getSZ(2);
  @$pb.TagNumber(3)
  set url($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasUrl() => $_has(2);
  @$pb.TagNumber(3)
  void clearUrl() => $_clearField(3);
}

class DeleteTreeRequest extends $pb.GeneratedMessage {
  factory DeleteTreeRequest({
    $core.String? treeId,
    $core.bool? cascade,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    if (cascade != null) result.cascade = cascade;
    return result;
  }

  DeleteTreeRequest._();

  factory DeleteTreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTreeRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..aOB(2, _omitFieldNames ? '' : 'cascade')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTreeRequest copyWith(void Function(DeleteTreeRequest) updates) =>
      super.copyWith((message) => updates(message as DeleteTreeRequest))
          as DeleteTreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTreeRequest create() => DeleteTreeRequest._();
  @$core.override
  DeleteTreeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeleteTreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTreeRequest>(create);
  static DeleteTreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get cascade => $_getBF(1);
  @$pb.TagNumber(2)
  set cascade($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCascade() => $_has(1);
  @$pb.TagNumber(2)
  void clearCascade() => $_clearField(2);
}

class DeleteTreeResponse extends $pb.GeneratedMessage {
  factory DeleteTreeResponse({
    $core.bool? success,
  }) {
    final result = create();
    if (success != null) result.success = success;
    return result;
  }

  DeleteTreeResponse._();

  factory DeleteTreeResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteTreeResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteTreeResponse',
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'success')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTreeResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteTreeResponse copyWith(void Function(DeleteTreeResponse) updates) =>
      super.copyWith((message) => updates(message as DeleteTreeResponse))
          as DeleteTreeResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteTreeResponse create() => DeleteTreeResponse._();
  @$core.override
  DeleteTreeResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static DeleteTreeResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteTreeResponse>(create);
  static DeleteTreeResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get success => $_getBF(0);
  @$pb.TagNumber(1)
  set success($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuccess() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuccess() => $_clearField(1);
}

class GetTreeRequest extends $pb.GeneratedMessage {
  factory GetTreeRequest({
    $core.String? treeId,
    $core.bool? includeChildren,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    if (includeChildren != null) result.includeChildren = includeChildren;
    return result;
  }

  GetTreeRequest._();

  factory GetTreeRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetTreeRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetTreeRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..aOB(2, _omitFieldNames ? '' : 'includeChildren')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTreeRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetTreeRequest copyWith(void Function(GetTreeRequest) updates) =>
      super.copyWith((message) => updates(message as GetTreeRequest))
          as GetTreeRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetTreeRequest create() => GetTreeRequest._();
  @$core.override
  GetTreeRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetTreeRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetTreeRequest>(create);
  static GetTreeRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get includeChildren => $_getBF(1);
  @$pb.TagNumber(2)
  set includeChildren($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludeChildren() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludeChildren() => $_clearField(2);
}

class Memo extends $pb.GeneratedMessage {
  factory Memo({
    $core.String? treeId,
    $core.String? content,
    $core.int? version,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    if (content != null) result.content = content;
    if (version != null) result.version = version;
    return result;
  }

  Memo._();

  factory Memo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Memo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Memo',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..aOS(2, _omitFieldNames ? '' : 'content')
    ..aI(3, _omitFieldNames ? '' : 'version')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Memo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Memo copyWith(void Function(Memo) updates) =>
      super.copyWith((message) => updates(message as Memo)) as Memo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Memo create() => Memo._();
  @$core.override
  Memo createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static Memo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Memo>(create);
  static Memo? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get content => $_getSZ(1);
  @$pb.TagNumber(2)
  set content($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasContent() => $_has(1);
  @$pb.TagNumber(2)
  void clearContent() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get version => $_getIZ(2);
  @$pb.TagNumber(3)
  set version($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);
}

class UpdateMemoRequest extends $pb.GeneratedMessage {
  factory UpdateMemoRequest({
    Memo? memo,
    $core.bool? force,
  }) {
    final result = create();
    if (memo != null) result.memo = memo;
    if (force != null) result.force = force;
    return result;
  }

  UpdateMemoRequest._();

  factory UpdateMemoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateMemoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateMemoRequest',
      createEmptyInstance: create)
    ..aOM<Memo>(1, _omitFieldNames ? '' : 'memo', subBuilder: Memo.create)
    ..aOB(2, _omitFieldNames ? '' : 'force')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemoRequest copyWith(void Function(UpdateMemoRequest) updates) =>
      super.copyWith((message) => updates(message as UpdateMemoRequest))
          as UpdateMemoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateMemoRequest create() => UpdateMemoRequest._();
  @$core.override
  UpdateMemoRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateMemoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateMemoRequest>(create);
  static UpdateMemoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  Memo get memo => $_getN(0);
  @$pb.TagNumber(1)
  set memo(Memo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMemo() => $_has(0);
  @$pb.TagNumber(1)
  void clearMemo() => $_clearField(1);
  @$pb.TagNumber(1)
  Memo ensureMemo() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get force => $_getBF(1);
  @$pb.TagNumber(2)
  set force($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasForce() => $_has(1);
  @$pb.TagNumber(2)
  void clearForce() => $_clearField(2);
}

class UpdateMemoResponse extends $pb.GeneratedMessage {
  factory UpdateMemoResponse({
    $core.bool? success,
    Memo? newMemo,
    $core.String? syncedAt,
  }) {
    final result = create();
    if (success != null) result.success = success;
    if (newMemo != null) result.newMemo = newMemo;
    if (syncedAt != null) result.syncedAt = syncedAt;
    return result;
  }

  UpdateMemoResponse._();

  factory UpdateMemoResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateMemoResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateMemoResponse',
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'success')
    ..aOM<Memo>(2, _omitFieldNames ? '' : 'newMemo', subBuilder: Memo.create)
    ..aOS(3, _omitFieldNames ? '' : 'syncedAt')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemoResponse clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateMemoResponse copyWith(void Function(UpdateMemoResponse) updates) =>
      super.copyWith((message) => updates(message as UpdateMemoResponse))
          as UpdateMemoResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateMemoResponse create() => UpdateMemoResponse._();
  @$core.override
  UpdateMemoResponse createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static UpdateMemoResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateMemoResponse>(create);
  static UpdateMemoResponse? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get success => $_getBF(0);
  @$pb.TagNumber(1)
  set success($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasSuccess() => $_has(0);
  @$pb.TagNumber(1)
  void clearSuccess() => $_clearField(1);

  @$pb.TagNumber(2)
  Memo get newMemo => $_getN(1);
  @$pb.TagNumber(2)
  set newMemo(Memo value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasNewMemo() => $_has(1);
  @$pb.TagNumber(2)
  void clearNewMemo() => $_clearField(2);
  @$pb.TagNumber(2)
  Memo ensureNewMemo() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get syncedAt => $_getSZ(2);
  @$pb.TagNumber(3)
  set syncedAt($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSyncedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearSyncedAt() => $_clearField(3);
}

class GetMemoRequest extends $pb.GeneratedMessage {
  factory GetMemoRequest({
    $core.String? treeId,
  }) {
    final result = create();
    if (treeId != null) result.treeId = treeId;
    return result;
  }

  GetMemoRequest._();

  factory GetMemoRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetMemoRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetMemoRequest',
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'treeId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMemoRequest clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetMemoRequest copyWith(void Function(GetMemoRequest) updates) =>
      super.copyWith((message) => updates(message as GetMemoRequest))
          as GetMemoRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetMemoRequest create() => GetMemoRequest._();
  @$core.override
  GetMemoRequest createEmptyInstance() => create();
  @$core.pragma('dart2js:noInline')
  static GetMemoRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetMemoRequest>(create);
  static GetMemoRequest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get treeId => $_getSZ(0);
  @$pb.TagNumber(1)
  set treeId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTreeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTreeId() => $_clearField(1);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
