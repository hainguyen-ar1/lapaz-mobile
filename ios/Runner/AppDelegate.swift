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
    // Giải mã JSON từ chuỗi arguments
    guard let jsonString = arguments as? String,
          let jsonData = jsonString.data(using: .utf8),
          let jsonObject = try? JSONSerialization.jsonObject(with: jsonData, options: []),
          let argumentDict = jsonObject as? [String: Any] else {
        result(FlutterError(code: "INVALID_ARGUMENT", message: "Invalid JSON format", details: nil))
        return
    }

    // Lấy giá trị `total` và `listItems`
    guard let totalAmount = argumentDict["total"] as? Int,
          let listItems = argumentDict["listItems"] as? String else {
        result(FlutterError(code: "MISSING_ARGUMENTS", message: "Required arguments are missing", details: nil))
        return
    }

    // Chuyển đổi `listItems` JSON thành danh sách đối tượng trong Swift
    guard let listItemsData = listItems.data(using: .utf8) else {
        result(FlutterError(code: "INVALID_LIST_ITEMS", message: "List items data is invalid", details: nil))
        return
    }

    struct ItemOrderSquare: Codable {
        let name: String
        let quantity: Int
        let totalPrice: Int
    }

    var orderList: [ItemOrderSquare] = []
    do {
        orderList = try JSONDecoder().decode([ItemOrderSquare].self, from: listItemsData)
    } catch {
        result(FlutterError(code: "JSON_DECODE_ERROR", message: "Failed to decode list items", details: error.localizedDescription))
        return
    }

    // Tạo chuỗi định dạng từ danh sách đối tượng
    var resultBuilder = ""
    for item in orderList {
        if item.quantity > 0 {
            let totalPriceForItem = item.totalPrice * item.quantity
            let itemString = "\(item.name)   x\(item.quantity)   \(totalPriceForItem)¥\n"
            
            // Kiểm tra nếu chuỗi vượt quá 500 ký tự
            if resultBuilder.count + itemString.count > 500 {
                break
            }
            
            resultBuilder += itemString
        }
    }

    let noteBill = resultBuilder
    print("---resultBuilder: \(noteBill)")

    // Sử dụng noteBill trong yêu cầu
    let yourCallbackURL = URL(string: "amco-square-scheme://callback")!
    var amount: SCCMoney?
    do {
        amount = try SCCMoney(amountCents: totalAmount, currencyCode: "JPY")
    } catch {
        result(FlutterError(code: "INVALID_AMOUNT", message: "Failed to create amount", details: error.localizedDescription))
        return
    }

    SCCAPIRequest.setApplicationID("sq0idp-W1wmJRGmCwGbIdVdL_ABzg")

    var request: SCCAPIRequest?
    do {
        request = try SCCAPIRequest(
            callbackURL: yourCallbackURL,
            amount: amount!,
            userInfoString: nil,
            locationID: "L33VZ329GSQJK",
            notes: noteBill, // Sử dụng noteBill cho note
            customerID: nil,
            supportedTenderTypes: SCCAPIRequestTenderTypes.all,
            clearsDefaultFees: false,
            returnsAutomaticallyAfterPayment: false,
            disablesKeyedInCardEntry: false,
            skipsReceipt: false)
    } catch {
        result(FlutterError(code: "REQUEST_CREATION_FAILED", message: "Failed to create request", details: error.localizedDescription))
        return
    }

    do {
        try SCCAPIConnection.perform(request!)
        result("Success")
    } catch let error as NSError {
        result(FlutterError(code: "API_CALL_FAILED", message: "Failed to perform API call", details: error.localizedDescription))
    }
}


   
}

