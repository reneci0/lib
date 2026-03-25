
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Función para Registrarse
  Future<String?> registrar(String email, String password, String nickname) async {
    try {
      // 1. Crea el usuario en Authentication
      UserCredential res = await _auth.createUserWithEmailAndPassword(
          email: email, password: password);
      
      // 2. Guarda el apodo en la colección 'Usuarios'
      await _db.collection('Usuarios').doc(res.user!.uid).set({
        'uid': res.user!.uid,
        'nickname': nickname,
        'email': email,
      });
      return null; // Sin errores
    } catch (e) {
      return e.toString(); // Retorna el error si algo falla
    }
  }

  // Función para Iniciar Sesión
  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      return null;
    } catch (e) {
      return e.toString();
    }
  }
}

