import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';

final getIt = GetIt.instance;

// This function will be extended by build_runner
// After running: dart run build_runner build
// The generated code will be added here
@InjectableInit()
Future<GetIt> configureDependencies() async {
  // TODO: Run 'dart run build_runner build' to generate dependency injection code
  // After generation, this function will be extended with getIt.init() call
  return getIt;
}

