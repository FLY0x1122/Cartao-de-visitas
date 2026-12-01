// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Previsão do Tempo'),
          backgroundColor: Colors.orange,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.wb_sunny, size: 100, color: Colors.orange),
              Text(
                "28°C",
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              ),
              Text(
                "Videira - SC",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),

              LinhaInfo(Icons.water_drop, "Umidade: 65%"),
              LinhaInfo(Icons.air, "Vento: 12Km/h"),
              LinhaInfo(Icons.thermostat, "Sensação: 30°C"),
            ],
          ),
        ),
        backgroundColor: Colors.orange[50],
      ),
    ),
  );
}

Widget LinhaInfo(IconData icone, String texto) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icone, color: Colors.orange),
      SizedBox(width: 8),
      Text(texto, style: TextStyle(fontSize: 16)),
    ],
  );
}
