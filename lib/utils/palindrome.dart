/// Mengecek apakah [sentence] sama saat dibaca dari depan dan belakang.
///
/// Spasi dan huruf besar/kecil diabaikan, sehingga "put it up" bernilai true.
/// Input kosong dianggap bukan palindrome.
bool isPalindrome(String sentence) {
  final text = sentence.replaceAll(RegExp(r'\s+'), '').toLowerCase();
  if (text.isEmpty) return false;

  // Bandingkan karakter dari kedua ujung menuju tengah.
  for (var left = 0, right = text.length - 1; left < right; left++, right--) {
    if (text[left] != text[right]) return false;
  }
  return true;
}
