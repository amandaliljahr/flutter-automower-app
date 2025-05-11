// Logic for connecting to MQTT broker

import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';

// TODO: add MQTT port?

// Call the class from other files when wanting to use it:
// final mqttService = MqttService();
// mqttService.ConnectToMqttBroker(); etc..

class MqttService {
  final client = MqttServerClient.withPort(
    '10.0.2.2',           // Change this to correct IP or physical Android device IP
    'flutter_client_id',  
    9001,                 // Websocket port
  );

  Future<void> connectToMqttBroker() async {
    client.useWebSocket = true;
    client.logging(on: true);
    client.keepAlivePeriod = 60;
    client.onConnected = () => print('Connected');
    client.onDisconnected = () => print('Disconnected');

    // Prepares a connection message
    final connMessage = MqttConnectMessage()
        .withClientIdentifier('flutter_client_id')
        .startClean()
        .withWillQos(MqttQos.atLeastOnce);
    client.connectionMessage = connMessage;

    // Tries to connect to the broker
    try {
      print('Connecting...');
      await client.connect();
    } catch (e) {
      print('Connection failed. Exception: $e');
      client.disconnect();
      return;
    }

    if (client.connectionStatus!.state == MqttConnectionState.connected) {
      print('Connected to MQTT broker');
    
      // Subscribes to robot/status topic
      client.subscribe('robot/status', MqttQos.atLeastOnce);

      // Prints the received messages from the topic that is subscribed to
      client.updates!.listen((List<MqttReceivedMessage<MqttMessage?>> c) {
        final recMess = c[0].payload as MqttPublishMessage;
        final payload =
            MqttPublishPayload.bytesToStringAsString(recMess.payload.message);

        print('Message on ${c[0].topic}: $payload');
      });

    } else {
      print('Failed to connect, status: ${client.connectionStatus}');
    }
  }

  // Publishes message to selected topic
  void publishMessage(String topic, String message) {
    final builder = MqttClientPayloadBuilder()..addString(message);
    client.publishMessage(topic, MqttQos.atLeastOnce, builder.payload!);
    print('Published "$message" to "$topic"');
  }

  // Disconnects from MQTT broker
  void disconnect() {
    client.disconnect();
    print('Disconnected from MQTT broker');
  }
}