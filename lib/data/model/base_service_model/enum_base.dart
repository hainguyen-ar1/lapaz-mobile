enum StatusRes { success, error, tokenError, none }

extension StatusResExtension on StatusRes {
  String get text {
    switch (this) {
      case StatusRes.success:
        return "success";
      case StatusRes.error:
        return "error";
      case StatusRes.tokenError:
        return "error_token";
      case StatusRes.none:
        return "none";
    }
  }
}
