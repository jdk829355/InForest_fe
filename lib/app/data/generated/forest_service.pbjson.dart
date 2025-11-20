// This is a generated file - do not edit.
//
// Generated from forest_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use getSummaryRequestDescriptor instead')
const GetSummaryRequest$json = {
  '1': 'GetSummaryRequest',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
  ],
};

/// Descriptor for `GetSummaryRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSummaryRequestDescriptor = $convert.base64Decode(
    'ChFHZXRTdW1tYXJ5UmVxdWVzdBIXCgd0cmVlX2lkGAEgASgJUgZ0cmVlSWQ=');

@$core.Deprecated('Use getSummaryResponseDescriptor instead')
const GetSummaryResponse$json = {
  '1': 'GetSummaryResponse',
  '2': [
    {'1': 'summary', '3': 1, '4': 1, '5': 9, '10': 'summary'},
    {'1': 'status', '3': 2, '4': 1, '5': 9, '10': 'status'},
  ],
};

/// Descriptor for `GetSummaryResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSummaryResponseDescriptor = $convert.base64Decode(
    'ChJHZXRTdW1tYXJ5UmVzcG9uc2USGAoHc3VtbWFyeRgBIAEoCVIHc3VtbWFyeRIWCgZzdGF0dX'
    'MYAiABKAlSBnN0YXR1cw==');

@$core.Deprecated('Use getForestsByUserRequestDescriptor instead')
const GetForestsByUserRequest$json = {
  '1': 'GetForestsByUserRequest',
  '2': [
    {'1': 'include_children', '3': 1, '4': 1, '5': 8, '10': 'includeChildren'},
  ],
};

/// Descriptor for `GetForestsByUserRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getForestsByUserRequestDescriptor =
    $convert.base64Decode(
        'ChdHZXRGb3Jlc3RzQnlVc2VyUmVxdWVzdBIpChBpbmNsdWRlX2NoaWxkcmVuGAEgASgIUg9pbm'
        'NsdWRlQ2hpbGRyZW4=');

@$core.Deprecated('Use treeDescriptor instead')
const Tree$json = {
  '1': 'Tree',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
    {'1': 'children', '3': 4, '4': 3, '5': 11, '6': '.Tree', '10': 'children'},
    {'1': 'summary', '3': 5, '4': 1, '5': 9, '10': 'summary'},
  ],
};

/// Descriptor for `Tree`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List treeDescriptor = $convert.base64Decode(
    'CgRUcmVlEg4KAmlkGAEgASgJUgJpZBISCgRuYW1lGAIgASgJUgRuYW1lEhAKA3VybBgDIAEoCV'
    'IDdXJsEiEKCGNoaWxkcmVuGAQgAygLMgUuVHJlZVIIY2hpbGRyZW4SGAoHc3VtbWFyeRgFIAEo'
    'CVIHc3VtbWFyeQ==');

@$core.Deprecated('Use createTreeResponseDescriptor instead')
const CreateTreeResponse$json = {
  '1': 'CreateTreeResponse',
  '2': [
    {'1': 'tree', '3': 1, '4': 1, '5': 11, '6': '.Tree', '10': 'tree'},
    {'1': 'memo', '3': 2, '4': 1, '5': 11, '6': '.Memo', '10': 'memo'},
  ],
};

/// Descriptor for `CreateTreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTreeResponseDescriptor = $convert.base64Decode(
    'ChJDcmVhdGVUcmVlUmVzcG9uc2USGQoEdHJlZRgBIAEoCzIFLlRyZWVSBHRyZWUSGQoEbWVtbx'
    'gCIAEoCzIFLk1lbW9SBG1lbW8=');

@$core.Deprecated('Use createTreeRequestDescriptor instead')
const CreateTreeRequest$json = {
  '1': 'CreateTreeRequest',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
    {'1': 'parent_id', '3': 4, '4': 1, '5': 9, '10': 'parentId'},
  ],
};

