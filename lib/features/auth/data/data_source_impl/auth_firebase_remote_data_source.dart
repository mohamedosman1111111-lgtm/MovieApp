import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:injectable/injectable.dart';
import 'package:movie/core/resources/constants_manager.dart';
import 'package:movie/features/auth/data/data_source/auth_remote_data_source.dart';
import 'package:movie/features/auth/data/models/user_model.dart';
import 'package:movie/features/auth/domain/parameters/login_parameter.dart';
import 'package:movie/features/auth/domain/parameters/register_parameter.dart';
@LazySingleton(as: AuthRemoteDataSource)
class AuthFirebaseRemoteDataSource implements AuthRemoteDataSource{

@override
  Future <UserModel> register(RegisterParameter parameter)async{
    final userCredential=await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: parameter.email.trim(),
        password: parameter.password
    );
    final model=UserModel(
        uid: userCredential.user!.uid,
        email: parameter.email,
        name: parameter.name,
        phone: parameter.phone
    );
  try  {
      await FirebaseFirestore.instance.
      collection(AppConstants.usersCollection).
      doc(model.uid).set(model.toFirestore()).
      timeout(Duration(seconds: 3));
    }catch(e) {
    debugPrint('Firestore write error/timeout: $e');
  }
    return model;

  }

@override
  Future <UserModel> login(LoginParameter parameter)async{
   final userCredential=await FirebaseAuth.instance.signInWithEmailAndPassword(
       email: parameter.email,
       password:parameter.password
   );

     final doc = await FirebaseFirestore.instance.
     collection(AppConstants.usersCollection).
     doc(userCredential.user!.uid).get();


   return UserModel.fromFirestore(doc);


  }

}