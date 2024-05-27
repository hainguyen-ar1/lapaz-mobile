enum StatusRes { success, error, tokenError, none }

extension StatusResExtension on StatusRes {
  String get text {
    switch (this) {
      case StatusRes.success:
        return "success";
      case StatusRes.error:
        return "error";
      case StatusRes.tokenError:
        return "token_error";
      case StatusRes.none:
        return "none";
    }
  }
}
