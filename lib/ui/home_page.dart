import 'dart:io';
import 'package:flutter/material.dart';
import '../helpers/contact_helper.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  ContactHelper helper = ContactHelper();

  // variável responsável por armazenar a lista de contatos carregados do banco de dados
  List<Contact> contacts = [];

  @override
  void initState() {
    super.initState();
    // Inserindo um contato de teste apenas para visualização inicial, caso a lista esteja vazia
    _getAllContacts();
  }

  // função responsável por buscar todos os contatos no banco e atualizar o estado da tela
  void _getAllContacts() {
    helper.getAllContacts().then((list) {
      setState(() {
        contacts = list.cast<Contact>();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE0E0E0), // Fundo acinzentado clássico
      appBar: AppBar(
        title: const Text(
          "Contatos",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            // Sombra dura no texto para reforçar o estilo retro/pixel art
            shadows: [
              Shadow(
                color: Colors.black,
                offset: Offset(2, 2),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.green[700],
        centerTitle: true,
        // Borda inferior da AppBar, simulando a linha de pixel
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4.0),
          child: Container(
            color: Colors.black,
            height: 4.0,
          ),
        ),
      ),
      // botão flutuante para adicionar novos contatos, estilizado de forma quadrada
      floatingActionButton: Container(
        decoration: BoxDecoration(
          color: Colors.green[700],
          // Borda grossa preta característica do Pixel Art
          border: Border.all(color: Colors.black, width: 3),
          // Sombra sólida, sem blur
          boxShadow: const [
            BoxShadow(
              color: Colors.black,
              offset: Offset(4, 4),
            ),
          ],
        ),
        child: IconButton(
          icon: const Icon(Icons.add, color: Colors.white, size: 30),
          onPressed: () {
            // TODO: Ação para adicionar contato
          },
        ),
      ),
      // construção da lista de contatos na tela principal
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          return _contactCard(context, index);
        },
      ),
    );
  }

  // função responsável por construir visualmente o cartão de cada contato na lista
  Widget _contactCard(BuildContext context, int index) {
    return GestureDetector(
      onTap: () {
        // TODO: Ação de clique no cartão para exibir opções
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16.0),
        padding: const EdgeInsets.all(8.0),
        decoration: BoxDecoration(
          color: Colors.white,
          // Borda grossa
          border: Border.all(color: Colors.black, width: 3.0),
          // Sombra sólida sem desfoque (blur) simulando 8-bit/3D duro
          boxShadow: const [
            BoxShadow(
              color: Colors.black,
              offset: Offset(6, 6),
            )
          ],
        ),
        child: Row(
          children: [
            // Container para a imagem do contato
            Container(
              width: 80.0,
              height: 80.0,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                border: Border.all(color: Colors.black, width: 3.0),
                image: contacts[index].img != null && contacts[index].img!.isNotEmpty
                    ? DecorationImage(
                        image: FileImage(File(contacts[index].img!)),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              // Mostra ícone se não houver imagem
              child: contacts[index].img == null || contacts[index].img!.isEmpty
                  ? const Icon(Icons.person, size: 50, color: Colors.black)
                  : null,
            ),
            const SizedBox(width: 16.0),
            // Coluna com os dados do contato
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contacts[index].name ?? "Sem Nome",
                    style: const TextStyle(
                      fontSize: 26.0,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    contacts[index].email ?? "Sem e-mail",
                    style: const TextStyle(
                      fontSize: 18.0,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    contacts[index].phone ?? "Sem telefone",
                    style: const TextStyle(
                      fontSize: 18.0,
                      color: Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}