/// Descriptor for `CreateTreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createTreeRequestDescriptor = $convert.base64Decode(
    'ChFDcmVhdGVUcmVlUmVxdWVzdBIOCgJpZBgBIAEoCVICaWQSEgoEbmFtZRgCIAEoCVIEbmFtZR'
    'IQCgN1cmwYAyABKAlSA3VybBIbCglwYXJlbnRfaWQYBCABKAlSCHBhcmVudElk');

@$core.Deprecated('Use forestDescriptor instead')
const Forest$json = {
  '1': 'Forest',
  '2': [
    {'1': 'root', '3': 1, '4': 1, '5': 11, '6': '.Tree', '10': 'root'},
    {'1': 'id', '3': 2, '4': 1, '5': 9, '10': 'id'},
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 4, '4': 1, '5': 9, '10': 'description'},
    {'1': 'depth', '3': 5, '4': 1, '5': 5, '10': 'depth'},
    {'1': 'total_trees', '3': 6, '4': 1, '5': 5, '10': 'totalTrees'},
    {'1': 'user_id', '3': 7, '4': 1, '5': 9, '10': 'userId'},
  ],
};

/// Descriptor for `Forest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List forestDescriptor = $convert.base64Decode(
    'CgZGb3Jlc3QSGQoEcm9vdBgBIAEoCzIFLlRyZWVSBHJvb3QSDgoCaWQYAiABKAlSAmlkEhIKBG'
    '5hbWUYAyABKAlSBG5hbWUSIAoLZGVzY3JpcHRpb24YBCABKAlSC2Rlc2NyaXB0aW9uEhQKBWRl'
    'cHRoGAUgASgFUgVkZXB0aBIfCgt0b3RhbF90cmVlcxgGIAEoBVIKdG90YWxUcmVlcxIXCgd1c2'
    'VyX2lkGAcgASgJUgZ1c2VySWQ=');

@$core.Deprecated('Use createForestRequestDescriptor instead')
const CreateForestRequest$json = {
  '1': 'CreateForestRequest',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 2, '4': 1, '5': 9, '10': 'description'},
    {'1': 'root', '3': 4, '4': 1, '5': 11, '6': '.Tree', '10': 'root'},
  ],
};

/// Descriptor for `CreateForestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createForestRequestDescriptor = $convert.base64Decode(
    'ChNDcmVhdGVGb3Jlc3RSZXF1ZXN0EhIKBG5hbWUYASABKAlSBG5hbWUSIAoLZGVzY3JpcHRpb2'
    '4YAiABKAlSC2Rlc2NyaXB0aW9uEhkKBHJvb3QYBCABKAsyBS5UcmVlUgRyb290');

@$core.Deprecated('Use getForestsByUserResponseDescriptor instead')
const GetForestsByUserResponse$json = {
  '1': 'GetForestsByUserResponse',
  '2': [
    {'1': 'forests', '3': 1, '4': 3, '5': 11, '6': '.Forest', '10': 'forests'},
  ],
};

/// Descriptor for `GetForestsByUserResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getForestsByUserResponseDescriptor =
    $convert.base64Decode(
        'ChhHZXRGb3Jlc3RzQnlVc2VyUmVzcG9uc2USIQoHZm9yZXN0cxgBIAMoCzIHLkZvcmVzdFIHZm'
        '9yZXN0cw==');

@$core.Deprecated('Use getForestRequestDescriptor instead')
const GetForestRequest$json = {
  '1': 'GetForestRequest',
  '2': [
    {'1': 'forest_id', '3': 1, '4': 1, '5': 9, '10': 'forestId'},
    {'1': 'include_children', '3': 2, '4': 1, '5': 8, '10': 'includeChildren'},
  ],
};

