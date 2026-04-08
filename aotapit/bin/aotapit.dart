import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:aotapit/aotapit.dart';

void salvar(conteudo) {
  final arquivo = File('./backup_api.json');
  List<Map<String, dynamic>> listaParaSalvar =
      conteudo.map((personaegem) => personaegem.toJson()).toList();
  arquivo.writeAsStringSync(jsonEncode(listaParaSalvar));
}

Future<List<dynamic>> buscarPersonagem(String termoBusca) async {
  final url = Uri.parse(
    'https://api.attackontitanapi.com/characters',
  );

  final resposta = await http.get(url);

  if (resposta.statusCode == 200) {
    Map<String, dynamic> corpoDaResposta = jsonDecode(resposta.body);
    return corpoDaResposta["results"];
  } else {
    throw Exception('Erro no servidor: Código ${resposta.statusCode}');
  }
}

Future<void> main() async {
  print('=== PORTAL DE PERSONAGENS ===\n');
  while (true) {
    print("[1] - Listar tudo \n[2] - Pesquisar \n[3] - Deletar \n[0] - Sair");
    stdout.write("Digite a opção:");
    String op = stdin.readLineSync()!;
    if (op == "0") {
      print("\nFinalizando sistema...");
      break;
    }
    if (op == "1") {
      try {
        List<dynamic> listaPersonagens = await buscarPersonagem("");
        print("==== LISTA DOS PERSONAGENS ====");

        for (var personagem in listaPersonagens) {
          String name = personagem['name'];
          String gender = personagem['gender'];
          dynamic age = personagem['age'];
          String residence = personagem['residence'];
          String occupation = personagem['occupation'];
          Personagem novoPersonagem =
              Personagem(name, gender, age, residence, occupation);
          novoPersonagem.exibirDetalhes();
        }
      } catch (e) {
        print("Falha ao carregar os dados: $e");
      }
    }
    if (op == "2") {
      stdout.write('Digite o nome (ou parte do nome) do personagem: ');
      String pesquisa = stdin.readLineSync()!;

      print('\nBuscando "$pesquisa" nos servidores... ☁️\n');

      List<Personagem> personagensEncontrados = [];

      try {
        List<dynamic> listaDaInternet = await buscarPersonagem(pesquisa);

        for (var item in listaDaInternet) {
          String name = item['name'];
          String gender = item['gender'];
          int age = item['age'];
          String residence = item['residence'];
          String occupation = item['occupation'];

          Personagem novoPersonagem =
              Personagem(name, gender, age, residence, occupation);
          personagensEncontrados.add(novoPersonagem);
        }

        if (personagensEncontrados.isEmpty) {
          print('❌ Nenhum personagem encontrado contendo "$pesquisa".');
        } else {
          print(
            '✅ Foram encontrados ${personagensEncontrados.length} resultados:\n',
          );

          for (var personagem in personagensEncontrados) {
            personagem.exibirDetalhes();
          }
        }
      } catch (e) {
        print('⚠️ Falha ao carregar os dados: $e');
      }
    }
  }
}
