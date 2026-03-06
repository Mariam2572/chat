import 'package:cloud_firestore/cloud_firestore.dart';

abstract class RemoteDataBaseService {
  Future<T> get<T>(String path, Function(Map<String, dynamic>) fromMap);
  Future<void> set<T>(String path, T data, Function(T) toMap);
  Future<void> delete(String path);
}

class RemoteDataBaseServiceImpl implements RemoteDataBaseService {
  final FirebaseFirestore _firestore;

  RemoteDataBaseServiceImpl(this._firestore);

  @override
  Future<T> get<T>(String path, Function(Map<String, dynamic>) fromMap) async {
    final docSnapshot = await _firestore.doc(path).get();
    if (!docSnapshot.exists) {
      throw Exception('Document at path $path does not exist');
    }
    return fromMap(docSnapshot.data()!) as T;
  }

  @override
  Future<void> set<T>(String path, T data, Function(T) toMap) async {
    final dataMap = toMap(data);
    await _firestore.doc(path).set(dataMap);
  }

  @override
  Future<void> delete(String path) async {
    // Implement the logic to delete data from the remote database
    await _firestore.doc(path).delete();
  }
}
