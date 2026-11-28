# Análise de Acidentes de Trânsito em Pernambuco

## Projeto Acadêmico — Banco de Dados | 2026

### Sobre o projeto

Este projeto tem como objetivo integrar e analisar dados de acidentes de trânsito em Pernambuco, utilizando informações provenientes de duas fontes: a Polícia Rodoviária Federal (PRF) e a Companhia de Trânsito e Transporte Urbano do Recife (CTTU).

A proposta consiste em organizar, estruturar e relacionar essas informações em um banco de dados relacional, permitindo realizar consultas SQL e análises sobre os acidentes registrados.

### Objetivos

- Integrar dados provenientes da PRF e da CTTU.
- Organizar informações em um banco de dados relacional.
- Identificar os horários com maior número de registros.
- Analisar as classificações dos acidentes.
- Identificar as categorias de participantes envolvidas.
- Analisar as localidades com maior número de registros.
- Analisar as condições climáticas disponíveis.

### Fontes de dados

**PRF — Polícia Rodoviária Federal**
- Abrangência: Pernambuco.
- Período utilizado: janeiro a setembro de 2026.
- Registros selecionados: 2.410 acidentes.

**CTTU — Companhia de Trânsito e Transporte Urbano do Recife**
- Abrangência: Recife, Pernambuco.
- Período utilizado: 2024 a 2025.
- Registros selecionados: 4.929 acidentes finalizados.

**Total integrado: 7.339 registros de acidentes.**

### Tecnologias e ferramentas

- SQL
- SQLite
- LETOS
- Modelagem de banco de dados relacional

### Estrutura do banco de dados

O banco de dados foi organizado em sete tabelas principais:

1. FONTE_DE_DADOS
2. LOCALIDADE
3. CLASSIFICACAO_DO_ACIDENTE
4. CONDICAO_CLIMATICA
5. CATEGORIA_DE_PARTICIPANTE
6. ACIDENTE
7. ENVOLVIMENTO

### Consultas e análises

Foram desenvolvidas consultas SQL utilizando comandos como SELECT, COUNT, GROUP BY e ORDER BY para responder às perguntas de análise do projeto.

As consultas abordam:
- Horários com maior número de acidentes.
- Classificações dos acidentes.
- Categorias de participantes.
- Municípios e bairros com maior número de registros.
- Condições climáticas registradas na base da PRF.

**Observação:** os dados de condições climáticas não estão preenchidos na base da CTTU. Por esse motivo, a análise climática considera somente os registros da PRF.

### Integrantes

- José Níllwerton dos Santos da Silva
- João Gabriel Ribeiro Menezes
- Péricles Tavares de Gois
- José Vitor Alves de Oliveira
- Natanael Siqueira Maciel

### Professor

Pedro Paz

### Instituição

Projeto acadêmico desenvolvido na disciplina de Banco de Dados — 2026.
