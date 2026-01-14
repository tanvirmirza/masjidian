import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masjidian/domain/entities/mosque.dart';
import 'package:masjidian/domain/usecases/mosque_usecases.dart';

// Events
abstract class MosqueEvent extends Equatable {
  const MosqueEvent();

  @override
  List<Object?> get props => [];
}

class GetNearbyMosquesEvent extends MosqueEvent {
  final double latitude;
  final double longitude;

  const GetNearbyMosquesEvent({
    required this.latitude,
    required this.longitude,
  });

  @override
  List<Object?> get props => [latitude, longitude];
}

class GetMosqueDetailsEvent extends MosqueEvent {
  final String mosqueId;

  const GetMosqueDetailsEvent({required this.mosqueId});

  @override
  List<Object?> get props => [mosqueId];
}

// States
abstract class MosqueState extends Equatable {
  const MosqueState();

  @override
  List<Object?> get props => [];
}

class MosqueInitial extends MosqueState {
  const MosqueInitial();
}

class MosqueLoading extends MosqueState {
  const MosqueLoading();
}

class NearbyMosquesLoaded extends MosqueState {
  final List<Mosque> mosques;

  const NearbyMosquesLoaded({required this.mosques});

  @override
  List<Object?> get props => [mosques];
}

class MosqueDetailsLoaded extends MosqueState {
  final Mosque mosque;

  const MosqueDetailsLoaded({required this.mosque});

  @override
  List<Object?> get props => [mosque];
}

class MosqueError extends MosqueState {
  final String message;

  const MosqueError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class MosqueBloc extends Bloc<MosqueEvent, MosqueState> {
  final GetNearbyMosques getNearbyMosques;
  final GetMosqueDetails getMosqueDetails;

  MosqueBloc({
    required this.getNearbyMosques,
    required this.getMosqueDetails,
  }) : super(const MosqueInitial()) {
    on<GetNearbyMosquesEvent>(_onGetNearbyMosques);
    on<GetMosqueDetailsEvent>(_onGetMosqueDetails);
  }

  Future<void> _onGetNearbyMosques(
    GetNearbyMosquesEvent event,
    Emitter<MosqueState> emit,
  ) async {
    emit(const MosqueLoading());
    final result = await getNearbyMosques(
      GetNearbyMosquesParams(
        latitude: event.latitude,
        longitude: event.longitude,
      ),
    );

    result.fold(
      (failure) => emit(MosqueError(message: failure.message)),
      (mosques) => emit(NearbyMosquesLoaded(mosques: mosques)),
    );
  }

  Future<void> _onGetMosqueDetails(
    GetMosqueDetailsEvent event,
    Emitter<MosqueState> emit,
  ) async {
    emit(const MosqueLoading());
    final result = await getMosqueDetails(
      GetMosqueDetailsParams(mosqueId: event.mosqueId),
    );

    result.fold(
      (failure) => emit(MosqueError(message: failure.message)),
      (mosque) => emit(MosqueDetailsLoaded(mosque: mosque)),
    );
  }
}
