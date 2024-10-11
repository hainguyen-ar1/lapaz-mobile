import 'package:lapaz/const/strings/string_region.dart';

class StringContent {
  static StringRegion monday = StringRegion(jp: '月', us: 'mon', vn: 'T2'); //月曜日
  static StringRegion tuesday =
      StringRegion(jp: '火', us: 'tue', vn: 'T3'); //火曜日
  static StringRegion wednesday =
      StringRegion(jp: '水', us: 'wed', vn: 'T4'); //水曜日
  static StringRegion thursday =
      StringRegion(jp: '木', us: 'thu', vn: 'T5'); //木曜日
  static StringRegion friday = StringRegion(jp: '金', us: 'fri', vn: 'T6'); //金曜日
  static StringRegion saturday =
      StringRegion(jp: '土', us: 'sat', vn: 'T7'); //土曜日
  static StringRegion sunday = StringRegion(jp: '日', us: 'sun', vn: 'CN'); //日曜日
  static StringRegion login = StringRegion(jp: 'サインイン', us: '', vn: '');
  static StringRegion hintLogin =
      StringRegion(jp: 'IDとパスワードを入力してください。', us: '', vn: '');
  static StringRegion hintIdLogin =
      StringRegion(jp: 'ログインIDを入力', us: '', vn: '');
  static StringRegion hintPassLogin =
      StringRegion(jp: 'パスワードを入力', us: '', vn: '');
  static StringRegion btnLogin = StringRegion(jp: 'ログイン', us: '', vn: '');
  static StringRegion navHome = StringRegion(jp: 'ホーム', us: 'HOME', vn: '');
  static StringRegion navStaffCall =
      StringRegion(jp: '店員呼出', us: 'STAFF CALL', vn: '');
  static StringRegion navMessage =
      StringRegion(jp: 'チャット', us: 'MESSAGE', vn: '');
  static StringRegion navOrder = StringRegion(jp: '注文', us: 'ORDER', vn: '');
  static StringRegion privacyMode =
      StringRegion(jp: 'プライバシーモード', us: 'Privacy mode', vn: '');
  static StringRegion onPrivacyMode =
      StringRegion(jp: 'プライバシーモード中', us: '(Privacy Mode Enabled)', vn: '');
  static StringRegion openLock = StringRegion(jp: '解除する', us: '', vn: '');
  static StringRegion callIdol =
      StringRegion(jp: 'タレントを呼び出す', us: 'Call performers', vn: '');
  static StringRegion privateHeader =
      StringRegion(jp: '邪魔しないでください', us: '', vn: '');
  static StringRegion dialogCallStaffTitle =
      StringRegion(jp: '店員呼出', us: '', vn: '');
  static StringRegion dialogCallStaffContent =
      StringRegion(jp: '店員をお呼び出しでしょうか? (Staff call)');
  static StringRegion cancel = StringRegion(jp: 'キャンセル', us: 'Cancel');
  static StringRegion call = StringRegion(jp: '呼び出す');
  static StringRegion calling = StringRegion(jp: '呼び出し中...');
  static StringRegion callEnd = StringRegion(jp: '通話終了');
  static StringRegion happyWaiting = StringRegion(jp: 'お待ちください...');
  static StringRegion waitingIdolJoin =
      StringRegion(jp: '出演者が入っております。少々お待ちください。');
  static StringRegion chat = StringRegion(jp: 'チャット');
  static StringRegion endCall = StringRegion(jp: 'ホームに戻る');
  static StringRegion staffOnly = StringRegion(jp: 'STAFF ONLY');
  static StringRegion nextStep = StringRegion(jp: '続行するアクションを選択してください');
  static StringRegion completeTable = StringRegion(jp: 'お客さま入れ替え完了');
  static StringRegion delChat = StringRegion(jp: 'チャット履歴クリア');
  static StringRegion logout = StringRegion(jp: 'ログアウト');
  static StringRegion confirmLogout = StringRegion(jp: '本当にログアウトしてもよろしいですか?');
  static StringRegion no = StringRegion(jp: 'いいえ');
  static StringRegion home = StringRegion(jp: 'ホームへ');
  static StringRegion detailRecept = StringRegion(jp: '注文詳細');
  static StringRegion historyRecept = StringRegion(jp: '注文履歴');
  static StringRegion total = StringRegion(jp: '小計 (Sub total)');
  static StringRegion amount = StringRegion(jp: '合計 (Amount)');
  static var loginError = StringRegion(jp: 'ログインエラーが発生しました');
  static var goLandingPage = StringRegion(jp: '公式ウェブサイトへ');
  static var listDevice = StringRegion(jp: '端末一覧');
  static var textButtonWaitingTable = StringRegion(jp: '待機中');
  static var textButtonSurvingTable = StringRegion(jp: '待機中');
  static var switchTable = StringRegion(jp: '切り替え');
  static var messSendFailure = StringRegion(jp: 'メッセージが送信できません');
//    IconLeftMenuAdminType {
//   tablet,
//   speaker,
//   zone,
//   device,
//   product,
//   order,
//   vtuber,
//   background
// }
  static var titleMenuTablet = StringRegion(jp: '端末管理');
  static var titleMenuSpeaker = StringRegion(jp: '出演者一覧');
  static var titleMenuZone = StringRegion(jp: 'ゾーン一覧');
  static var titleMenuDevice = StringRegion(jp: 'タブレット端末一覧');
  static var titleMenuProduct = StringRegion(jp: '販売商品設定');
  static var titleMenuOrder = StringRegion(jp: '注文履歴');
  static var titleMenuVtuber = StringRegion(jp: 'vtuberの設定');
  static var titleMenuBackground = StringRegion(jp: '待機中画面の背景設定');
  static var back = StringRegion(jp: '戻る');
  static var interrupt = StringRegion(jp: '割り込み出演');
  static var ringKitchen = StringRegion(jp: 'キッチン');
  static var typeOrVoice = StringRegion(jp: '文字を入力またはボイスチャットする');
  static var order = StringRegion(jp: '注文', us: 'Order');
  static var vtuber = StringRegion(jp: '出演者', us: 'Vtuber');
  static var orders = StringRegion(jp: 'お客様', us: 'Orders');
  static var operation = StringRegion(jp: '業務用', us: 'Operation');
  static var kitchen = StringRegion(jp: 'キッチン', us: 'Kitchen');
  static var manager = StringRegion(jp: 'マネージャー', us: 'Manager');
  static var zoneWith = StringRegion(jp: 'ゾーン:', us: '');
  static var numTable = StringRegion(jp: '端末', us: '');
  static var record = StringRegion(jp: '音声を録音する');
  static var managerLastSend = StringRegion(jp: 'マネージャーがボイスチャットを送信しました');
  static var connectAdmin = StringRegion(jp: '業務連絡');
  static var report = StringRegion(jp: '管理者');
  static var read = StringRegion(jp: '既読');
  // static var read = StringRegion(jp: '既読');
  static var unread = StringRegion(jp: '');
  static var waitingAdminJoin = StringRegion(jp: 'マネージャーが入っております');
  static var waitAndSmile = StringRegion(jp: 'お待ちください...');
  static var unitCurrency = StringRegion(jp: '円', us: '', vn: 'VNĐ');
  static var successDefault = StringRegion(jp: '成功', us: '', vn: '');
  static var confirm = StringRegion(jp: '注文確定 (Comfirm)', us: '', vn: '');
  static var payment = StringRegion(jp: 'お支払い (Payment)', us: '', vn: '');
  static var scanQr = StringRegion(jp: 'QRコードのスキャン', us: '', vn: '');
  static var scanJan = StringRegion(jp: 'バーコードのスキャン', us: '', vn: '');
  static var janBtn = StringRegion(jp: 'バーコード', us: '', vn: '');
  static var qrBtn = StringRegion(jp: 'QRコード', us: '', vn: '');
  static var scanQrDescript =
      StringRegion(jp: 'コード（QRコード）をカメラにかざしてスキャンしてください。', us: '', vn: '');
  static var scanJanDescript =
      StringRegion(jp: 'コード（バーコード）をカメラにかざしてスキャンしてください。', us: '', vn: '');
  static var paymentSuccess =
      StringRegion(jp: '決済完了', us: '(Payment successful)', vn: '');
  static var paymentSuccessDes =
      StringRegion(jp: 'お支払いは正常に完了しました', us: '', vn: '');

