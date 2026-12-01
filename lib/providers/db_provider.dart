import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:qr_scan/models/scan_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DbProvider {
  static Database? _database;
  static final DbProvider db =  DbProvider._();

  DbProvider._();

  Future<Database> get database async{
    if(_database == null){
      return _database = await initDB();
    }
    _database = await initDB();

    return _database!;
  }

  Future<Database> initDB() async{

     // obtener el path
     Directory documentsDirectory = await getApplicationDocumentsDirectory();
     final path = join(documentsDirectory.path,'Scan.db');
     print(path);
     //creacion de base de datos
     return await openDatabase(
     path,
     version: 1,
     onOpen: (db) {
      
     },
     onCreate: (Database db, int version) async{
       await db.execute('''
       CREATE TABLE Scans(
       id INTEGER PRIMARY KEY,
     tipus TEXT,
       valor TEXT
       )
       ''');
     }
     );

   
  }
  Future<int> insertRawScan(ScanModel nouScan) async{
        final id = nouScan.id;
        final tipus = nouScan.tipus;
        final valor = nouScan.valor;

        final db = await database;
        final res = await db.rawInsert('''
        INSERT INTO Scans(id,tipus,valor)
        VALUES ($id, $tipus, $valor)
        ''');

        return res;
      }


  Future<int> insertScan(ScanModel nouScan) async{
    final db = await database;
    final res = await db.insert('Scans', nouScan.toMap());
    return res;
  }

  Future<List<ScanModel>> getAllScans() async{
    final db = await database;
    final res = await db.query('Scans');
    return res.isNotEmpty ? res.map((e) => ScanModel.fromMap(e)).toList() : [];
  }

  Future<ScanModel?> getScanByID(int id) async{
    final db = await database;
    final res = await db.query('Scans',where: 'id = ?',whereArgs: [id]);

    if(res.isNotEmpty){
      return ScanModel.fromMap(res.first);
    } else return null;
  }

  Future<List<ScanModel>> getScanByTipus(String tipus) async {
    final db = await database;
    final res = await db.query('Scans', where: 'tipus = ?', whereArgs: [tipus]);

    return await res.isNotEmpty
        ? res.map((e) => ScanModel.fromMap(e)).toList()
        : [];
  }

  Future<int> updateScan(ScanModel nouScan) async {

    final db = await database;
    final res = await db.update('Scans', nouScan.toMap(),where: 'id = ?', whereArgs: [nouScan.id]);

    return res;
  }

  Future<int> deleteAllScans() async {
    final db = await database;
    final res = await db.rawDelete('''
    DELETE FROM Scans
    ''');

    return res;
  }

  Future<int> deleteScans(int id) async {
    final db = await database;
    final res = await db.rawDelete('''
    DELETE FROM Scans WHERE ID = $id
    ''');

    return res;
  }

}