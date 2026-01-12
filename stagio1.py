import pandas as pd
from sqlalchemy import create_engine

# 1. Extração do CSV gerado
df = pd.read_csv("/tmp/clientes.csv")

# 2. Tratamento de dados
# Remover duplicados
df = df.drop_duplicates(subset=["cpf_cnpj"])

# Corrigir encoding
df["nome"] = df["nome"].str.normalize("NFKD").str.encode("ascii", errors="ignore").str.decode("utf-8")

# Normalizar consumo (litros -> m³)
df["consumo_m3"] = df["consumo_m3"].apply(lambda x: round(x/1000, 2) if x > 5000 else x)

# 3. Conexão com Azure SQL
engine = create_engine("mssql+pyodbc://usuario:senha@servidor/database?driver=ODBC+Driver+17+for+SQL+Server")

# 4. Carga no destino
df.to_sql("clientes", con=engine, if_exists="append", index=False)

print("Migração concluída com sucesso!")