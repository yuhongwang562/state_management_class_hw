import 'package:flutter/cupertino.dart';

import '../models/app_user.dart';

class UserProvider extends ChangeNotifier {
  AppUser? _user;

  void setUser(AppUser? user){
    _user = user;
  }

  AppUser? getUser() => _user;
}