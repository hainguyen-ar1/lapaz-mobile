class ConstKeyModel {
  static const clientIdGoogle =
      "77986096705-uqkd40rqnl8bft1vrsa2c5a6lmntbtja.apps.googleusercontent.com";
  static const apiKeyTwitter = "TCX7KwpGCULjcFzWFi90IugER";
  static const apiSecretKeyTwitter =
      "fgLyXfdoeEdzlNLaNJV3BcSqtq0kbB4LyCPxRnLg5cErF3San7";
  static const redirectURITwitter = "luminaAiimpluse://";
  static const redirectURITwitterDeeplink = "twitterkit-$apiKeyTwitter";
  static const channelIDLine = "2002897908";
  static const timeAddPointLiveStrem = 600;
  static const keySecureDeeplink =
      '672e72df5ef1acb64525ad9e016c7d76ec7010daa5b6bd6f4eb3998f959ced4e';
  static const ivSecureDeeplink = '288d46c4447c7b4fb54bd0e354f8557b';
  static String urlOpenAppTwitter =
      "twitterauth://authorize?consumer_key=$apiKeyTwitter&consumer_secret=$apiSecretKeyTwitter&oauth_callback=$redirectURITwitterDeeplink";

  static const String socketService =
      'wss://pcumedh3ka.execute-api.ap-northeast-1.amazonaws.com/production';
  // static const String baseHost = 'http://192.168.181.98:3000/api/v1';
  static const String baseHost = 'https://v-cast.app/api/v1';
  // static const String baseHost = 'https://3.139.77.118/api/v1';
}
