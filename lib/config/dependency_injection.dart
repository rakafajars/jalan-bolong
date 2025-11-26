// import 'package:get_it/get_it.dart';

// final sl = GetIt.instance;

Future<void> setupDependencyInjection() async {
  // TODO: Register dependencies here

  // Example:
  // // External
  // sl.registerLazySingleton(() => http.Client());
  // sl.registerLazySingleton(() => SharedPreferences.getInstance());

  // // Data sources
  // sl.registerLazySingleton<AuthRemoteDataSource>(
  //   () => AuthRemoteDataSourceImpl(client: sl()),
  // );
  // sl.registerLazySingleton<AuthLocalDataSource>(
  //   () => AuthLocalDataSourceImpl(sharedPreferences: sl()),
  // );

  // // Repositories
  // sl.registerLazySingleton<AuthRepository>(
  //   () => AuthRepositoryImpl(
  //     remoteDataSource: sl(),
  //     localDataSource: sl(),
  //   ),
  // );

  // // Use cases
  // sl.registerLazySingleton(() => Login(sl()));

  // // BLoC / Providers
  // sl.registerFactory(
  //   () => AuthBloc(
  //     login: sl(),
  //   ),
  // );
}
