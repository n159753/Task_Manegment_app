import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:meta/meta.dart';

part 'registration_state.dart';

class RegistrationCubit extends Cubit<RegistrationState> {
  RegistrationCubit() : super(RegistrationInitial());

  Future<void> register({
    required String email,
    required String password,
    required String name,
  }) async {
    emit(RegistrationLoading());

    try {
      UserCredential credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);

      String uid = credential.user!.uid;

      await FirebaseFirestore.instance.collection("users").doc(uid).set({
        "name": name,
        "email": email,
        "createdAt": FieldValue.serverTimestamp(),
      });

      emit(RegistrationSuccess(userEmail: email));
    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        emit(
          RegistrationError(
            passwordError: 'The password provided is too weak.',
          ),
        );
      } else if (e.code == 'email-already-in-use') {
        emit(
          RegistrationError(
            emailError: 'The account already exists for that email.',
          ),
        );
      } else if (e.code == 'invalid-email') {
        emit(RegistrationError(emailError: 'Invalid email address.'));
      } else {
        emit(RegistrationError(message: e.message ?? 'Registration error'));
      }
    } catch (e) {
      emit(RegistrationError(message: 'Unexpected error: $e'));
    }
  }
}
