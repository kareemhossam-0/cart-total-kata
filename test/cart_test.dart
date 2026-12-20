import 'package:flutter_test/flutter_test.dart';
import 'package:cart_total_kata/cart.dart';

void main() {
  test('total is price plus delivery fee plus tax', () {
    final cart = Cart(unitPrice: 100, deliveryFee: 10, taxRate: 0.14);
    expect(cart.total, closeTo(124, 0.001));
  });

  test('free delivery adds nothing to the total', () {
    final cart = Cart(unitPrice: 100, deliveryFee: 0);
    expect(cart.total, closeTo(100, 0.001));
  });

  test('tax is added when a tax rate is given', () {
    final withTax = Cart(unitPrice: 200, taxRate: 0.14);
    final withoutTax = Cart(unitPrice: 200);
    expect(withTax.tax, closeTo(28, 0.001));
    expect(withTax.total - withoutTax.total, closeTo(28, 0.001));
  });

  test('quantity multiplies the unit price', () {
    final cart = Cart(unitPrice: 25, quantity: 3, deliveryFee: 5);
    expect(cart.subtotal, closeTo(75, 0.001));
    expect(cart.total, closeTo(80, 0.001));
  });

  test('zero quantity is rejected', () {
    expect(() => Cart(unitPrice: 10, quantity: 0), throwsArgumentError);
  });

  test('negative quantity is rejected', () {
    expect(() => Cart(unitPrice: 10, quantity: -2), throwsArgumentError);
  });
}
