namespace py chat
namespace java chat

struct ChatMessage {
  1: required string id,
  2: required string sender,
  3: required string content,
  4: required i64 timestamp,
  5: optional string roomId,
  6: optional bool isSystemMessage = false
}

// Example of a message delivery acknowledgment
struct MessageAck {
  1: required string messageId,
  2: required string recipient,
  3: required i64 receivedAt,
  4: optional bool read = false
}

// A simple room definition
struct ChatRoom {
  1: required string id,
  2: required string name,
  3: optional list<string> participants,
  4: optional string creator,
  5: optional i64 createdAt
}