/// Descriptor for `GetForestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getForestRequestDescriptor = $convert.base64Decode(
    'ChBHZXRGb3Jlc3RSZXF1ZXN0EhsKCWZvcmVzdF9pZBgBIAEoCVIIZm9yZXN0SWQSKQoQaW5jbH'
    'VkZV9jaGlsZHJlbhgCIAEoCFIPaW5jbHVkZUNoaWxkcmVu');

@$core.Deprecated('Use getForestResponseDescriptor instead')
const GetForestResponse$json = {
  '1': 'GetForestResponse',
  '2': [
    {'1': 'forest', '3': 1, '4': 1, '5': 11, '6': '.Forest', '10': 'forest'},
  ],
};

/// Descriptor for `GetForestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getForestResponseDescriptor = $convert.base64Decode(
    'ChFHZXRGb3Jlc3RSZXNwb25zZRIfCgZmb3Jlc3QYASABKAsyBy5Gb3Jlc3RSBmZvcmVzdA==');

@$core.Deprecated('Use updateForestRequestDescriptor instead')
const UpdateForestRequest$json = {
  '1': 'UpdateForestRequest',
  '2': [
    {'1': 'forest_id', '3': 1, '4': 1, '5': 9, '10': 'forestId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
  ],
};

/// Descriptor for `UpdateForestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateForestRequestDescriptor = $convert.base64Decode(
    'ChNVcGRhdGVGb3Jlc3RSZXF1ZXN0EhsKCWZvcmVzdF9pZBgBIAEoCVIIZm9yZXN0SWQSEgoEbm'
    'FtZRgCIAEoCVIEbmFtZRIgCgtkZXNjcmlwdGlvbhgDIAEoCVILZGVzY3JpcHRpb24=');

@$core.Deprecated('Use deleteForestRequestDescriptor instead')
const DeleteForestRequest$json = {
  '1': 'DeleteForestRequest',
  '2': [
    {'1': 'forest_id', '3': 1, '4': 1, '5': 9, '10': 'forestId'},
  ],
};

/// Descriptor for `DeleteForestRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteForestRequestDescriptor =
    $convert.base64Decode(
        'ChNEZWxldGVGb3Jlc3RSZXF1ZXN0EhsKCWZvcmVzdF9pZBgBIAEoCVIIZm9yZXN0SWQ=');

@$core.Deprecated('Use deleteForestResponseDescriptor instead')
const DeleteForestResponse$json = {
  '1': 'DeleteForestResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
  ],
};

/// Descriptor for `DeleteForestResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteForestResponseDescriptor =
    $convert.base64Decode(
        'ChREZWxldGVGb3Jlc3RSZXNwb25zZRIYCgdzdWNjZXNzGAEgASgIUgdzdWNjZXNz');

@$core.Deprecated('Use updateTreeRequestDescriptor instead')
const UpdateTreeRequest$json = {
  '1': 'UpdateTreeRequest',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'url', '3': 3, '4': 1, '5': 9, '10': 'url'},
  ],
};

/// Descriptor for `UpdateTreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateTreeRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVUcmVlUmVxdWVzdBIXCgd0cmVlX2lkGAEgASgJUgZ0cmVlSWQSEgoEbmFtZRgCIA'
    'EoCVIEbmFtZRIQCgN1cmwYAyABKAlSA3VybA==');

@$core.Deprecated('Use deleteTreeRequestDescriptor instead')
const DeleteTreeRequest$json = {
  '1': 'DeleteTreeRequest',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
    {'1': 'cascade', '3': 2, '4': 1, '5': 8, '10': 'cascade'},
  ],
};

/// Descriptor for `DeleteTreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTreeRequestDescriptor = $convert.base64Decode(
    'ChFEZWxldGVUcmVlUmVxdWVzdBIXCgd0cmVlX2lkGAEgASgJUgZ0cmVlSWQSGAoHY2FzY2FkZR'
    'gCIAEoCFIHY2FzY2FkZQ==');

@$core.Deprecated('Use deleteTreeResponseDescriptor instead')
const DeleteTreeResponse$json = {
  '1': 'DeleteTreeResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
  ],
};

