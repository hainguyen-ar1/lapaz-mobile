class OrderCreate {
  int id;
  int quantity;
  OrderCreate({
    required this.id,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'product_id': id,
      'quantity': quantity,
    };
  }
}
