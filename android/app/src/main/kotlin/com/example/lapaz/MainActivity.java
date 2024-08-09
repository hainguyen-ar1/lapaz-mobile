package com.example.lapaz;

import android.os.Bundle;
import android.app.Activity;
import android.content.Intent;
import io.flutter.embedding.android.FlutterActivity;
import io.flutter.embedding.engine.FlutterEngine;
import io.flutter.plugin.common.MethodChannel;

import com.squareup.sdk.pos.ChargeRequest;
import com.squareup.sdk.pos.CurrencyCode;
import com.squareup.sdk.pos.PosClient;
import com.squareup.sdk.pos.PosSdk;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Objects;
import com.google.gson.Gson;
import com.google.gson.JsonObject;
import com.google.gson.reflect.TypeToken;
import java.lang.reflect.Type;


public class MainActivity extends FlutterActivity {
    private static final String CHANNEL = "com.amco.square/channelSquare";
    private static final String APPLICATION_ID = "sq0idp-W1wmJRGmCwGbIdVdL_ABzg";
    private PosClient posClient;
    private static final int CHARGE_REQUEST_CODE = 1;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        System.out.println("---@ on create");
        posClient = PosSdk.createClient(this, APPLICATION_ID);
        
    }
    @Override
    public void configureFlutterEngine(FlutterEngine flutterEngine) {
        super.configureFlutterEngine(flutterEngine);
        new MethodChannel(flutterEngine.getDartExecutor().getBinaryMessenger(), CHANNEL)
            .setMethodCallHandler(
                (call, result) -> {
                    if (call.method.equals("callSquareFunction")) {
                        String jsonString = call.arguments();
                        Gson gson = new Gson();
                        JsonObject jsonObject = gson.fromJson(jsonString, JsonObject.class);
                        int totalPrice = jsonObject.get("total").getAsInt();
                        String listItems = jsonObject.get("listItems").getAsString();
                        System.out.println("---@ listItemsNative:"+listItems);
                        startTransaction(totalPrice,listItems);
                    } else {
                        result.notImplemented();
                    }
                }
            );
    }
    
    public void startTransaction(int totalPrice, String listItems) {
        Gson gson = new Gson();
        Type listType = new TypeToken<List<ItemOrderSquare>>() {}.getType();
        List<ItemOrderSquare> orderList = gson.fromJson(listItems, listType);
        StringBuilder resultBuilder = new StringBuilder();
        for (ItemOrderSquare item : orderList) {
            if (item.getQuantity() > 0) {
                int totalPriceForItem = item.getTotalPrice() * item.getQuantity();
                resultBuilder.append(item.getName())
                        .append("   x")
                        .append(item.getQuantity())
                        .append("   ")
                        .append(totalPriceForItem)
                        .append("¥")
                        .append("\n");
            }
        }

        String noteBill = resultBuilder.toString();
        System.out.println("---resultBuilder"+noteBill);
        ChargeRequest request = new ChargeRequest.Builder(
                totalPrice,
                CurrencyCode.JPY)
                .note(noteBill)
                .build();
        try {
            Intent intent = posClient.createChargeIntent(request);
            startActivityForResult(intent, CHARGE_REQUEST_CODE);

        } catch (Exception e) {
            System.out.println(e);
            posClient.openPointOfSalePlayStoreListing();
        }
    }

    @Override 
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {

        // Handle unexpected errors
        super.onActivityResult(requestCode, resultCode, data);
        if (data == null || requestCode != CHARGE_REQUEST_CODE) {
            //Toast.makeText(MainActivity.this, "---Square Point of Sale was uninstalled or stopped working", Toast.LENGTH_SHORT).show();
            System.out.println("---Square Point of Sale was uninstalled or stopped working");

            return;
        }

        // Handle expected results
        if (resultCode == Activity.RESULT_OK) {
            // Handle success
            ChargeRequest.Success success = posClient.parseChargeSuccess(data);
           // Toast.makeText(MainActivity.this, "---Client transaction ID success: "
             //       + success.clientTransactionId, Toast.LENGTH_SHORT).show();
            System.out.println("---Client transaction ID success: "
                    + success.clientTransactionId + success.serverTransactionId + success.requestMetadata);
            List<Map<String, Object>> transactions = new ArrayList<>();

            // Giả sử bạn có một danh sách các giao dịch cần truyền
            Map<String, Object> transaction = new HashMap<>();
            transaction.put("clientTransactionId", success.clientTransactionId);
            transaction.put("serverTransactionId", success.serverTransactionId); // Ví dụ, sử dụng phương thức thanh toán Credit Card
            transaction.put("requestMetadata", success.requestMetadata); // Giả sử số tiền là 1000

            transactions.add(transaction);
            new MethodChannel(Objects.requireNonNull(getFlutterEngine()).getDartExecutor().getBinaryMessenger(), CHANNEL)
            //.invokeMethod("onSuccess", success.clientTransactionId);
            .invokeMethod("onSuccess", transaction);
        } else {
            // Handle expected errors
            ChargeRequest.Error error = posClient.parseChargeError(data);
            // Toast.makeText(MainActivity.this, "---Client transaction ID err: "
            //         + error.debugDescription, Toast.LENGTH_LONG).show();
            System.out.println("---Client transaction ID Failure: "
                    + error.debugDescription+ error.code);

            Map<String, Object> transaction = new HashMap<>();
            transaction.put("debugDescription", error.debugDescription);
            transaction.put("requestMetadata", error.requestMetadata);
            transaction.put("errorCode", error.code.name());
            new MethodChannel(Objects.requireNonNull(getFlutterEngine()).getDartExecutor().getBinaryMessenger(), CHANNEL)
            .invokeMethod("onError", transaction);

        }
        return;
    }

    private String sayHello() {
        return "Hello from Android";
    }
}

class ItemOrderSquare {
    private String name;
    private int quantity;
    private int totalPrice;

    public ItemOrderSquare(String name, int quantity, int totalPrice) {
        this.name = name;
        this.quantity = quantity;
        this.totalPrice = totalPrice;
    }

    public String getName() {
        return name;
    }

    public int getQuantity() {
        return quantity;
    }

    public int getTotalPrice() {
        return totalPrice;
    }
}