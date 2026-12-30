import 'package:flutter_test/flutter_test.dart';
import 'package:suitmedia_test_app/utils/palindrome.dart';

void main() {
  group('isPalindrome', () {
    test('contoh dari soal', () {
      expect(isPalindrome('kasur rusak'), isTrue);
      expect(isPalindrome('step on no pets'), isTrue);
      expect(isPalindrome('put it up'), isTrue);
      expect(isPalindrome('suitmedia'), isFalse);
    });

    test('mengabaikan huruf besar/kecil', () {
      expect(isPalindrome('Kasur Rusak'), isTrue);
    });

    test('input kosong bukan palindrome', () {
      expect(isPalindrome(''), isFalse);
      expect(isPalindrome('   '), isFalse);
    });
  });
}
