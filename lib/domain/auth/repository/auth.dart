//THIS FILE IS FOR THE AUTHENTICATION REPOSITORY
//It is used to define what the app SHOULD DO, not how its implemented.
//An abstract class AuthRepository serves as a contract depended on by the DOMAIN layer.



import 'package:dartz/dartz.dart';
import 'package:ecommerce/data/auth/models/user_creation_req.dart';
import '../../../data/auth/models/user_signin_req.dart';

abstract class AuthRepository {
  Future<Either> signup(UserCreationReq user);
  Future<Either> signin(UserSigninReq user);
  Future<Either> getAges();
  Future<Either> sendPasswordResetEmail(String email);
  Future<bool> isLoggedIn();
  Future<Either> getUser();
}