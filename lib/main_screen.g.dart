// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'main_screen.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$databaseRepositoryHash() =>
    r'3026234c70fcc2dde9d7489de6c73505d9695d0a';

/// See also [databaseRepository].
@ProviderFor(databaseRepository)
final databaseRepositoryProvider = Provider<DatabaseRepository>.internal(
  databaseRepository,
  name: r'databaseRepositoryProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$databaseRepositoryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef DatabaseRepositoryRef = ProviderRef<DatabaseRepository>;
String _$shoppingCartHash() => r'179c2b9fecf822ea23adba862eab2dd668795119';

/// See also [ShoppingCart].
@ProviderFor(ShoppingCart)
final shoppingCartProvider =
    AutoDisposeNotifierProvider<ShoppingCart, List<ShoppingItem>>.internal(
      ShoppingCart.new,
      name: r'shoppingCartProvider',
      debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
          ? null
          : _$shoppingCartHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

typedef _$ShoppingCart = AutoDisposeNotifier<List<ShoppingItem>>;
String _$counterHash() => r'dae67e44133cfcea2b08ab5eace07d8554509bb8';

/// See also [Counter].
@ProviderFor(Counter)
final counterProvider = AutoDisposeNotifierProvider<Counter, int>.internal(
  Counter.new,
  name: r'counterProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$counterHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Counter = AutoDisposeNotifier<int>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
