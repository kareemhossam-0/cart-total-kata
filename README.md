# cart-total-kata

A cart total calculator with unit tests, kept small on purpose: total = product price + delivery fee + tax.

![tests](https://github.com/kareemhossam-0/cart-total-kata/actions/workflows/tests.yml/badge.svg)

## What is here

- `lib/cart.dart` - the pricing logic, with a guard against a zero or negative quantity.
- `test/cart_test.dart` - six unit tests: the basic total, free delivery, tax applied, quantity greater than one, and zero and negative quantity rejected.
- `.github/workflows/tests.yml` - GitHub Actions runs `flutter test` on every push and pull request.

## Why

This is the code behind test case TC-001 in my QA portfolio, where the expected total is the merchant price plus delivery plus tax. Writing the logic and the tests together is how I check that the rule I wrote in the test case is actually the rule the code follows.
