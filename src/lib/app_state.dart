import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  /// toggles select/check/like buttons
  bool _selectToggle = false;
  bool get selectToggle => _selectToggle;
  set selectToggle(bool value) {
    _selectToggle = value;
  }

  /// keeps track  of  num of slected articles
  int _numSelections = 0;
  int get numSelections => _numSelections;
  set numSelections(int value) {
    _numSelections = value;
  }

  String _skillLevel = 'Beginner';
  String get skillLevel => _skillLevel;
  set skillLevel(String value) {
    _skillLevel = value;
  }

  bool _likesProf = false;
  bool get likesProf => _likesProf;
  set likesProf(bool value) {
    _likesProf = value;
  }

  bool _likesEvent = false;
  bool get likesEvent => _likesEvent;
  set likesEvent(bool value) {
    _likesEvent = value;
  }

  /// List of connected users online
  List<int> _onlineUserIDs = [];
  List<int> get onlineUserIDs => _onlineUserIDs;
  set onlineUserIDs(List<int> value) {
    _onlineUserIDs = value;
  }

  void addToOnlineUserIDs(int value) {
    onlineUserIDs.add(value);
  }

  void removeFromOnlineUserIDs(int value) {
    onlineUserIDs.remove(value);
  }

  void removeAtIndexFromOnlineUserIDs(int index) {
    onlineUserIDs.removeAt(index);
  }

  void updateOnlineUserIDsAtIndex(
    int index,
    int Function(int) updateFn,
  ) {
    onlineUserIDs[index] = updateFn(_onlineUserIDs[index]);
  }

  void insertAtIndexInOnlineUserIDs(int index, int value) {
    onlineUserIDs.insert(index, value);
  }

  String _test = 'test';
  String get test => _test;
  set test(String value) {
    _test = value;
  }

  bool _isWebSocketOpen = false;
  bool get isWebSocketOpen => _isWebSocketOpen;
  set isWebSocketOpen(bool value) {
    _isWebSocketOpen = value;
  }

  List<MessageStructStruct> _newMessage = [];
  List<MessageStructStruct> get newMessage => _newMessage;
  set newMessage(List<MessageStructStruct> value) {
    _newMessage = value;
  }

  void addToNewMessage(MessageStructStruct value) {
    newMessage.add(value);
  }

  void removeFromNewMessage(MessageStructStruct value) {
    newMessage.remove(value);
  }

  void removeAtIndexFromNewMessage(int index) {
    newMessage.removeAt(index);
  }

  void updateNewMessageAtIndex(
    int index,
    MessageStructStruct Function(MessageStructStruct) updateFn,
  ) {
    newMessage[index] = updateFn(_newMessage[index]);
  }

  void insertAtIndexInNewMessage(int index, MessageStructStruct value) {
    newMessage.insert(index, value);
  }
}
