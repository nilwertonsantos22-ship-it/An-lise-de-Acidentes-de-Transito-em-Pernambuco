# Análise de Acidentes de Trânsito em Pernambuco

## Projeto acadêmico — Banco de Dados

**Tema:** Integração e análise de dados de acidentes de trânsito em Pernambuco.

**Instituição:** AESA CESA  
**Professor:** Pedro Paz  
**Ano:** 2026

---

## 1. Sobre o projeto

Este projeto tem como objetivo integrar e analisar dados de acidentes de trânsito em Pernambuco, utilizando informações provenientes de duas fontes: Polícia Rodoviária Federal (PRF) e Autarquia de Trânsito e Transporte Urbano do Recife (CTTU).

A proposta é organizar os dados em um banco de dados relacional, permitindo consultas e análises sobre a ocorrência de acidentes, localidades, classificações, condições climáticas e categorias de participantes.

## 2. Objetivos

- Integrar dados de diferentes fontes públicas.
- Estruturar as informações em um banco de dados relacional.
- Identificar padrões e características dos acidentes.
- Realizar consultas SQL para obter informações relevantes.
- Disponibilizar uma base organizada para análise dos acidentes de trânsito.

## 3. Fontes de dados

O projeto utiliza duas bases de dados:

- **PRF:** registros de acidentes em Pernambuco, referentes ao período de janeiro a setembro de 2026.
- **CTTU:** registros de acidentes no município do Recife, referentes aos anos de 2024 e 2025.

**Data de obtenção dos arquivos:** 09/11/2026.

## 4. Estrutura do banco de dados

O banco de dados foi organizado em sete tabelas principais:

1. `FONTE_DE_DADOS`
2. `LOCALIDADE`
3. `CLASSIFICACAO_DO_ACIDENTE`
4. `CONDICAO_CLIMATICA`
5. `CATEGORIA_DE_PARTICIPANTE`
6. `ACIDENTE`
7. `ENVOLVIMENTO`

A estrutura utiliza chaves primárias e estrangeiras para organizar os registros e estabelecer os relacionamentos entre as tabelas.

## 5. Quantidade de registros

| Tabela | Quantidade |
|---|---:|
| ACIDENTE | 7.339 |
| ENVOLVIMENTO | 6.689 |
| LOCALIDADE | 2.735 |
| CLASSIFICACAO_DO_ACIDENTE | 6 |
| CONDICAO_CLIMATICA | 8 |
| CATEGORIA_DE_PARTICIPANTE | 9 |
| FONTE_DE_DADOS | 2 |

## 6. Tecnologias e ferramentas utilizadas

- SQLite
- SQL
- LETOS
- GitHub
- BRModelo

## 7. Análises realizadas

Foram desenvolvidas consultas SQL para investigar informações presentes nas bases integradas, incluindo:

- Quantidade de acidentes registrados.
- Distribuição dos acidentes por fonte de dados.
- Horários com maior ocorrência de acidentes.
- Classificações dos acidentes.
- Condições climáticas registradas.
- Categorias de participantes envolvidos.

### Destaques das análises

- **CTTU:** maior quantidade de acidentes às 08h, com 580 registros.
- **PRF:** maior quantidade de acidentes às 18h, com 189 registros.
- **PRF:** a condição climática mais frequente foi céu claro, com 1.617 registros.

**Observação:** a informação de condição climática está disponível para análise na base da PRF. A base da CTTU não possui esse campo preenchido para a análise integrada.

## 8. Integrantes

- José Níllwerton dos Santos da Silva
- João Gabriel Ribeiro Menezes
- Péricles Tavares de Gois
- José Vitor Alves de Oliveira
- Natanael Siqueira Maciel

## 9. Orientação

**Professor:** Pedro Paz

**Instituição:** AESA CESA — Projeto acadêmico desenvolvido na disciplina de Banco de Dados | 2026.
