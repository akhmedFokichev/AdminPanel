import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/example_repository.dart';
import 'example_event.dart';
import 'example_state.dart';

class ExampleBloc extends Bloc<ExampleEvent, ExampleState> {
  final ExampleRepository repository;

  ExampleBloc({required this.repository}) : super(ExampleInitial()) {
    on<GetExamples>(_onGetExamples);
  }

  Future<void> _onGetExamples(
    GetExamples event,
    Emitter<ExampleState> emit,
  ) async {
    emit(ExampleLoading());
    
    final result = await repository.getExamples();
    
    result.fold(
      (failure) => emit(ExampleError(failure.message)),
      (examples) => emit(ExampleLoaded(examples)),
    );
  }
}

