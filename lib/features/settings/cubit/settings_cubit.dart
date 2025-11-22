import 'dart:developer';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:network_info_plus/network_info_plus.dart';

part 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  void updateWebUrl(String url) {
    emit(state.copyWith(webUrl: url));
  }

  void updateSelectedDevice(String device) {
    emit(state.copyWith(selectedDevice: device));
  }

  Future<void> loadSettings() async {
    emit(state.copyWith(isLoading: true));

    await Future.wait([_scanWifiDevices(), _scanBluetoothDevices()]);

    emit(state.copyWith(isLoading: false));
  }

  Future<void> _scanWifiDevices() async {
    try {
      final wifiName = await NetworkInfo().getWifiName();
      final devices = [wifiName ?? 'Unknown WiFi'];

      emit(state.copyWith(wifiDevices: devices));
    } catch (e) {
      log('WiFi scan error: $e');
    }
  }

  Future<void> _scanBluetoothDevices() async {
    try {
      final List<BluetoothDevice> devices = [];
      final results = <String>[];

      FlutterBluePlus.scanResults.listen((scanResults) {
        log('Bluetooth Devices: $scanResults');
        for (var result in scanResults) {
          if (result.device.platformName.isNotEmpty &&
              !devices.contains(result.device)) {
            devices.add(result.device);
            results.add(result.device.platformName);
          }
        }
      });

      await FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));
      await Future.delayed(const Duration(seconds: 4));
      await FlutterBluePlus.stopScan();

      log('Bluetooth Devices: $results');

      emit(state.copyWith(bluetoothDevices: results));
    } catch (e) {
      log('Bluetooth scan error: $e');
    }
  }
}
