// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userViewModelHash() => r'2bdfce7ba8d8ed0f4090686fa1c97437b0deecbd';

/// ViewModel for user-related operations
/// Handles the business logic and state management for user views
///
/// Copied from [UserViewModel].
@ProviderFor(UserViewModel)
final userViewModelProvider =
    AutoDisposeAsyncNotifierProvider<UserViewModel, List<UserEntity>>.internal(
      UserViewModel.new,
      name: r'userViewModelProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$userViewModelHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$UserViewModel = AutoDisposeAsyncNotifier<List<UserEntity>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
