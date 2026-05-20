import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(DevicePreview(
    builder: (context) => MeuApp(),
  ));
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,
      theme: ThemeData(
        useMaterial3: true, 
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 231, 141, 178),
          secondary:
              const Color.fromARGB(255, 12, 7, 7), 
        ),
      ),
      home: TeladDesign(),
    );
  }
}
class TeladDesign extends StatelessWidget {
  var perguntaSelecionada = 0;

  void responder() {
    perguntaSelecionada++;
    print('Pergunta respondida. Nova posição: $perguntaSelecionada');
  }

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Iara Dias',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 255, 255, 255),
            letterSpacing: 2,
          ),
        ),
        backgroundColor: cores.secondary,
        centerTitle: true,
      ),
      body: Center ( child: Container( height: 550, width: 400,
        
        child: Card (
        color: const Color.fromARGB(255, 170, 208, 224),
        
        child: Column(
        children: [
          // Usando componentes customizados para manter o código limpo

          Padding(
             padding: const EdgeInsets.all(20.0),
             child: Image.network(
              'https://m.media-amazon.com/images/M/MV5BNWQyMTJiZWYtNzQ2Mi00Y2E1LThmNzgtNGU0ZjQ3NTg5YWRhXkEyXkFqcGc@._V1_.jpg',
               height: 300,
               width: 300,
               fit:
                   BoxFit.contain, // Faz a imagem preencher o espaço sem distorcer
                   
             ),
           ),

           Text(
             'Barraca Do Beijo',
              style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
           ),
           ),

           Text(
             'A Barraca do Beijo nasceu no Wattpad em 2011, escrito por Beth Reekles (15 anos). O livro físico saiu em 2012 e virou trilogia de sucesso na Netflix (2018–2021).',
              style: TextStyle(
              fontSize: 12,
           ),
           ),

ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: const Color.fromRGBO(04, 142, 201, 1),
    // Ordem: Esquerda, Topo, Direita, Baixo
    padding: const EdgeInsets.all(20.0),
  ),
  onPressed: () {},
  
  child: const Text('Ver mais'),
)



          
        ],
      ),
      )
      )
      )
    );
  }
}

// --- COMPONENTES SEPARADOS (CUSTOM WIDGETS) ---

class BotaoResposta extends StatelessWidget {
  final String texto;

  // 'super.key' ajuda o Flutter a rastrear o widget na árvore de elementos
  const BotaoResposta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity, // Faz o botão ocupar a largura total disponível
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        onPressed: () {
          // Aqui vai a lógica de quando o usuário clica
          print('Resposta escolhida: $texto');
        },
        child: Text(texto),
      ),
    );
  }
}

class TextosPergunta extends StatelessWidget {
  final String texto;

  const TextosPergunta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Color.fromARGB(221, 255, 255, 255),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}