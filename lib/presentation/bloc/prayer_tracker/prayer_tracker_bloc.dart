import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:masjidian/domain/entities/prayer_log.dart';
import 'package:masjidian/domain/usecases/prayer_tracker_usecases.dart';
import 'package:uuid/uuid.dart';

// Events
abstract class PrayerTrackerEvent extends Equatable {
  const PrayerTrackerEvent();

  @override
  List<Object?> get props => [];
}

class SavePrayerLogEvent extends PrayerTrackerEvent {
  final String userId;
  final String prayerName;
  final bool prayed;
  final bool inJamaat;
  final String? mosqueId;

  const SavePrayerLogEvent({
    required this.userId,
    required this.prayerName,
    required this.prayed,
    required this.inJamaat,
    this.mosqueId,
  });

  @override
  List<Object?> get props => [userId, prayerName, prayed, inJamaat, mosqueId];
}

class GetPrayerLogsEvent extends PrayerTrackerEvent {
  final String userId;

  const GetPrayerLogsEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}

// States
abstract class PrayerTrackerState extends Equatable {
  const PrayerTrackerState();

  @override
  List<Object?> get props => [];
}

class PrayerTrackerInitial extends PrayerTrackerState {
  const PrayerTrackerInitial();
}

class PrayerTrackerLoading extends PrayerTrackerState {
  const PrayerTrackerLoading();
}

class PrayerLogSaved extends PrayerTrackerState {
  const PrayerLogSaved();
}

class PrayerLogsLoaded extends PrayerTrackerState {
  final List<PrayerLog> logs;

  const PrayerLogsLoaded({required this.logs});

  @override
  List<Object?> get props => [logs];
}

class PrayerTrackerError extends PrayerTrackerState {
  final String message;

  const PrayerTrackerError({required this.message});

  @override
  List<Object?> get props => [message];
}

// BLoC
class PrayerTrackerBloc extends Bloc<PrayerTrackerEvent, PrayerTrackerState> {
  final SavePrayerLog savePrayerLog;
  final GetPrayerLogs getPrayerLogs;

  PrayerTrackerBloc({
    required this.savePrayerLog,
    required this.getPrayerLogs,
  }) : super(const PrayerTrackerInitial()) {
    on<SavePrayerLogEvent>(_onSavePrayerLog);
    on<GetPrayerLogsEvent>(_onGetPrayerLogs);
  }

  Future<void> _onSavePrayerLog(
    SavePrayerLogEvent event,
    Emitter<PrayerTrackerState> emit,
  ) async {
    emit(const PrayerTrackerLoading());
    final prayerLog = PrayerLog(
      id: const Uuid().v4(),
      userId: event.userId,
      prayerName: event.prayerName,
      date: DateTime.now(),
      prayed: event.prayed,
      inJamaat: event.inJamaat,
      mosqueId: event.mosqueId,
    );

    final result = await savePrayerLog(SavePrayerLogParams(prayerLog: prayerLog));

    result.fold(
      (failure) => emit(PrayerTrackerError(message: failure.message)),
      (_) => emit(const PrayerLogSaved()),
    );
  }

  Future<void> _onGetPrayerLogs(
    GetPrayerLogsEvent event,
    Emitter<PrayerTrackerState> emit,
  ) async {
    emit(const PrayerTrackerLoading());
    final result = await getPrayerLogs(GetPrayerLogsParams(userId: event.userId));

    result.fold(
      (failure) => emit(PrayerTrackerError(message: failure.message)),
      (logs) => emit(PrayerLogsLoaded(logs: logs)),
    );
  }
}
