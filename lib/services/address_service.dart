class AddressService {
  AddressService._internal();

  static final AddressService instance =
      AddressService._internal();

  String receiverName = "";
  String phone = "";
  String address = "";

  bool get hasAddress =>
      receiverName.isNotEmpty &&
      phone.isNotEmpty &&
      address.isNotEmpty;

  void save({
    required String receiverName,
    required String phone,
    required String address,
  }) {
    this.receiverName = receiverName;
    this.phone = phone;
    this.address = address;
  }

  void clear() {
    receiverName = "";
    phone = "";
    address = "";
  }
}