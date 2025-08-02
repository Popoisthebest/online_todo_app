import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class FirestoreService with ChangeNotifier {
  // instance of firestore
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // todo list
  Map<String, dynamic> _todoList = {};

  // id
  int _id = 0;

  // user name
  String? _userName = '';

  // user id
  String _userUid = '';

  // is data exist?
  bool _dataExist = false;

  // get user name
  Future<void> getUserNames() async {
    // Firebase Authentication에서 현재 사용자 가져오기
    final user = FirebaseAuth.instance.currentUser;
    try {
      if (user != null) {
        final docRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.displayName);

        // Firestore 문서 데이터 한 번 가져오기
        final snapshot = await docRef.get();

        if (snapshot.exists && snapshot.data() != null) {
          _userName = user.displayName;
          _userUid = user.uid;
          print('firestore_sercive: userName: $_userName, userUid: $_userUid');
          notifyListeners();
        } else {
          debugPrint('Firestore 문서가 비어 있습니다.');
        }
      } else {
        debugPrint('User Data가 존재하지 않음 -> 로그인되지 않음.');
      }
    } catch (e) {
      debugPrint('Error in getUserNames: $e');
    }
  }

  // get todos
  Future<void> getTodos() async {
    await getUserNames();
    // _userUid 값 검증
    if (_userUid.isEmpty) {
      debugPrint('Error: _userUid is null or empty. Cannot fetch todos.');
    } else {
      // Firestore 실시간 데이터 가져오기
      FirebaseFirestore.instance
          .collection('할 일 상자')
          .doc(_userUid)
          .snapshots()
          .listen(
        (event) {
          // Firestore 문서가 존재하고, 데이터가 비어 있지 않을 경우
          if (event.exists &&
              event.data() != null &&
              event.data()!.isNotEmpty) {
            _dataExist = true; // 데이터 존재 여부를 true로 설정
            _todoList = event.data()!; // Firestore 데이터 저장
            _id = int.parse(event.data()!.keys.last) + 1; // 새로운 ID 계산
            print(_todoList.toString());
            print('todoList 불러오기 성공');
          } else {
            // 데이터가 없거나 문서가 비어 있을 경우
            _dataExist = false; // 데이터 없음 표시
            _todoList = {}; // 빈 Map으로 초기화
            print('Data is not exist in Firestore.');
          }
          notifyListeners(); // UI 업데이트
        },
        onError: (error) {
          // 오류 발생 시 처리
          print('Firestore error: $error');
        },
      );
    }
  }

  // add todo
  void addTodo(String todo) async {
    // todoList에 Todo추가
    _todoList.addAll({
      _id.toString(): {todo: false}
    });

    print('todo_list: $_todoList');

    // plus
    _id++;

    // Firebase에 Todo업데이트
    _firestore.collection('할 일 상자').doc(_userUid).set(_todoList);

    // 업데이트
    print('todo 추가');
  }

  // todo delete
  void deleteTodo(String id) {
    _todoList.remove(id);
    // Firebase에 Todo업데이트
    FirebaseFirestore.instance
        .collection('할 일 상자')
        .doc(_userUid)
        .set(_todoList);
  }

  // todo complete
  void onCompletedClick(String id) {
    if (_todoList.containsKey(id)) {
      // 해당 ID의 할 일을 가져옴
      String todoKey = _todoList[id]!.keys.first;
      bool currentStatus = _todoList[id]![todoKey]!;
      // 완료 상태 반전
      _todoList[id] = {todoKey: !currentStatus};

      // Firebase에 Todo업데이트
      _firestore.collection('할 일 상자').doc(_userUid).set(_todoList);
    }
  }
}
