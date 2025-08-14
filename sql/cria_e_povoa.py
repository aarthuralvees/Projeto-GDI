import sqlite3

conn = sqlite3.connect('dobe.db')
cursor = conn.cursor()

cria = open('criacao_tabelas.sql', 'r', encoding="utf-8")
povoa = open('povoa.sql', 'r', encoding="utf-8")

cursor.executescript(cria.read())
cursor.executescript(povoa.read())
conn.commit()

cria.close()
povoa.close()

conn.close()
