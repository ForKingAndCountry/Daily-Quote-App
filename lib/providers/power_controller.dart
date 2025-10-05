import 'package:flutter/foundation.dart';

class PowerController extends ChangeNotifier {
  bool _isPowerOn = false;

  bool get isPowerOn => _isPowerOn;

  String get statusText => _isPowerOn ? 'ON' : 'OFF';
  
  String get statusDescription => _isPowerOn 
      ? 'Your devices are currently powered on' 
      : 'Your devices are currently powered off';

  void togglePower() {
    _isPowerOn = !_isPowerOn;
    notifyListeners();
  }

  void turnOn() {
    if (!_isPowerOn) {
      _isPowerOn = true;
      notifyListeners();
    }
  }

  void turnOff() {
    if (_isPowerOn) {
      _isPowerOn = false;
      notifyListeners();
    }
  }
}
