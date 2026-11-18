
require 'sqlite3'
require 'fileutils'
require_relative '../config'

FileUtils.mkdir_p(File.dirname(DB_PATH))
db = SQLite3::Database.new(DB_PATH)
db.execute('PRAGMA foreign_keys = ON')


db.transaction do
  db.execute('DROP TABLE IF EXISTS todos')
  db.execute('DROP TABLE IF EXISTS categories')

  db.execute('CREATE TABLE categories (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                name TEXT NOT NULL)')

  db.execute('CREATE TABLE todos (
                id INTEGER PRIMARY KEY AUTOINCREMENT,
                title TEXT NOT NULL,
                description TEXT,
                finished INTEGER NOT NULL DEFAULT 0 CHECK (finished IN (0, 1)),
                cat_id INTEGER NOT NULL,
                FOREIGN KEY (cat_id) REFERENCES categories(id))')

  db.execute('INSERT INTO categories (name) VALUES (?)', ['Skola'])
  db.execute('INSERT INTO categories (name) VALUES (?)', ['Hemma'])
  db.execute('INSERT INTO categories (name) VALUES (?)', ['Fritid'])

  db.execute('INSERT INTO todos (title, description, finished, cat_id)
              VALUES (?, ?, ?, ?)',
             ['Gör klart matteuppgifterna', 'Räkna uppgifterna inför nästa lektion.', 0, 1])

  db.execute('INSERT INTO todos (title, description, finished, cat_id)
              VALUES (?, ?, ?, ?)',
             ['Städa rummet', 'Dammsug och plocka undan på skrivbordet.', 0, 2])

  db.execute('INSERT INTO todos (title, description, finished, cat_id)
              VALUES (?, ?, ?, ?)',
             ['Träna', 'Ta en promenad eller gå till gymmet.', 1, 3])
end

db.close
puts 'Databasen har fyllts med kategorier och exempeluppgifter.'