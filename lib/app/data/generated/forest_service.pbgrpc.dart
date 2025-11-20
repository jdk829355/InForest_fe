// This is a generated file - do not edit.
//
// Generated from forest_service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:grpc/service_api.dart' as $grpc;
import 'package:protobuf/protobuf.dart' as $pb;

import 'forest_service.pb.dart' as $0;

export 'forest_service.pb.dart';

@$pb.GrpcServiceName('ForestService')
class ForestServiceClient extends $grpc.Client {
  /// The hostname for this service.
  static const $core.String defaultHost = '';

  /// OAuth scopes needed for the client.
  static const $core.List<$core.String> oauthScopes = [
    '',
  ];

  ForestServiceClient(super.channel, {super.options, super.interceptors});

  $grpc.ResponseFuture<$0.GetForestsByUserResponse> getForestsByUser(
    $0.GetForestsByUserRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getForestsByUser, request, options: options);
  }

  $grpc.ResponseFuture<$0.GetForestResponse> getForest(
    $0.GetForestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getForest, request, options: options);
  }

  $grpc.ResponseFuture<$0.Tree> getTree(
    $0.GetTreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getTree, request, options: options);
  }

  $grpc.ResponseFuture<$0.Forest> createForest(
    $0.CreateForestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createForest, request, options: options);
  }

  $grpc.ResponseFuture<$0.CreateTreeResponse> createTree(
    $0.CreateTreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$createTree, request, options: options);
  }

  $grpc.ResponseFuture<$0.Forest> updateForest(
    $0.UpdateForestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateForest, request, options: options);
  }

  $grpc.ResponseFuture<$0.Tree> updateTree(
    $0.UpdateTreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateTree, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteForestResponse> deleteForest(
    $0.DeleteForestRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteForest, request, options: options);
  }

  $grpc.ResponseFuture<$0.DeleteTreeResponse> deleteTree(
    $0.DeleteTreeRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$deleteTree, request, options: options);
  }

  $grpc.ResponseFuture<$0.UpdateMemoResponse> updateMemo(
    $0.UpdateMemoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$updateMemo, request, options: options);
  }

  $grpc.ResponseFuture<$0.Memo> getMemo(
    $0.GetMemoRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createUnaryCall(_$getMemo, request, options: options);
  }

  $grpc.ResponseStream<$0.GetSummaryResponse> getSummary(
    $0.GetSummaryRequest request, {
    $grpc.CallOptions? options,
  }) {
    return $createStreamingCall(
        _$getSummary, $async.Stream.fromIterable([request]),
        options: options);
  }

  // method descriptors

  static final _$getForestsByUser = $grpc.ClientMethod<
          $0.GetForestsByUserRequest, $0.GetForestsByUserResponse>(
      '/ForestService/GetForestsByUser',
      ($0.GetForestsByUserRequest value) => value.writeToBuffer(),
      $0.GetForestsByUserResponse.fromBuffer);
  static final _$getForest =
      $grpc.ClientMethod<$0.GetForestRequest, $0.GetForestResponse>(
          '/ForestService/GetForest',
          ($0.GetForestRequest value) => value.writeToBuffer(),
          $0.GetForestResponse.fromBuffer);
  static final _$getTree = $grpc.ClientMethod<$0.GetTreeRequest, $0.Tree>(
      '/ForestService/GetTree',
      ($0.GetTreeRequest value) => value.writeToBuffer(),
      $0.Tree.fromBuffer);
  static final _$createForest =
      $grpc.ClientMethod<$0.CreateForestRequest, $0.Forest>(
          '/ForestService/CreateForest',
          ($0.CreateForestRequest value) => value.writeToBuffer(),
          $0.Forest.fromBuffer);
  static final _$createTree =
      $grpc.ClientMethod<$0.CreateTreeRequest, $0.CreateTreeResponse>(
          '/ForestService/CreateTree',
          ($0.CreateTreeRequest value) => value.writeToBuffer(),
          $0.CreateTreeResponse.fromBuffer);
  static final _$updateForest =
      $grpc.ClientMethod<$0.UpdateForestRequest, $0.Forest>(
          '/ForestService/UpdateForest',
          ($0.UpdateForestRequest value) => value.writeToBuffer(),
          $0.Forest.fromBuffer);
  static final _$updateTree = $grpc.ClientMethod<$0.UpdateTreeRequest, $0.Tree>(
      '/ForestService/UpdateTree',
      ($0.UpdateTreeRequest value) => value.writeToBuffer(),
      $0.Tree.fromBuffer);
  static final _$deleteForest =
      $grpc.ClientMethod<$0.DeleteForestRequest, $0.DeleteForestResponse>(
          '/ForestService/DeleteForest',
          ($0.DeleteForestRequest value) => value.writeToBuffer(),
          $0.DeleteForestResponse.fromBuffer);
  static final _$deleteTree =
      $grpc.ClientMethod<$0.DeleteTreeRequest, $0.DeleteTreeResponse>(
          '/ForestService/DeleteTree',
          ($0.DeleteTreeRequest value) => value.writeToBuffer(),
          $0.DeleteTreeResponse.fromBuffer);
  static final _$updateMemo =
      $grpc.ClientMethod<$0.UpdateMemoRequest, $0.UpdateMemoResponse>(
          '/ForestService/UpdateMemo',
          ($0.UpdateMemoRequest value) => value.writeToBuffer(),
          $0.UpdateMemoResponse.fromBuffer);
  static final _$getMemo = $grpc.ClientMethod<$0.GetMemoRequest, $0.Memo>(
      '/ForestService/GetMemo',
      ($0.GetMemoRequest value) => value.writeToBuffer(),
      $0.Memo.fromBuffer);
  static final _$getSummary =
      $grpc.ClientMethod<$0.GetSummaryRequest, $0.GetSummaryResponse>(
          '/ForestService/GetSummary',
          ($0.GetSummaryRequest value) => value.writeToBuffer(),
          $0.GetSummaryResponse.fromBuffer);
}

