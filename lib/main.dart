import 'package:flutter/material.dart';

import 'screens/home.dart';
import 'screens/explorar.dart';
import 'screens/pesquisa.dart';
import 'screens/minha_lista.dart';

void main() {
  runApp(const NexPlayApp());
}

class NexPlayApp extends StatelessWidget {
  const NexPlayApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'NEXPLAY',

      // Tema do aplicativo
      theme: ThemeData(
        useMaterial3: true,

        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF0B0E17),

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C3AED),
          brightness: Brightness.dark,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B0E17),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),

      home: const TelaPrincipal(),
    );
  }
}

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  // Tela selecionada
  int indiceSelecionado = 0;

  // Telas do aplicativo
  final List<Widget> telas = [
    const HomeScreen(),
    const ExplorarScreen(),
    const PesquisaScreen(),
    const MinhaListaScreen(),
  ];

  // Títulos das telas
  final List<String> titulos = [
    'NEXPLAY',
    'Explorar',
    'Pesquisa',
    'Minha lista',
  ];

  // Altera a tela selecionada
  void alterarTela(int indice) {
    setState(() {
      indiceSelecionado = indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Cabeçalho
      appBar: AppBar(
        title: Text(
          titulos[indiceSelecionado],

          style: TextStyle(
            fontSize: indiceSelecionado == 0 ? 28 : 22,

            fontWeight: FontWeight.bold,

            color: indiceSelecionado == 0
                ? const Color(0xFFA78BFA)
                : Colors.white,

            letterSpacing: indiceSelecionado == 0 ? 2 : 0,
          ),
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.account_circle_outlined, size: 30),

            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Perfil do usuário')),
              );
            },
          ),

          const SizedBox(width: 8),
        ],
      ),

      // Conteúdo da tela selecionada
      body: SafeArea(child: telas[indiceSelecionado]),

      // Menu inferior
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: indiceSelecionado,

        onTap: alterarTela,

        type: BottomNavigationBarType.fixed,

        backgroundColor: const Color(0xFF171A29),

        selectedItemColor: const Color(0xFFA78BFA),

        unselectedItemColor: Colors.white54,

        selectedFontSize: 12,
        unselectedFontSize: 11,

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Início',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: 'Explorar',
          ),

          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Pesquisa'),

          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border),
            activeIcon: Icon(Icons.bookmark),
            label: 'Minha lista',
          ),
        ],
      ),
    );
  }
}
