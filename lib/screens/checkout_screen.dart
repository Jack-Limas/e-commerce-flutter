import 'package:flutter/material.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Finalizar compra")),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(labelText: "Nombre completo"),
            ),
            const TextField(
              decoration: InputDecoration(labelText: "Dirección"),
            ),
            const TextField(
              decoration: InputDecoration(labelText: "Número de tarjeta"),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Pago realizado exitosamente"),
                  ),
                );
              },
              child: const Text("Confirmar pago"),
            ),
          ],
        ),
      ),
    );
  }
}
