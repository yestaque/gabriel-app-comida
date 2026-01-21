import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../providers/carrinho_provider.dart';
import '../services/pedido_service.dart';

class PixScreen extends StatelessWidget {
  const PixScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final carrinho = Provider.of<CarrinhoProvider>(context);

    final pixCopiaCola =
        '00020126360014BR.GOV.BCB.PIX0114SEU-PIX-AQUI5204000053039865405'
        '${carrinho.total.toStringAsFixed(2)}'
        '5802BR5920App Comidas6009SAO PAULO62070503***6304ABCD';

    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento PIX')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            QrImageView(
              data: pixCopiaCola,
              size: 220,
            ),
            const SizedBox(height: 20),
            Text(
              'Total: R\$ ${carrinho.total.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),

            // ✅ BOTÃO CORRETO
            ElevatedButton(
              onPressed: () async {
                await PedidoService.salvarPedido(
                  carrinho.total,
                  carrinho.itens,
                );

                carrinho.limpar();

                if (!context.mounted) return;

                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Já paguei'),
            ),
          ],
        ),
      ),
    );
  }
}
