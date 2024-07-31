import UIKit
import Flutter
import Foundation
import SquarePointOfSaleSDK

@UIApplicationMain
@objc class AppDelegate: FlutterAppDelegate {
  override func application(
    _ application: UIApplication,
        didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    GeneratedPluginRegistrant.register(with: self)
    let controller = window?.rootViewController as! FlutterViewController
    let methodChannel = FlutterMethodChannel(name: "com.amco.square/channelSquare",
                                              binaryMessenger: controller.binaryMessenger)
    
    methodChannel.setMethodCallHandler { [weak self] (call: FlutterMethodCall, result: @escaping FlutterResult) in
      guard call.method == "callSquareFunction" else {
        result(FlutterMethodNotImplemented)
        return
      }
      self?.callSquareFunction(arguments: call.arguments, result: result)
    }
return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }
    
    override func application(
        _: UIApplication,
        open url: URL,
        options: [UIApplication.OpenURLOptionsKey: Any] = [:]
    ) -> Bool {

     guard SCCAPIResponse.isSquareResponse(url) else {
            return false
        }
        var _: Error?
        do {
            let response = try SCCAPIResponse(responseURL: url)

            if let error = response.error {
                print("Error: \(error.localizedDescription)")
                let transaction: [String: Any] = [
                "debugDescription": error.localizedDescription,
                "requestMetadata": "",
                "errorCode": ""
            ]
            // Gửi thông báo lỗi về Flutter
            sendTransactionResultToFlutter(method: "onError", transaction: transaction)
            } else {
                print("Transaction successful: \(response)")
                let transaction: [String: Any] = [
                    "clientTransactionId": response.clientTransactionID ?? "",
                    "serverTransactionId":  "",
                    "requestMetadata": ""
            ]
            // Gửi thông báo thành công về Flutter
            sendTransactionResultToFlutter(method: "onSuccess", transaction: transaction)
            }
        } catch let error as NSError {
            print(error.localizedDescription)
            let transaction: [String: Any] = [
                "debugDescription": error.localizedDescription,
                "errorCode": error.code
            ]
            // Gửi thông báo lỗi về Flutter
            sendTransactionResultToFlutter(method: "onError", transaction: transaction)
        }
    return true
    }
    private func sendTransactionResultToFlutter(method: String, transaction: [String: Any]) {
    if let controller = window?.rootViewController as? FlutterViewController {
        let methodChannel = FlutterMethodChannel(name: "com.amco.square/channelSquare",
                                                  binaryMessenger: controller.binaryMessenger)
        methodChannel.invokeMethod(method, arguments: transaction)
    }
}

  private func callSquareFunction(arguments: Any?, result: @escaping FlutterResult) {
    let yourCallbackURL = URL(string: "amco-square-scheme://callback")!
    guard let totalAmount = arguments as? Int else {
             result(FlutterError(code: "INVALID_ARGUMENT", message: "Total amount is required", details: nil))
             return
         }
    var amount: SCCMoney?
    do {
        amount = try SCCMoney(amountCents: totalAmount, currencyCode: "JPY")
    } catch {}
    SCCAPIRequest.setApplicationID("sq0idp-W1wmJRGmCwGbIdVdL_ABzg")
    // SCCAPIRequest.setApplicationID("sq0idp-yO-XXx05vwMnPHQ3AeoI-Q")

    var request: SCCAPIRequest?
    do {
        request = try SCCAPIRequest(
            callbackURL: yourCallbackURL,
            amount: amount!,
            userInfoString: nil,
            locationID: "L33VZ329GSQJK",
            // locationID: "LHFV8R4XK13QZ",
            notes: nil,
            customerID: nil,
            supportedTenderTypes: SCCAPIRequestTenderTypes.all,
            clearsDefaultFees: false,
            returnsAutomaticallyAfterPayment: false,
            disablesKeyedInCardEntry: false,
            skipsReceipt: false)
    } catch {
        print(error)
    }

    var success = false
    do {
        let response = try SCCAPIConnection.perform(request!)
        success = true
    } catch let error as NSError {
        print(error)
    }
    }
   
}

