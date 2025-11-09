/*
 * Created on Mon Oct 21 2024
 *
 * Author Name : Arifur Rahaman, C2951
 * Copyright (c) 2024 Mutual Trust Bank PLC.
 */

class SuccessFailedDom {
  bool isSuccess;
  String title;
  String message;
  ButtonType buttonType;
  String? backRoute;

  SuccessFailedDom(
      {required this.isSuccess,
      required this.title,
      required this.message,
      this.buttonType = ButtonType.home,
      this.backRoute});
}

enum ButtonType { login, home }
