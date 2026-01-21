import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class PedidoService {
  static Future<void> salvarPedido(
    double total,
    Map<String, int> itens,
  ) async {
    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection('pedidos').add({
      'userId': user!.uid,
      'total': total,
      'itens': itens,
      'data': Timestamp.now(),
      'status': 'aguardando',
    });
  }
}
