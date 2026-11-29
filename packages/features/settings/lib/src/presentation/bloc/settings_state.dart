import 'package:equatable/equatable.dart';

import '../../domain/entities/app_settings.dart';

sealed class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object?> get props => [];
}

final class SettingsInitial extends SettingsState {
  const SettingsInitial();
}

final class SettingsLoading extends SettingsState {
  const SettingsLoading();
}

final class SettingsLoaded extends SettingsState {
  final AppSettingsEntity settings;

  /// Why the last change couldn't be saved; [settings] still hold the values
  /// that were saved. The settings stay loaded, so the next change is tried
  /// again instead of being ignored.
  final String? saveError;

  /// Counts failed saves, so the same error twice is still a new state.
  final int failedSaves;

  const SettingsLoaded(this.settings, {this.saveError, this.failedSaves = 0});

  SettingsLoaded copyWith({AppSettingsEntity? settings}) {
    return SettingsLoaded(settings ?? this.settings);
  }

  /// The same settings, with [message] for the change that wasn't saved.
  SettingsLoaded failedToSave(String message) => SettingsLoaded(
    settings,
    saveError: message,
    failedSaves: failedSaves + 1,
  );

  @override
  List<Object?> get props => [settings, saveError, failedSaves];
}

final class SettingsError extends SettingsState {
  final String message;

  const SettingsError(this.message);

  @override
  List<Object?> get props => [message];
}