  static var paymentFailure =
      StringRegion(jp: '決済に失敗しました', us: '(Payment failed)', vn: '');
  static var paymentFailureDes =
      StringRegion(jp: '再度決済をお試しいただくか、\nスタッフをお呼び出しください', us: '', vn: '');
  static var backButton = StringRegion(jp: 'ホーム', us: '(Back)', vn: '');
  static var retry = StringRegion(jp: 'リトライ', us: '(Retry)', vn: '');
  static var callStaff = StringRegion(jp: 'スタッフ呼出', us: '(Call Staff)', vn: '');
  static var error = StringRegion(jp: 'エラー', us: '', vn: '');
  static var scanFailureDes =
      StringRegion(jp: 'スキャンされたコードは無効です\nスタッフをお呼び出しください', us: '', vn: '');

  static var paymentNow = StringRegion(jp: '今すぐお会計', us: '', vn: '');
  static var paymentAfter = StringRegion(jp: '後でお会計', us: '', vn: '');
  static var dontCash = StringRegion(jp: '（キャッシュレス決済）', us: '', vn: '');
  static var needCash = StringRegion(jp: '現金決済やスタッフ対応が必要な場合', us: '', vn: '');
  static var paymentTitle = StringRegion(jp: 'お支払い', us: '', vn: '');
  static var chooseMethodPayment =
      StringRegion(jp: 'お支払い方法を選択してください', us: '', vn: '');

