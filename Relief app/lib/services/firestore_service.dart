import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/request_model.dart';


class FirestoreService {
final FirebaseFirestore _db = FirebaseFirestore.instance;


Stream<List<ReliefRequest>> requestsStream() {
return _db.collection('requests').orderBy('createdAt', descending: true).snapshots().map((snap) {
return snap.docs.map((d) => ReliefRequest.fromMap(d.id, d.data())).toList();
});
}


Future<String> createRequest(ReliefRequest r) async {
final doc = await _db.collection('requests').add(r.toMap());
return doc.id;
}


Future<void> updateRequest(String id, Map<String, dynamic> data) async {
await _db.collection('requests').doc(id).update(data);
}


Future<void> deleteRequest(String id) async {
await _db.collection('requests').doc(id).delete();
}
}