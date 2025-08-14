# RODAR MONGO NO DOCKER

from pymongo import MongoClient

def resetar_colecoes(db):
  db.drop_collection("album")
  db.drop_collection("musica")
  db.create_collection("album")
  db.create_collection("musica")



cliente = MongoClient('mongodb://localhost:27017/')
db = cliente['banco']

db.create_collection("album")
db.create_collection("musica")



# REFERENCIA DOCUMENTO -> DOCUMENTO

db.album.insert_many([
  {"_id": 1, "nome": "A tábua de esmeralda"},
  {"_id": 2, "nome": "Thriller"},
  {"_id": 3, "nome": "Fine Line"}
])

db.musica.insert_many([
  {"_id": 10, "numero": 6, "nome": "Billie Jean", "album_id": 2},
  {"_id": 11, "numero": 3, "nome": "Beat It", "album_id": 2},
  {"_id": 12, "numero": 1, "nome": "Os alquimistas estao chegando", "album_id": 1},
  {"_id": 13, "numero": 4, "nome": "Menina mulher da pele preta", "album_id": 1},
  {"_id": 14, "numero": 1, "nome": "Golden", "album_id": 3},
  {"_id": 15, "numero": 4, "nome": "Lights up", "album_id": 3}
])

print("QUERY REFERENCIA PARA UM DOCUMENTO NO DOCUMENTO")

for musica in db.musica.find({"album_id": 2}):
  print(musica)

print("\n")



# DOCUMENTO EMBUTINDO 1 DOCUMENTO

resetar_colecoes(db)


db.musica.insert_many([
  {"_id": 10, "numero": 6, "nome": "Billie Jean", "album": 
   {"nome": "Thriller"}
  },

  {"_id": 11, "numero": 3, "nome": "Beat It", "album": 
   {"nome": "Thriller"}
  },

  {"_id": 12, "numero": 1, "nome": "Os alquimistas estao chegando", "album": 
   {"nome": "A tábua de esmeralda"}
  },

  {"_id": 13, "numero": 4, "nome": "Menina mulher da pele preta", "album": 
    {"nome": "A tábua de esmeralda"}
  },

  {"_id": 14, "numero": 1, "nome": "Golden", "album": 
    {"nome": "Fine Line"}
  },

  {"_id": 15, "numero": 4, "nome": "Lights up", "album": 
   {"nome": "Fine Line"}
  }
])

print("QUERY DOCUMENTO EMBUTINDO 1 DOCUMENTO")
for item in db.musica.find({"album": {"nome": "Thriller"}}):
  print(item)

print("\n")




# DOCUMENTO ARRAY DE REFERENCIAS
resetar_colecoes(db)

db.musica.insert_many([
  {"_id": 10, "numero": 6, "nome": "Billie Jean"},
  {"_id": 11, "numero": 3, "nome": "Beat It"},
  {"_id": 12, "numero": 1, "nome": "Os alquimistas estao chegando"},
  {"_id": 13, "numero": 4, "nome": "Menina mulher da pele preta"},
  {"_id": 14, "numero": 1, "nome": "Golden"},
  {"_id": 15, "numero": 4, "nome": "Lights up"}
])

db.album.insert_many([
  {"_id": 1, "nome": "A tábua de esmeralda", "musicas": [12, 13]},
  {"_id": 2, "nome": "Thriller", "musicas": [10, 11]},
  {"_id": 3, "nome": "Fine Line", "musicas": [14, 15]}
])

album = db.album.find_one({"nome": "Thriller"})

print("QUERY DOCUMENTO ARRAY DE REFERENCIAS")
for i in album['musicas']:
  print(db.musica.find_one({"_id": i}))

print("\n")




# DOCUMENTO EMBUTINDO MAIS DE 1 DOCUMENTO
resetar_colecoes(db)

db.album.insert_many([
  {"_id": 1, "nome": "A tábua de esmeralda", "musicas": [
    {"_id": 12, "numero": 1, "nome": "Os alquimistas estao chegando"},
    {"_id": 13, "numero": 4, "nome": "Menina mulher da pele preta"},
  ]},
  {"_id": 2, "nome": "Thriller", "musicas": [
    {"_id": 10, "numero": 6, "nome": "Billie Jean"},
    {"_id": 11, "numero": 3, "nome": "Beat It"},
  ]},
  {"_id": 3, "nome": "Fine Line", "musicas": [
    {"_id": 14, "numero": 1, "nome": "Golden"},
    {"_id": 15, "numero": 4, "nome": "Lights up"}
  ]}
])

album = db.album.find_one({"nome": "Thriller"})

print("QUERY DOCUMENTO EMBUTINDO MAIS DE 1 DOCUMENTO")
for musica in album['musicas']:
  print(musica)



cliente.drop_database('banco')
cliente.close()