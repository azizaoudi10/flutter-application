import 'package:day34/models/cart.dart';
import 'package:day34/models/product.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final coat = Product('Coat', 'X', '', 100);
  final pant = Product('Pant', 'X', '', 58);

  test('un panier vide ne coûte rien', () {
    expect(Cart().total, 0);
  });

  test('ajoute, additionne et retire jusqu\'à vider', () {
    final cart = Cart()..add(coat)..add(coat)..add(pant);
    expect(cart.countOf(coat), 2);
    expect(cart.total, closeTo(258 + Cart.shippingFee, 0.001));
    cart..removeOne(coat)..removeOne(coat)..remove(pant);
    expect(cart.isEmpty, isTrue);
    expect(cart.total, 0);
  });
}