@$pb.GrpcServiceName('ForestService')
abstract class ForestServiceBase extends $grpc.Service {
  $core.String get $name => 'ForestService';

  ForestServiceBase() {
    $addMethod($grpc.ServiceMethod<$0.GetForestsByUserRequest,
            $0.GetForestsByUserResponse>(
        'GetForestsByUser',
        getForestsByUser_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.GetForestsByUserRequest.fromBuffer(value),
        ($0.GetForestsByUserResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetForestRequest, $0.GetForestResponse>(
        'GetForest',
        getForest_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetForestRequest.fromBuffer(value),
        ($0.GetForestResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetTreeRequest, $0.Tree>(
        'GetTree',
        getTree_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetTreeRequest.fromBuffer(value),
        ($0.Tree value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateForestRequest, $0.Forest>(
        'CreateForest',
        createForest_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.CreateForestRequest.fromBuffer(value),
        ($0.Forest value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.CreateTreeRequest, $0.CreateTreeResponse>(
        'CreateTree',
        createTree_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.CreateTreeRequest.fromBuffer(value),
        ($0.CreateTreeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateForestRequest, $0.Forest>(
        'UpdateForest',
        updateForest_Pre,
        false,
        false,
        ($core.List<$core.int> value) =>
            $0.UpdateForestRequest.fromBuffer(value),
        ($0.Forest value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateTreeRequest, $0.Tree>(
        'UpdateTree',
        updateTree_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateTreeRequest.fromBuffer(value),
        ($0.Tree value) => value.writeToBuffer()));
    $addMethod(
        $grpc.ServiceMethod<$0.DeleteForestRequest, $0.DeleteForestResponse>(
            'DeleteForest',
            deleteForest_Pre,
            false,
            false,
            ($core.List<$core.int> value) =>
                $0.DeleteForestRequest.fromBuffer(value),
            ($0.DeleteForestResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.DeleteTreeRequest, $0.DeleteTreeResponse>(
        'DeleteTree',
        deleteTree_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.DeleteTreeRequest.fromBuffer(value),
        ($0.DeleteTreeResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.UpdateMemoRequest, $0.UpdateMemoResponse>(
        'UpdateMemo',
        updateMemo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.UpdateMemoRequest.fromBuffer(value),
        ($0.UpdateMemoResponse value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetMemoRequest, $0.Memo>(
        'GetMemo',
        getMemo_Pre,
        false,
        false,
        ($core.List<$core.int> value) => $0.GetMemoRequest.fromBuffer(value),
        ($0.Memo value) => value.writeToBuffer()));
    $addMethod($grpc.ServiceMethod<$0.GetSummaryRequest, $0.GetSummaryResponse>(
        'GetSummary',
        getSummary_Pre,
        false,
        true,
        ($core.List<$core.int> value) => $0.GetSummaryRequest.fromBuffer(value),
        ($0.GetSummaryResponse value) => value.writeToBuffer()));
  }

  $async.Future<$0.GetForestsByUserResponse> getForestsByUser_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.GetForestsByUserRequest> $request) async {
    return getForestsByUser($call, await $request);
  }

  $async.Future<$0.GetForestsByUserResponse> getForestsByUser(
      $grpc.ServiceCall call, $0.GetForestsByUserRequest request);

  $async.Future<$0.GetForestResponse> getForest_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetForestRequest> $request) async {
    return getForest($call, await $request);
  }

  $async.Future<$0.GetForestResponse> getForest(
      $grpc.ServiceCall call, $0.GetForestRequest request);

  $async.Future<$0.Tree> getTree_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetTreeRequest> $request) async {
    return getTree($call, await $request);
  }

  $async.Future<$0.Tree> getTree(
      $grpc.ServiceCall call, $0.GetTreeRequest request);

  $async.Future<$0.Forest> createForest_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateForestRequest> $request) async {
    return createForest($call, await $request);
  }

  $async.Future<$0.Forest> createForest(
      $grpc.ServiceCall call, $0.CreateForestRequest request);

  $async.Future<$0.CreateTreeResponse> createTree_Pre($grpc.ServiceCall $call,
      $async.Future<$0.CreateTreeRequest> $request) async {
    return createTree($call, await $request);
  }

  $async.Future<$0.CreateTreeResponse> createTree(
      $grpc.ServiceCall call, $0.CreateTreeRequest request);

  $async.Future<$0.Forest> updateForest_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UpdateForestRequest> $request) async {
    return updateForest($call, await $request);
  }

  $async.Future<$0.Forest> updateForest(
      $grpc.ServiceCall call, $0.UpdateForestRequest request);

  $async.Future<$0.Tree> updateTree_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UpdateTreeRequest> $request) async {
    return updateTree($call, await $request);
  }

  $async.Future<$0.Tree> updateTree(
      $grpc.ServiceCall call, $0.UpdateTreeRequest request);

  $async.Future<$0.DeleteForestResponse> deleteForest_Pre(
      $grpc.ServiceCall $call,
      $async.Future<$0.DeleteForestRequest> $request) async {
    return deleteForest($call, await $request);
  }

  $async.Future<$0.DeleteForestResponse> deleteForest(
      $grpc.ServiceCall call, $0.DeleteForestRequest request);

  $async.Future<$0.DeleteTreeResponse> deleteTree_Pre($grpc.ServiceCall $call,
      $async.Future<$0.DeleteTreeRequest> $request) async {
    return deleteTree($call, await $request);
  }

  $async.Future<$0.DeleteTreeResponse> deleteTree(
      $grpc.ServiceCall call, $0.DeleteTreeRequest request);

  $async.Future<$0.UpdateMemoResponse> updateMemo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.UpdateMemoRequest> $request) async {
    return updateMemo($call, await $request);
  }

  $async.Future<$0.UpdateMemoResponse> updateMemo(
      $grpc.ServiceCall call, $0.UpdateMemoRequest request);

  $async.Future<$0.Memo> getMemo_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetMemoRequest> $request) async {
    return getMemo($call, await $request);
  }

  $async.Future<$0.Memo> getMemo(
      $grpc.ServiceCall call, $0.GetMemoRequest request);

  $async.Stream<$0.GetSummaryResponse> getSummary_Pre($grpc.ServiceCall $call,
      $async.Future<$0.GetSummaryRequest> $request) async* {
    yield* getSummary($call, await $request);
  }

  $async.Stream<$0.GetSummaryResponse> getSummary(
      $grpc.ServiceCall call, $0.GetSummaryRequest request);
}
