import 'package:flutter/material.dart';

/// StatefulWidget porque aquí SÍ cambiarán datos.
/// En este caso, la opción seleccionada.
class PantallaRadio extends StatefulWidget {

  @override
  State<PantallaRadio> createState() => _PantallaRadioState();
}

/// Clase donde vive el estado de la pantalla.
class _PantallaRadioState extends State<PantallaRadio> {

  /// Variable que guarda la opción seleccionada.
  /// Inicialmente será "Tarjeta".
  String metodoPago = "Tarjeta";

  @override
  Widget build(BuildContext context) {

    /// Scaffold crea la estructura básica de la pantalla.
    return Scaffold(

      /// Barra superior.
      appBar: AppBar(
        title: const Text("Método de pago"),
      ),

      /// Contenido principal.
      body: Padding(

        /// Espacio alrededor del contenido.
        padding: const EdgeInsets.all(20),

        child: Column(

          /// Alinea los elementos a la izquierda.
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// Texto principal.
            const Text(
              "Selecciona un método de pago:",

              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black
              ),
            ),

            /// Espacio vertical.
            const SizedBox(height: 20),

            /// Primer Radio Button.
            RadioListTile(

              /// Texto que aparece al lado.
              title: const Text("Tarjeta"),

              /// Valor de esta opción.
              value: "Tarjeta",

              /// Variable que guarda la opción seleccionada.
              groupValue: metodoPago,

              /// Se ejecuta cuando seleccionas esta opción.
              onChanged: (value) {

                /// setState actualiza la pantalla.
                setState(() {

                  /// Guardamos la nueva opción.
                  metodoPago = value!;
                });
              },
            ),

            /// Segundo Radio Button.
            RadioListTile(
              title: const Text("PayPal"),
              value: "PayPal",
              groupValue: metodoPago,

              onChanged: (value) {
                setState(() {
                  metodoPago = value!;
                });
              },
            ),

            /// Tercer Radio Button.
            RadioListTile(
              title: const Text("Efectivo"),
              value: "Efectivo",
              groupValue: metodoPago,

              onChanged: (value) {
                setState(() {
                  metodoPago = value!;
                });
              },
            ),

            /// Espacio vertical.
            const SizedBox(height: 30),

            /// Texto que muestra la opción elegida.
            Text(
              "Método seleccionado: $metodoPago",

              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}