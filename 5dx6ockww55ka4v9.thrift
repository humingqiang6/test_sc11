namespace java com.example.chat
namespace py chat

struct ChatMessage {
  1: required string id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string recipient,
  6: optional bool isRead = false
}

// Ejemplo de servicio que podría usar este mensaje
service ChatService {
  void sendMessage(1: ChatMessage message),
  list<ChatMessage> getMessages(1: string userId)
}