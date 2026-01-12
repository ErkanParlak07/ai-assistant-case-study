import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. Mesaj Modeli: Bir mesajın yapısını tanımlıyoruz
class ChatMessage {
  final String text;
  final bool isUser; // true ise kullanıcı, false ise yapay zeka
  final DateTime timestamp;

  ChatMessage({required this.text, required this.isUser, required this.timestamp});
}

// 2. State Notifier: Mesaj listesini yöneten sınıf
class ChatNotifier extends StateNotifier<List<ChatMessage>> {
  ChatNotifier() : super([
    // Başlangıç mesajı
    ChatMessage(
      text: "Merhaba! Ben yapay zeka asistanın. Sana nasıl yardımcı olabilirim?", 
      isUser: false, 
      timestamp: DateTime.now()
    ),
  ]);

  // Mesaj gönderme fonksiyonu
  void sendMessage(String text) async {
    if (text.trim().isEmpty) return;

    // 1. Kullanıcı mesajını listeye ekle
    final userMsg = ChatMessage(text: text, isUser: true, timestamp: DateTime.now());
    state = [...state, userMsg];

    // 2. Yapay zeka düşünüyormuş gibi bekle (Simülasyon)
    await Future.delayed(const Duration(seconds: 1));

    // 3. Yapay zeka cevabı (Şimdilik dummy cevap, sonra geliştirebiliriz)
    final aiMsg = ChatMessage(
      text: "Bu konuda sana yardımcı olabilirim: '$text'. Bu harika bir fikir!", 
      isUser: false, 
      timestamp: DateTime.now()
    );
    state = [...state, aiMsg];
  }
}

// 3. Provider Tanımı: Arayüzün bu sınıfa erişmesi için
final chatProvider = StateNotifierProvider<ChatNotifier, List<ChatMessage>>((ref) {
  return ChatNotifier();
});