  // static var unread = StringRegion(jp: '未読');
  static var titleCelenderTalent = StringRegion(jp: '予約詳細');
  static var titleMessageTalent = StringRegion(jp: '');
  static StringRegion send = StringRegion(jp: '送信');
  static StringRegion sendTemplate = StringRegion(jp: '保存');
  static StringRegion hintTextTemplate = StringRegion(jp: '新しい定型文を追加');
  static StringRegion titleTemplate = StringRegion(jp: 'タイトル');
  static StringRegion contentTemplate = StringRegion(jp: '内容');

  static StringRegion contentMessageOperation(String name) =>
      StringRegion(jp: '$nameさんがボイスメッセージを送信しました。');

  static var avatarBackground = StringRegion(jp: 'アバター・背景');
  static var avatarTitle = StringRegion(jp: 'アバター設定');
  static var backgroundTitle = StringRegion(jp: '背景設定');
  static var uploadVrm = StringRegion(jp: "アップロード済みアバター");
  static var titlePopupUploadAvatar = StringRegion(jp: "アバターをアップロード");
  static var titleVrmUpload = StringRegion(jp: "VRMファイル");
  static var titleImageUpload = StringRegion(jp: "アバターの写真");
  static var requireUploadFile = StringRegion(jp: "ファイルのアップロードは必須です");
  static var uploadMotion = StringRegion(jp: "アップロード済みモーション");
  static var notifyReportSuccess = StringRegion(jp: "マネージャーを呼び出しました！");
  static var notifyCallKitchenSuccess = StringRegion(jp: "キッチンを呼び出しました！");
  static var titleExceededQuantity = StringRegion(jp: "在庫の数量を超えています");
  static StringRegion contentExceededQuantity(int number) =>
      StringRegion(jp: "この商品は在庫に$numberつあります。");
  static var titleComfirmOrder = StringRegion(jp: "注文を確定 (Confirm )");
  static var contentComfirmOrder = StringRegion(jp: "本当に注文してもよろしいですか?");
  static var noData = StringRegion(jp: "データがありません。");
  static var errPermission = StringRegion(jp: "エラー権限");
  static var adminInCall = StringRegion(jp: "マネージャーが出演しています。");
  static var close = StringRegion(jp: "閉じる");
  static var loginTitle = StringRegion(jp: "サインイン画面");
}
