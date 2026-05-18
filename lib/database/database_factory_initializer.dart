import 'database_factory_initializer_stub.dart'
    if (dart.library.ffi) 'database_factory_initializer_ffi.dart';

Future<void> configureDatabaseFactory() async {
  configureDatabaseFactoryForPlatform();
}
