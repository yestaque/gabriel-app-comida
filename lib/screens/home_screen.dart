import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/comidas.dart';
import '../providers/carrinho_provider.dart';
import 'historico_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carrinho = Provider.of<CarrinhoProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardápio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const HistoricoScreen(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.pushNamed(context, '/carrinho');
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: comidas.length,
        itemBuilder: (context, index) {
          final comida = comidas[index];

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.network(
                comida.imagem,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
              title: Text(comida.nome),
              subtitle: Text(
                'R\$ ${comida.preco.toStringAsFixed(2)}',
              ),
              trailing: IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  carrinho.adicionar(comida);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
