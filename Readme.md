# Análise de Vendas B2B Farmacêutico – Cimed (Linha Super) 💊📊

Um projeto completo de modelagem de dados e Business Intelligence focado na análise de vendas B2B (Business-to-Business) de produtos farmacêuticos, inspirado na linha "Super" da Cimed. O objetivo deste projeto foi estruturar um banco de dados relacional do zero e desenvolver um dashboard interativo para extração de insights comerciais e logísticos.

## 🚀 O Projeto
Este repositório documenta todo o ciclo de vida dos dados, desde a concepção da regra de negócio até a visualização final. O foco principal foi analisar o volume de itens comprados por diferentes farmácias e o faturamento real gerado por categoria de produto (SKU).

### 🛠️ Tecnologias e Ferramentas Utilizadas
* **MySQL & MySQL Workbench:** Criação do banco de dados relacional e consultas (Queries).
* **Power BI:** Conexão de dados, modelagem (Star Schema/Snowflake) e criação de dashboards.
* **Power Query:** Tratamento de dados (ETL) e conversão de tipagem.
* **DAX:** Criação de medidas calculadas para indicadores financeiros.

---

## 🗄️ Modelagem de Dados
Para garantir a integridade das transações B2B, o banco de dados foi projetado passando por todas as fases da modelagem:

### 1. Modelo Conceitual
O levantamento inicial das entidades e seus relacionamentos (Farmácia, Cidade, Produto, Variação, Venda e Item Venda).

![MODELO_CONCEITUAL](./img/modelo%20conceitual.png)
### 2. Modelo Lógico
A estruturação das chaves primárias (PK) e chaves estrangeiras (FK), definindo a cardinalidade do negócio.
![MODELO_LOGICO](./img/modelagem%20logica.png)

### 3. Modelo Físico (Script SQL)
O código DDL e DML pronto para execução. O script completo de criação (`CREATE`) e inserção de dados (`INSERT`) está disponível no link abaixo.
[MOEDLO_FISICO](./Script.sql)

---

## 📈 Dashboard e Resultados (Power BI)
Os dados foram exportados e tratados no Power BI, contornando desafios reais de ETL (como o tratamento do padrão americano de decimais em arquivos CSV para o padrão brasileiro). 

Foi criada uma medida **DAX** interativa para calcular o faturamento real com base no histórico de transações:

```dax
Faturamento = SUMX('item_venda', 'item_venda'[quantidade] * 'item_venda'[valor_unitario])
```

### Visão Comercial e Logística
Abaixo, os resultados extraídos após o tratamento e cruzamento dos dados:

**Visão 1: Análise de Volume e Distribuição**
![grafico de volume](./img/powerbi.png)

**Visão 2: Análise de Faturamento por Produto**
![FOTO](./img/powerbi_faturamento.png)

---

## 💡 Principais Aprendizados
* Estruturação de dados normalizados visando evitar anomalias de inserção.
* Exportação e importação de bases de dados mantendo os relacionamentos originais.
* Tratamento de tipagem de dados financeiros no Power Query Editor.
* Utilização de funções iteradoras em DAX (`SUMX`) para cálculos precisos linha a linha.

---
*Projeto desenvolvido para fins de estudo e portfólio.*
