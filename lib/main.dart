import 'package:flutter/material.dart';

void main() {
  runApp(CTBDNApp());
}

class CTBDNApp extends StatelessWidget {
  const CTBDNApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CT.BDN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Color(0xFFFFF41C),
        scaffoldBackgroundColor: Colors.black,
      ),
      home: LoginPage(),
    );
  }
}

//
// 🔐 LOGIN PAGE
//
class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              children: [

                Icon(Icons.fitness_center,
                    size: 80, color: Color(0xFFFFF41C)),

                SizedBox(height: 20),

                Text(
                  "CT.BDN",
                  style: TextStyle(
                    color: Color(0xFFFFF41C),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text("Entre na sua conta",
                    style: TextStyle(color: Colors.white70)),

                SizedBox(height: 40),

                TextField(
                  controller: emailController,
                  style: TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Email", Icons.email),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: senhaController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Senha", Icons.lock),
                ),

                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: _buttonStyle(),
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => HomePage()),
                      );
                    },
                    child: Text("Entrar",
                        style: TextStyle(color: Colors.black)),
                  ),
                ),

                SizedBox(height: 20),

                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CadastroPage()),
                    );
                  },
                  child: Text(
                    "Não tem conta? Cadastre-se",
                    style: TextStyle(
                      color: Color(0xFFFFF41C),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// 📝 CADASTRO PAGE
//
class CadastroPage extends StatelessWidget {
  final nomeController = TextEditingController();
  final emailController = TextEditingController();
  final senhaController = TextEditingController();

  CadastroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cadastro"),
        backgroundColor: Color(0xFFFFF41C),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              children: [

                Icon(Icons.person_add,
                    size: 80, color: Color(0xFFFFF41C)),

                SizedBox(height: 20),

                Text(
                  "Criar Conta",
                  style: TextStyle(
                    color: Color(0xFFFFF41C),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30),

                TextField(
                  controller: nomeController,
                  style: TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Nome", Icons.person),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: emailController,
                  style: TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Email", Icons.email),
                ),

                SizedBox(height: 20),

                TextField(
                  controller: senhaController,
                  obscureText: true,
                  style: TextStyle(color: Colors.white),
                  decoration: _inputDecoration("Senha", Icons.lock),
                ),

                SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: _buttonStyle(),
                    onPressed: () {
                      if (nomeController.text.isEmpty ||
                          emailController.text.isEmpty ||
                          senhaController.text.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Preencha tudo")),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Conta criada!")),
                        );
                        Navigator.pop(context);
                      }
                    },
                    child: Text("Cadastrar",
                        style: TextStyle(color: Colors.black)),
                  ),
                ),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

//
// 🏠 HOME PAGE
//
class HomePage extends StatelessWidget {
  const HomePage({super.key});


  Widget plano(BuildContext context, String nome, String preco, String descricao) {
    return Container(
      width: MediaQuery.of(context).size.width > 600
          ? 250
          : MediaQuery.of(context).size.width * 0.8,
      padding: EdgeInsets.all(20),
      margin: EdgeInsets.all(10), 
      decoration: BoxDecoration(
        color: Colors.black,
        border: Border.all(color: Color(0xFFFFF41C), width: 2),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [

          Text(nome,
              style: TextStyle(
                  color: Color(0xFFFFF41C),
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),

          SizedBox(height: 10),

          Text(preco,
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold)),

          SizedBox(height: 10),

          Text(descricao,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70)),

          SizedBox(height: 15),

          ElevatedButton(
            style: _buttonStyle(),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Plano selecionado!")),
              );
            },
            child: Text("Assinar",
                style: TextStyle(color: Colors.black)),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      appBar: AppBar(
        title: Text("CT.BDN Academia"),
        backgroundColor: Color(0xFFFFF41C),
        actions: [
          IconButton(
            icon: Icon(Icons.logout, color: Colors.black),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => LoginPage()),
              );
            },
          )
        ],
      ),

      body: Center(
        child: Column(
          children: [

            SizedBox(height: 40),

            Text(
              "BEM-VINDO AO CT.BDN",
              style: TextStyle(
                color: Color(0xFFFFF41C),
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            Wrap(
              alignment: WrapAlignment.center,
              children: [
                plano(context, "Plano Simples", "R\$120",
                    "Acesso básico"),
                plano(context, "Plano VIP", "R\$150",
                    "Acesso completo"),
                plano(context, "Plano Estudantil", "R\$89",
                    "Desconto estudante"),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

//
// 🎨 ESTILO REUTILIZÁVEL
//
InputDecoration _inputDecoration(String hint, IconData icon) {
  return InputDecoration(
    hintText: hint,
    hintStyle: TextStyle(color: Colors.white54),
    prefixIcon: Icon(icon, color: Color(0xFFFFF41C)),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFFFF41C)),
      borderRadius: BorderRadius.circular(12),
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Color(0xFFFFF41C), width: 2),
      borderRadius: BorderRadius.circular(12),
    ),
  );
}

ButtonStyle _buttonStyle() {
  return ElevatedButton.styleFrom(
    backgroundColor: Color(0xFFFFF41C),
    padding: EdgeInsets.symmetric(vertical: 15),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  );
}