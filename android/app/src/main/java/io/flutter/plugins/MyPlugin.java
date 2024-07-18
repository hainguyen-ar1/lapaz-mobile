package io.flutter.plugins;

import io.flutter.plugin.common.MethodCall;
import io.flutter.plugin.common.MethodChannel;
import io.flutter.plugin.common.PluginRegistry.Registrar;

public class MyPlugin implements MethodChannel.MethodCallHandler {

  public static void registerWith(Registrar registrar) {
    MethodChannel channel = new MethodChannel(registrar.messenger(), "com.amco.square/channelIos");
    channel.setMethodCallHandler(new MyPlugin());
  }

  @Override
  public void onMethodCall(MethodCall call, MethodChannel.Result result) {
    if (call.method.equals("callSquareFunction")) {
      String response = callNativeFunction();
      result.success(response);
    } else {
      result.notImplemented();
    }
  }

  private String callNativeFunction() {
    return "Hello from Native android!";
  }
}
