import 'package:flutter/material.dart';
import '../models/comida.dart';

class CarrinhoProvider extends ChangeNotifier {
  final Map<String, int> _itens = {};
  final Map<String, Comida> _comidas = {};

  Map<String, int> get itens => _itens;

  void adicionar(Comida comida) {
    _itens.update(comida.id, (qtd) => qtd + 1, ifAbsent: () => 1);
    _comidas[comida.id] = comida;
    notifyListeners();
  }

  double get total {
    double soma = 0;
    _itens.forEach((id, qtd) {
      soma += _comidas[id]!.preco * qtd;
    });
    return soma;
  }

  void limpar() {
    _itens.clear();
    notifyListeners();
  }

  List<Comida> get listaComidas =>
      _itens.keys.map((id) => _comidas[id]!).toList();
}
