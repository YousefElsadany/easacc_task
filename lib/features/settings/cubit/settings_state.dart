part of 'settings_cubit.dart';

class SettingsState extends Equatable {
  final String webUrl;
  final List<String> wifiDevices;
  final List<String> bluetoothDevices;
  final String? selectedDevice;
  final bool isLoading;

  const SettingsState({
    this.webUrl = 'https://google.com',
    this.wifiDevices = const [],
    this.bluetoothDevices = const [],
    this.selectedDevice,
    this.isLoading = false,
  });

  SettingsState copyWith({
    String? webUrl,
    List<String>? wifiDevices,
    List<String>? bluetoothDevices,
    String? selectedDevice,
    bool? isLoading,
  }) {
    return SettingsState(
      webUrl: webUrl ?? this.webUrl,
      wifiDevices: wifiDevices ?? this.wifiDevices,
      bluetoothDevices: bluetoothDevices ?? this.bluetoothDevices,
      selectedDevice: selectedDevice ?? this.selectedDevice,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  List<Object?> get props => [
        webUrl,
        wifiDevices,
        bluetoothDevices,
        selectedDevice,
        isLoading,
      ];
}