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
      self?.callSquareFunction(result: result)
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

        // The response data is encoded in the URL and can be decoded as an SCCAPIResponse.
        var _: Error?
        do {
            let response = try SCCAPIResponse(responseURL: url)

            if let error = response.error {
                // Handle a failed request.
                print("Error: \(error.localizedDescription)")
            } else {
              // Print checkout object
              print("Transaction successful: \(response)")
            }

        } catch let error as NSError {
            // Handle unexpected errors.
            print(error.localizedDescription)
        }
        return true
    }

  private func callSquareFunction(result: FlutterResult) {
    // Replace with your app's callback URL as set in the 
    // Square ApplicationDashboard [https://connect.squareup.com/apps]
    // You must also declare this URL scheme in <#YOUR_PROJECT#>.plist, 
    // under URL types.
    let yourCallbackURL = URL(string: "amco-square-scheme://callback")!
    
    // Specify the amount of money to charge.
    var amount: SCCMoney?
    do {
        amount = try SCCMoney(amountCents: 100, currencyCode: "JPY")
    } catch {}

    // Your client ID is the same as your Square Application ID.
    // Note: You only need to set your client ID once, before creating your first request.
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

