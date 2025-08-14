import sqlite3
from tabulate import tabulate

conn = sqlite3.connect('dobe.db')
cursor = conn.cursor()

def query(sql):
    cursor.execute(sql)
    colunas = [desc[0] for desc in cursor.description]
    dados = cursor.fetchall()
    return colunas, dados

def tabula(colunas, dados):
    return tabulate(dados, headers=colunas)


cmd = """
SELECT U.USER
FROM USUARIO U
WHERE (U.CEP, U.LOGRADOURO) IN (
    SELECT O.CEP, O.LOGRADOURO
    FROM USUARIO O
);
"""
print(tabula(*query(cmd)))



conn.close()
