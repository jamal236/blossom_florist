class PaymentService {
  static String _method = "Transfer Bank";

  static String getMethod() => _method;

  static void setMethod(String method) {
    _method = method;
  }
}