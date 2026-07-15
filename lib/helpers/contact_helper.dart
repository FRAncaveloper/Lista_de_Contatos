import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

final String contactTable = "contact";
final String idColumn = "id";
final String nameColumn = "name";
final String emailColumn = "email";
final String phoneColumn = "phone";
final String imgColumn = "img";

class ContactHelper {
  // classe que gerencia o banco de dados SQLite no Flutter
  static final ContactHelper _instance = ContactHelper.internal();

  factory ContactHelper() => _instance;

  ContactHelper.internal();

  ContactHelper.empty();

  Database? _db;

  Future<Database> get db async {
    if (_db != null) {
      return _db!;
    }

    _db = await initDb();
    return _db!;
  }

  // função é responsável por criar e abrir o banco de dados SQLite.
  Future<Database> initDb() async {
    final databasesPath = await getDatabasesPath();
    final path = join(databasesPath, "contactsnew.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: (Database db, int version) async {
        await db.execute(
          "CREATE TABLE $contactTable("
          "$idColumn INTEGER PRIMARY KEY, "
          "$nameColumn TEXT, "
          "$emailColumn TEXT, "
          "$phoneColumn TEXT, "
          "$imgColumn  TEXT)",
        );
      },
    );
  }

  //função é responsável por salvar um contato no banco de dados. Ela recebe um objeto Contact, insere seus dados na tabela de contatos e retorna o contato com o ID gerado pelo banco de dados.
  saveContact(Contact contact) async {
    Database dbContact = await db;
    contact.id = await dbContact.insert(contactTable, contact.toMap());
    return contact;
  }

  //função é responsável por buscar um único contato no banco de dados através do seu ID.
  getContact(int id) async {
    Database dbContact = await db;
    List<Map> maps = await dbContact.query(
      contactTable,
      columns: [idColumn, nameColumn, emailColumn, phoneColumn, imgColumn],
      where: "$idColumn = ?",
      whereArgs: [id],
    );
    if (maps.isNotEmpty) {
      return Contact.fromMap(maps.first);
    } else {
      return null;
    }
  }

  // função é responsável por buscar todos os contatos no banco de dados. Ela retorna uma lista de objetos Contact representando todos os contatos armazenados na tabela de contatos.
  getAllContacts() async {
    Database dbContact = await db;
    List listMap = await dbContact.rawQuery("SELECT * FROM $contactTable");
    List<Contact> listContact = [];
    for (Map m in listMap) {
      listContact.add(Contact.fromMap(m));
    }
    return listContact;
  }

  // função é responsável por buscar todos os contatos no banco de dados. Ela retorna uma lista de objetos Contact representando todos os contatos armazenados na tabela de contatos.
  deleteContact(int id) async {
    Database dbContact = await db;
    return await dbContact.delete(
      contactTable,
      where: "$idColumn = ?",
      whereArgs: [id],
    );
  }

  // função é responsável por atualizar os dados de um contato existente no banco de dados. Ela recebe um objeto Contact, atualiza seus dados na tabela de contatos com base no ID do contato e retorna o número de linhas afetadas pela atualização.
  updateContact(Contact contact) async {
    Database dbContact = await db;
    return await dbContact.update(
      contactTable,
      contact.toMap(),
      where: "$idColumn = ?",
      whereArgs: [contact.id],
    );
  }

  // função é responsável por obter o número total de contatos armazenados no banco de dados. Ela retorna um valor inteiro representando a contagem de contatos na tabela de contatos.
  Future<int> getNumber() async {
    Database dbContact = await db;
    return Sqflite.firstIntValue(
          await dbContact.rawQuery("SELECT COUNT(*) FROM $contactTable"),
        ) ??
        0;
  }

  // função é responsável por fechar a conexão com o banco de dados SQLite. Ela obtém a instância do banco de dados e chama o método close() para liberar os recursos associados à conexão.
  close() async {
    Database dbContact = await db;
    dbContact.close();
  }
}

class Contact {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? img;

  Contact();

  Contact.fromMap(Map map) {
    id = map[idColumn];
    name = map[nameColumn];
    email = map[emailColumn];
    phone = map[phoneColumn];
    img = map[imgColumn];
  }

  Map<String, Object?> toMap() {
    Map<String, Object?> map = {
      nameColumn: name,
      emailColumn: email,
      phoneColumn: phone,
      imgColumn: img,
    };
    if (id != null) {
      map[idColumn] = id;
    }
    return map;
  }

  @override
  String toString() {
    return "Contact(id: $id, name: $name, email: $email, phone: $phone, img: $img)";
  }
}
