import 'package:alice/alice.dart';

class ShareAlice {
  static Alice alice = Alice(
    showNotification: false,
    showInspectorOnShake: false,
    darkTheme: false,
    maxCallsCount: 1000,
  );

  static Alice getAlice2() {
    return alice;
  }
}
