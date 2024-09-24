// room_type: [:chat_talent, :chat_customer, :chat_operation, :chat_kitchen]
//   #chat_talent : admin - idol
//   #chat_customer : admin - idol - customer
//   #chat_operation : admin - idol - kitchen
//   #chat_kitchen : admin - kitchen

enum RoomTypeEnum { chatCustomer, chatTalent, chatOperation, chatKitchen }

enum RoomTypeKitchenEnum { chatOperation, chatKitchen }

enum RoomTypeIdolEnum { chatTalent, chatOperation }

extension RoomTypeEnumExtension on RoomTypeEnum {
  String get titleRoomChat {
    switch (this) {
      case RoomTypeEnum.chatCustomer:
        return '端末1-A';
      case RoomTypeEnum.chatTalent:
        return '出演者';
      case RoomTypeEnum.chatOperation:
        return '管理者';
      case RoomTypeEnum.chatKitchen:
        return 'キッチン';
    }
  }
}
