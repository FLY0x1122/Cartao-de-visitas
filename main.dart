// Copyright (c) 2026, the Dart project authors. Please see the AUTHORS file
// for details. All rights reserved. Use of this source code is governed by a
// BSD-style license that can be found in the LICENSE file.

import 'package:material_ui/material_ui.dart';

Widget LinhaContado(IconData icone, String texto) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icone, color: Colors.teal),
      SizedBox(width: 8),
      Text(texto, style: TextStyle(fontSize: 16)),
    ],
  );
}

Widget ApresentacaoLinguagens(List<(String, IconData)> habilidades) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text("Habilidades", style: TextStyle(fontSize: 24)),
      for (final (String nome, IconData icone) in habilidades)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icone, size: 20, color: Colors.teal),
            SizedBox(width: 8),
            Text(nome, style: TextStyle(fontSize: 16)),
          ],
        ),
    ],
  );
}

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Meu Cartão")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 50,
                backgroundColor: Colors.teal,
                child: Text(
                  "F",
                  style: TextStyle(fontSize: 32, color: Colors.white),
                ),
                /*
                backgroundImage: NetworkImage(
                  "https://avatars.githubusercontent.com/u/355468822?v=4",
                ),
                */
              ),
              SizedBox(height: 16),
              Text(
                "Flávio",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              Text(
                "Desenvolvedor Flutter",
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
              SizedBox(width: 24),
              LinhaContado(Icons.mail, "flavioperera1122@gmail.com"),
              LinhaContado(Icons.phone, "49 9999-0000"),
              SizedBox(width: 24),

              ApresentacaoLinguagens([
                ('python', Icons.code),
                ('bash', Icons.terminal),
                ('JavaScript', Icons.javascript),
                ('C/C++', Icons.code),
              ]),
            ],
          ),
        ),
      ),
    ),
  );
}
