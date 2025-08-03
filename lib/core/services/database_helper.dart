import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

import '../../feature/home/data/model/product_model.dart';
import '../../feature/home/presentation/manger/product_cubit.dart';


class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('products.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final Directory documentsDirectory = await getApplicationDocumentsDirectory();
    final path = join(documentsDirectory.path, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const realType = 'REAL NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE products (
        id $idType,
        name $textType,
        price $realType,
        image $textType,
        description $textType, -- Added description column
        quantity $intType,
        isFavorite INTEGER NOT NULL
      )
    ''');

    // Insert initial products here
    if (ProductCubit.initialProducts != null) {
      for (var product in ProductCubit.initialProducts) {
        await db.insert('products', {
          'name': product.name,
          'price': product.price,
          'image': product.image,
          'description': product.description, // Insert description
          'quantity': product.quantity,
          'isFavorite': product.isFavorite ? 1 : 0,
        });
      }
    }
  }

  Future<List<Map<String, dynamic>>> getProducts() async {
    final db = await instance.database;
    return await db.query('products');
  }

  Future<int> updateProduct(Product product) async {
    final db = await instance.database;
    return await db.update(
      'products',
      {
        'name': product.name,
        'price': product.price,
        'image': product.image,
        'description': product.description, // Update description
        'quantity': product.quantity,
        'isFavorite': product.isFavorite ? 1 : 0,
      },
      where: 'name = ?',
      whereArgs: [product.name],
    );
  }

// Add other CRUD methods as needed
}