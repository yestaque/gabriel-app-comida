import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/carrinho_provider.dart';

class CarrinhoScreen extends StatelessWidget {
  const CarrinhoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carrinho = Provider.of<CarrinhoProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Carrinho')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: carrinho.itens.entries.map((item) {
                final comida = carrinho.listaComidas
                    .firstWhere((c) => c.id == item.key);
                return ListTile(
                  title: Text(comida.nome),
                  subtitle: Text('Qtd: ${item.value}'),
                  trailing: Text(
                    'R\$ ${(comida.preco * item.value).toStringAsFixed(2)}',
                  ),
                );
              }).toList(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Total: R\$ ${carrinho.total.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/pix');
                  },
                  child: const Text('Pagar com PIX'),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
