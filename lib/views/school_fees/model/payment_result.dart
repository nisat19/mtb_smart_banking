class PaymentResult {
  bool? success = false;
  String? title;
  String? subTitle;
  String? date;
  String? source;
  String? destination;
  String? amount;
  String? balance;
  String? remarks;
  String? buttonName;
  void Function()? onSharePressed;
  void Function()? onInvoicePressed;
  void Function()? onHomePressed;

  PaymentResult(
      {this.success,
      this.title,
      this.subTitle,
      this.date,
      this.source,
      this.destination,
      this.amount,
      this.balance,
      this.remarks,
      this.onSharePressed,
      this.onInvoicePressed,
      this.onHomePressed});
}
