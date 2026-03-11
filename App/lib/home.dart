import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    const Color corPrincipal = Color(0xFF58CC02);
    const Color corSombra = Color(0xFF46A302);
    const Color corBorda = Color(0xFFE5E5E5);

    final Color corIconesFundo = Colors.lightGreen.withOpacity(0.15); // Não sei porque o "withOpacity" ficou assim, mas funcionou a apacidade e a cor dela normalmente

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          _buildBackgroundIcons(corIconesFundo),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.thirty_fps_rounded,
                      size: 100,
                      color: corPrincipal,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "Code Ease",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: corPrincipal,
                        letterSpacing: -1.5,
                      ),
                    ),
                    const Text(
                      "Aprenda programar em 30 minutos!",
                      style: TextStyle(color: Colors.green, fontSize: 16),
                    ),
                    const Text(
                      "Entre para aprender se divertindo.",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    const SizedBox(height: 40),

                    // Input E-mail
                    TextFormField(
                      decoration: InputDecoration(
                        hintText: "E-mail",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.9), // Leve transparência
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: corBorda, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: corPrincipal, width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),

                    // Input Senha
                    TextFormField(
                      obscureText: true,
                      decoration: InputDecoration(
                        hintText: "Senha",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.9),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: corBorda, width: 2),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: const BorderSide(color: corPrincipal, width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Botão 3D
                    GestureDetector(
                      onTap: () {
                        if (_formKey.currentState!.validate()) {
                          print("Login realizado!");
                        }
                      },
                      child: Container(
                        height: 60,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: corSombra,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 5),
                          decoration: BoxDecoration(
                            color: corPrincipal,
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: const Center(
                            child: Text(
                              "ENTRAR",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "CRIAR UMA CONTA",
                        style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  Widget _buildBackgroundIcons(Color color) {
    return Positioned.fill(
      child: IgnorePointer(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.terminal, size: 50, color: color),
                const SizedBox(width: 100),
                Icon(Icons.code, size: 70, color: color),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.bug_report, size: 60, color: color),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(Icons.javascript, size: 80, color: color), //<= Olha ae, coloquei o Java no Dart... kkkkkkkkkkkkkkk :)
                const SizedBox(width: 50),
                Icon(Icons.html, size: 60, color: color),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Icon(Icons.css, size: 50, color: color),
                Icon(Icons.data_object, size: 50, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