/// Descriptor for `DeleteTreeResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteTreeResponseDescriptor =
    $convert.base64Decode(
        'ChJEZWxldGVUcmVlUmVzcG9uc2USGAoHc3VjY2VzcxgBIAEoCFIHc3VjY2Vzcw==');

@$core.Deprecated('Use getTreeRequestDescriptor instead')
const GetTreeRequest$json = {
  '1': 'GetTreeRequest',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
    {'1': 'include_children', '3': 2, '4': 1, '5': 8, '10': 'includeChildren'},
  ],
};

/// Descriptor for `GetTreeRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getTreeRequestDescriptor = $convert.base64Decode(
    'Cg5HZXRUcmVlUmVxdWVzdBIXCgd0cmVlX2lkGAEgASgJUgZ0cmVlSWQSKQoQaW5jbHVkZV9jaG'
    'lsZHJlbhgCIAEoCFIPaW5jbHVkZUNoaWxkcmVu');

@$core.Deprecated('Use memoDescriptor instead')
const Memo$json = {
  '1': 'Memo',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
    {'1': 'content', '3': 2, '4': 1, '5': 9, '10': 'content'},
    {'1': 'version', '3': 3, '4': 1, '5': 5, '10': 'version'},
  ],
};

/// Descriptor for `Memo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List memoDescriptor = $convert.base64Decode(
    'CgRNZW1vEhcKB3RyZWVfaWQYASABKAlSBnRyZWVJZBIYCgdjb250ZW50GAIgASgJUgdjb250ZW'
    '50EhgKB3ZlcnNpb24YAyABKAVSB3ZlcnNpb24=');

@$core.Deprecated('Use updateMemoRequestDescriptor instead')
const UpdateMemoRequest$json = {
  '1': 'UpdateMemoRequest',
  '2': [
    {'1': 'memo', '3': 1, '4': 1, '5': 11, '6': '.Memo', '10': 'memo'},
    {'1': 'force', '3': 2, '4': 1, '5': 8, '10': 'force'},
  ],
};

/// Descriptor for `UpdateMemoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMemoRequestDescriptor = $convert.base64Decode(
    'ChFVcGRhdGVNZW1vUmVxdWVzdBIZCgRtZW1vGAEgASgLMgUuTWVtb1IEbWVtbxIUCgVmb3JjZR'
    'gCIAEoCFIFZm9yY2U=');

@$core.Deprecated('Use updateMemoResponseDescriptor instead')
const UpdateMemoResponse$json = {
  '1': 'UpdateMemoResponse',
  '2': [
    {'1': 'success', '3': 1, '4': 1, '5': 8, '10': 'success'},
    {'1': 'new_memo', '3': 2, '4': 1, '5': 11, '6': '.Memo', '10': 'newMemo'},
    {'1': 'synced_at', '3': 3, '4': 1, '5': 9, '10': 'syncedAt'},
  ],
};

/// Descriptor for `UpdateMemoResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateMemoResponseDescriptor = $convert.base64Decode(
    'ChJVcGRhdGVNZW1vUmVzcG9uc2USGAoHc3VjY2VzcxgBIAEoCFIHc3VjY2VzcxIgCghuZXdfbW'
    'VtbxgCIAEoCzIFLk1lbW9SB25ld01lbW8SGwoJc3luY2VkX2F0GAMgASgJUghzeW5jZWRBdA==');

@$core.Deprecated('Use getMemoRequestDescriptor instead')
const GetMemoRequest$json = {
  '1': 'GetMemoRequest',
  '2': [
    {'1': 'tree_id', '3': 1, '4': 1, '5': 9, '10': 'treeId'},
  ],
};

/// Descriptor for `GetMemoRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getMemoRequestDescriptor = $convert
    .base64Decode('Cg5HZXRNZW1vUmVxdWVzdBIXCgd0cmVlX2lkGAEgASgJUgZ0cmVlSWQ=');
