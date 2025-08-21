import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Users Collection
  CollectionReference get users => _firestore.collection('users');

  // Chats Collection
  CollectionReference get chats => _firestore.collection('chats');

  // Messages Collection
  CollectionReference get messages => _firestore.collection('messages');

  // Get current user document
  DocumentReference get currentUserDoc {
    final user = _auth.currentUser;
    if (user == null) {
      throw Exception('User not authenticated');
    }
    return users.doc(user.uid);
  }

  // User operations
  Future<void> updateUserProfile(Map<String, dynamic> data) async {
    await currentUserDoc.update(data);
  }

  Future<DocumentSnapshot> getUser(String userId) async {
    return await users.doc(userId).get();
  }

  Stream<QuerySnapshot> getUsersStream() {
    return users.orderBy('displayName').snapshots();
  }

  // Chat operations
  Future<String> createChat(List<String> participantIds, String chatName) async {
    final docRef = await chats.add({
      'participants': participantIds,
      'chatName': chatName,
      'createdAt': FieldValue.serverTimestamp(),
      'lastMessage': '',
      'lastMessageTime': FieldValue.serverTimestamp(),
    });
    return docRef.id;
  }

  Stream<QuerySnapshot> getUserChats() {
    final userId = _auth.currentUser!.uid;
    return chats
        .where('participants', arrayContains: userId)
        .orderBy('lastMessageTime', descending: true)
        .snapshots();
  }

  // Message operations
  Future<void> sendMessage(
    String chatId,
    String text, {
    String? type,
    String? fileUrl,
  }) async {
    final userId = _auth.currentUser!.uid;
    
    await messages.add({
      'chatId': chatId,
      'senderId': userId,
      'text': text,
      'type': type ?? 'text',
      'fileUrl': fileUrl,
      'timestamp': FieldValue.serverTimestamp(),
      'readBy': [userId],
    });

    // Update chat last message
    await chats.doc(chatId).update({
      'lastMessage': text,
      'lastMessageTime': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getChatMessages(String chatId) {
    return messages
        .where('chatId', isEqualTo: chatId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }

  Future<void> markMessageAsRead(String messageId) async {
    final userId = _auth.currentUser!.uid;
    await messages.doc(messageId).update({
      'readBy': FieldValue.arrayUnion([userId]),
    });
  }

  // Call operations
  Future<void> logCall(
    String receiverId,
    String type,
    Duration duration,
    bool isMissed,
  ) async {
    final userId = _auth.currentUser!.uid;
    await _firestore.collection('calls').add({
      'callerId': userId,
      'receiverId': receiverId,
      'type': type, // 'audio' or 'video'
      'duration': duration.inSeconds,
      'isMissed': isMissed,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getCallHistory() {
    final userId = _auth.currentUser!.uid;
    return _firestore
        .collection('calls')
        .where('participants', arrayContains: userId)
        .orderBy('timestamp', descending: true)
        .snapshots();
  }
}