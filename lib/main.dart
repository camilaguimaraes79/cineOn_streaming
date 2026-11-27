import 'package:flutter/material.dart';
import 'data/catalogo.dart';
import 'screens/tela_inicio.dart';
import 'screens/tela_explorar.dart';
import 'screens/tela_pesquisa.dart';
import 'screens/favoritos.dart';

const Color azulMarinho = Color(0xFF071526);
const Color azulProfundo = Color(0xFF123B67);
const Color azulEletrico = Color(0xFF38BDF8);
const Color branco = Color(0xFFFFFFFF);

void main() {
  runApp(const CineOnApp());
}

class CineOnApp extends StatelessWidget {
  const CineOnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CineOn',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: azulMarinho,
        colorScheme: ColorScheme.fromSeed(
          seedColor: azulEletrico,
          brightness: Brightness.dark,
          surface: azulMarinho,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: azulMarinho,
          foregroundColor: branco,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: branco),
          bodyLarge: TextStyle(color: branco),
        ),
      ),
      home: const NavegacaoPrincipal(),
    );
  }
}

class NavegacaoPrincipal extends StatefulWidget {
  const NavegacaoPrincipal({super.key});

  @override
  State<NavegacaoPrincipal> createState() => _NavegacaoPrincipalState();
}

class _NavegacaoPrincipalState extends State<NavegacaoPrincipal> {
  int paginaSelecionada = 0;

  final List<Widget> telas = const [
    HomeScreen(),
    ExplorarScreen(),
    PesquisaScreen(),
    MinhaListaScreen(),
  ];

  void selecionarPagina(int indice) {
    setState(() {
      paginaSelecionada = indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: paginaSelecionada,
        children: telas,
      ),
      bottomNavigationBar: NavigationBar(
        height: 68,
        backgroundColor: azulProfundo,
        indicatorColor: azulEletrico.withOpacity(0.20),
        selectedIndex: paginaSelecionada,
        onDestinationSelected: selecionarPagina,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: azulEletrico),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore, color: azulEletrico),
            label: 'Explorar',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            selectedIcon: Icon(Icons.search, color: azulEletrico),
            label: 'Pesquisa',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark, color: azulEletrico),
            label: 'Minha lista',
          ),
        ],
      ),
    );
  }
}
