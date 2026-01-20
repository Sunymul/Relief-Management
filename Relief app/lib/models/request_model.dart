class ReliefRequest {
String id;
String title;
String description;
String requesterId;
String imageUrl;
String status; // open, assigned, completed
double lat;
double lng;
DateTime createdAt;


ReliefRequest({
required this.id,
required this.title,
required this.description,
required this.requesterId,
this.imageUrl = '',
this.status = 'open',
this.lat = 0,
this.lng = 0,
required this.createdAt,
});


Map<String, dynamic> toMap() => {
'title': title,
'description': description,
'requesterId': requesterId,
'imageUrl': imageUrl,
'status': status,
'lat': lat,
'lng': lng,
'createdAt': createdAt.millisecondsSinceEpoch,
};


static ReliefRequest fromMap(String id, Map<String, dynamic> m) {
return ReliefRequest(
id: id,
title: m['title'] ?? '',
description: m['description'] ?? '',
requesterId: m['requesterId'] ?? '',
imageUrl: m['imageUrl'] ?? '',
status: m['status'] ?? 'open',
lat: (m['lat'] ?? 0).toDouble(),
lng: (m['lng'] ?? 0).toDouble(),
createdAt: DateTime.fromMillisecondsSinceEpoch(m['createdAt'] ?? 0),
);
}
}