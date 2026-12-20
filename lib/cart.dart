class Cart {
  final double unitPrice;
  final int quantity;
  final double deliveryFee;
  final double taxRate;

  Cart({
    required this.unitPrice,
    this.quantity = 1,
    this.deliveryFee = 0,
    this.taxRate = 0,
  }) {
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be greater than zero');
    }
  }

  double get subtotal => unitPrice * quantity;

  // Pricing rule from TC-001: total = subtotal + delivery fee + tax.
  // Tax is a fraction of the subtotal, and 0 when no rate is given.
  double get tax => subtotal * taxRate;

  double get total => subtotal + deliveryFee + tax;
}
