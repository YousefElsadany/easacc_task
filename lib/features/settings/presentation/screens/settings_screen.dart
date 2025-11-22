import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/settings_cubit.dart';

class SettingsScreen extends StatelessWidget {
  final TextEditingController urlController = TextEditingController();

  SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        actions: [
          IconButton(
            icon: const Icon(Icons.web),
            onPressed: () {
              Navigator.pushNamed(context, '/webview');
            },
          ),
        ],
      ),
      body: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, state) {
          urlController.text = state.webUrl;
          
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: urlController,
                  decoration: const InputDecoration(
                    labelText: 'Web URL',
                    hintText: 'Enter website URL',
                    border: OutlineInputBorder(),
                  ),
                  onChanged: (value) {
                    context.read<SettingsCubit>().updateWebUrl(value);
                  },
                ),
                const SizedBox(height: 20),
                _buildDeviceDropdown(
                  'WiFi Devices',
                  state.wifiDevices,
                  state.selectedDevice,
                  context,
                ),
                const SizedBox(height: 20),
                _buildDeviceDropdown(
                  'Bluetooth Devices',
                  state.bluetoothDevices,
                  state.selectedDevice,
                  context,
                ),
                if (state.isLoading)
                  const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: CircularProgressIndicator(),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDeviceDropdown(
    String title,
    List<String> devices,
    String? selectedDevice,
    BuildContext context,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        DropdownButtonFormField<String>(
          value: selectedDevice,
          items: devices.map((device) {
            return DropdownMenuItem(
              value: device,
              child: Text(device),
            );
          }).toList(),
          onChanged: (value) {
            context.read<SettingsCubit>().updateSelectedDevice(value!);
          },
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            hintText: 'Select device',
          ),
        ),
      ],
    );
  }
}