// import 'package:get_it/get_it.dart';
// import 'package:gowa_elmanhag_flutter/core/api/api_manager.dart';
// import 'package:gowa_elmanhag_flutter/core/api/dio_factory.dart';
// import 'package:gowa_elmanhag_flutter/features/translation/cubit/localization_cubit.dart';

// /// The global GetIt instance for dependency injection.
// final getIt = GetIt.instance;

// /// Registers dependencies with GetIt.
// /// This should be called at app startup to configure singletons.
// Future<void> setupGetIt() async {
//   final dio = await DioFactory.getDio();
//   getIt.registerLazySingleton<ApiManager>(() => ApiManager(dio: dio));

//   getIt.registerSingleton<LocaleCubit>(LocaleCubit());
// }
