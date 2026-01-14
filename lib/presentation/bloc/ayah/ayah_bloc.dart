import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masjidian/domain/entities/ayah.dart';
import 'package:masjidian/domain/usecases/ayah_usecases.dart';

// Events
abstract class AyahEvent extends Equatable {
  const AyahEvent();

  @override
  List<Object?> get props => [];
}

class GetMoodBasedAyahEvent extends AyahEvent {
  final String mood;

  const GetMoodBasedAyahEvent({required this.mood});

  @override
  List<Object?> get props => [mood];
}

class GetAyahOfDayEvent extends AyahEvent {
  const GetAyahOfDayEvent();
}

// States
abstract class AyahState extends Equatable {
  const AyahState();

  @override
  List<Object?> get props => [];
}

class AyahInitial extends AyahState {
  const AyahInitial();
}

class AyahLoading extends AyahState {
  const AyahLoading();
}

class AyahLoaded extends AyahState {
  final Ayah ayah;

  const AyahLoaded({required this.ayah});

  @override
  List<Object?> get props => [ayah];
}

class AyahError extends AyahState {
  final String message;

  const AyahError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class AyahBloc extends Bloc<AyahEvent, AyahState> {
  final GetMoodBasedAyah getMoodBasedAyah;
  final GetAyahOfDay getAyahOfDay;

  AyahBloc({
    required this.getMoodBasedAyah,
    required this.getAyahOfDay,
  }) : super(const AyahInitial()) {
    on<GetMoodBasedAyahEvent>(_onGetMoodBasedAyah);
    on<GetAyahOfDayEvent>(_onGetAyahOfDay);
  }

  Future<void> _onGetMoodBasedAyah(
    GetMoodBasedAyahEvent event,
    Emitter<AyahState> emit,
  ) async {
    emit(const AyahLoading());
    final result = await getMoodBasedAyah(
      GetMoodBasedAyahParams(mood: event.mood),
    );

    result.fold(
      (failure) => emit(AyahError(message: failure.message)),
      (ayah) => emit(AyahLoaded(ayah: ayah)),
    );
  }

  Future<void> _onGetAyahOfDay(
    GetAyahOfDayEvent event,
    Emitter<AyahState> emit,
  ) async {
    emit(const AyahLoading());
    final result = await getAyahOfDay(const NoParams());

    result.fold(
      (failure) => emit(AyahError(message: failure.message)),
      (ayah) => emit(AyahLoaded(ayah: ayah)),
    );
  }
}
