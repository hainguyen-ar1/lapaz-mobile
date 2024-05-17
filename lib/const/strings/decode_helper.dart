import 'dart:convert';
import 'dart:typed_data';

const Base64Codec base64 = Base64Codec();
Uint8List base64DecodeQR(String source) => base64.decode(source);

String getValueByKeyFromUint8List(
    {required List<int> data, required String keyField}) {
  var toDecodeJson = utf8.decode(data);
  Map<String, dynamic> jsonMap = json.decode(toDecodeJson);
  // Lấy giá trị theo key
  var values = jsonMap[keyField];
  // var eventQrcodeId = jsonMap['event_qrcode_id'];
  print('---getValueByKeyFromUint8List: $values');
  return values.toString();
}
