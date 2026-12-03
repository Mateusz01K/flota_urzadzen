/// Serverpod message channels that carry changes to the open panels.
const fleetChannel = 'fleet';
const alertsChannel = 'alerts';

String deviceChannel(int deviceId) => 'device_$deviceId';
