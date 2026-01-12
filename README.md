# Saneabem
Migração empresa Saneamento Básico

1. Contexto e Legado
- Sistema de origem: ERP local em PostgreSQL 9.6, com estrutura monolítica e tabelas pouco normalizadas.
- Tipo de dado migrado: Cadastros de clientes residenciais e comerciais, incluindo consumo histórico, contratos e dados de cobrança.
- Problemas encontrados:
- Campos nulos indevidos em CPF/CNPJ e endereço.
- Encoding quebrado em nomes com acentuação (UTF-8 vs Latin1).
- Dados duplicados por múltiplos cadastros manuais sem chave única.
- Inconsistência de unidades (ex: consumo em litros vs m³).
2.  Estratégia de Mapeamento (De/Para)

- Engenharia reversa: Utilizada para entender tabelas legadas sem documentação. Ferramentas como DBeaver e ERD foram usadas para mapear relações.
- Mapeamento De/Para: Criado em planilha colaborativa com colunas:
- campo_origem, tipo_origem, campo_destino, tipo_destino, transformação, observações.
- Validação: Revisões semanais com equipe de negócio e TI. Scripts de comparação entre origem/destino foram usados para validar amostragem.


3. Solução de ETL
- Ferramentas utilizadas:
- SQL Server Integration Services (SSIS) para carga principal.
- Python (pandas + sqlalchemy) para tratamento de dados e logs.
reexecução.
- Fluxo de carga:
- Extração do PostgreSQL via dump segmentado.
- Transformações: limpeza, deduplicação, normalização de unidades.
- Carga incremental no Azure SQL Database.
- Automação: Scripts versionados no GitHub com controle de versão e logs em JSON. Reexecuções possíveis via parâmetros de data.

4. Validação e Integridade
- Validações realizadas:
- Contagem total de registros por tipo e status.
- Amostragem aleatória de 5% validada manualmente.
- Checksums de campos críticos (CPF, consumo, endereço).
- Tratamento de inconsistências:
- Registros com erro foram isolados em tabela clientes_erros.
- Relatórios em JasperReports mostravam evolução da carga e alertas.
- Dashboards com KPIs: % concluído, tempo restante, alertas.



 Parte 4 – Power BI (Acompanhamento)
No Power BI, conectamos ao Azure SQL Database e criamos:
- Dashboard de integridade:
- Pie chart: % OK, % faltando, % corrompidos.
- Dashboard de evolução:
- Bar chart: registros migrados por dia.
- KPIs:
- Tempo restante (estimado).
- % concluído.
- Alertas de erro.


Fluxo resumido
- SQL → exporta dados do legado e cria tabela destino.
- Python → limpa, transforma e carrega no banco da nuvem.
- Power BI → conecta ao banco e gera dashboards de acompanhamento.

