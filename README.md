
# Projeto de Banco de Dados — Análise de Acidentes de Trânsito em Pernambuco

**Disciplina:** Banco de Dados I  
**Professor:** Esp. Pedro Paz  
**Instituição:** AESA / CESA — Arcoverde  
**Curso:** Tecnologia em Análise e Desenvolvimento de Sistemas  
**Ano:** 2026

## 1. Tema e objetivo

O projeto integra e organiza registros de acidentes de trânsito de duas fontes: PRF (rodovias federais em Pernambuco) e CTTU (vias urbanas do Recife). O banco permite consultas sobre localização, data, horário, classificação, clima disponível e categorias de participantes.

## 2. Escolha do subtema

Durante a definição do projeto, foram considerados três possíveis subtemas:

1. **Acidentes de trânsito**;
2. **Transporte público**;
3. **Mobilidade urbana e congestionamentos**.

**Subtema escolhido:** acidentes de trânsito em Pernambuco.

A escolha permite analisar registros de contextos rodoviários e urbanos, utilizando as bases da PRF e da CTTU e preservando as diferenças de abrangência e classificação entre as fontes.

## 3. Fontes e obtenção dos dados

| Fonte | Período utilizado | Base original | Registros utilizados |
|---|---|---:|---:|
| PRF — Pernambuco | 01/01/2026 a 30/09/2026 | 54.895 registros nacionais | 2.410 |
| CTTU — Recife | 01/01/2024 a 31/12/2025 | 5.315 | 4.929 finalizados |
| **Total** | | | **7.339** |

Os arquivos foram obtidos por download direto, em formato CSV. Os links das páginas de origem foram localizados por meio de pesquisa no Google. As duas bases foram baixadas em **09/11/2026**.

**Links das fontes consultadas:**

- **PRF — Dados Abertos / Acidentes de Trânsito:** https://www.gov.br/prf/pt-br/acesso-a-informacao/dados-abertos/dados-abertos-da-prf
- **CTTU — Acidentes de Trânsito com e sem vítimas:** https://dados.recife.pe.gov.br/dataset/acidentes-de-transito-com-e-sem-vitimas

**Observação sobre o período da CTTU:** a página pública consultada identifica o conjunto de dados como 2015 a 2024, enquanto o período utilizado no projeto está registrado como 2024 e 2025. Essa diferença deve ser considerada ao interpretar a origem do arquivo de 2025 e, se necessário, complementada com o endereço específico do recurso baixado.

## 4. Análise preliminar e problemas encontrados

- PRF representa rodovias federais em Pernambuco; CTTU representa vias urbanas do Recife.
- Os campos geográficos diferem: PRF possui município, rodovia e quilômetro; CTTU possui bairro e via/endereço.
- As classificações das fontes foram preservadas, sem presumir equivalência automática.
- A condição climática da CTTU estava vazia; os registros foram mantidos com clima `NULL`.
- Não havia detalhe de categorias de participantes para a PRF; não foram criados envolvimentos fictícios.
- Durante a importação, campos climáticos vazios precisaram ser tratados como `NULL` para respeitar chaves estrangeiras.
- Foram realizadas verificações de integridade referencial, duplicidade e campos inválidos.

Validações informadas: 2.410 acidentes PRF, 4.929 CTTU, total 7.339; `PRAGMA foreign_key_check` sem resultados; sem duplicidades de acidente; sem localidade/classificação ausente; sem quantidades inválidas em `ENVOLVIMENTO`.

## 5. Dicionário de dados

O dicionário apresenta as sete tabelas definitivas implementadas no LETOS, com seus campos, tipos de dados e chaves, conforme a estrutura conferida para o projeto.

| Tabela | Coluna | Tipo de dado | Chave / descrição |
|---|---|---|---|
| `ACIDENTE` | `id_acidente` | INTEGER | PK — identificador do acidente |
| `ACIDENTE` | `id_origem` | VARCHAR(50) | Identificador de origem |
| `ACIDENTE` | `id_fonte` | INTEGER | FK — referência à fonte de dados |
| `ACIDENTE` | `id_localidade` | INTEGER | FK — referência à localidade |
| `ACIDENTE` | `id_classificacao` | INTEGER | FK — referência à classificação |
| `ACIDENTE` | `id_clima` | INTEGER | FK — referência à condição climática |
| `ACIDENTE` | `data_acidente` | TEXT | Data da ocorrência |
| `ACIDENTE` | `hora_acidente` | TEXT | Horário da ocorrência |
| `ACIDENTE` | `tipo_acidente` | VARCHAR(100) | Tipo do acidente |
| `ACIDENTE` | `causa_ou_natureza` | VARCHAR(255) | Causa ou natureza informada |
| `ACIDENTE` | `total_veiculos` | INTEGER | Quantidade total de veículos |
| `ACIDENTE` | `total_vitimas` | INTEGER | Quantidade total de vítimas |
| `ACIDENTE` | `quantidade_feridos` | INTEGER | Quantidade de feridos |
| `ACIDENTE` | `quantidade_mortos` | INTEGER | Quantidade de mortos |
| `CATEGORIA_DE_PARTICIPANTE` | `id_categoria` | INTEGER | PK — identificador da categoria |
| `CATEGORIA_DE_PARTICIPANTE` | `descricao_categoria` | VARCHAR(100) | Descrição da categoria |
| `CLASSIFICACAO_DO_ACIDENTE` | `id_classificacao` | INTEGER | PK — identificador da classificação |
| `CLASSIFICACAO_DO_ACIDENTE` | `descricao_classificacao` | VARCHAR(100) | Descrição da classificação |
| `CLASSIFICACAO_DO_ACIDENTE` | `id_fonte` | INTEGER | FK — referência à fonte de dados |
| `CONDICAO_CLIMATICA` | `id_clima` | INTEGER | PK — identificador da condição climática |
| `CONDICAO_CLIMATICA` | `descricao_clima` | VARCHAR(100) | Descrição da condição climática |
| `ENVOLVIMENTO` | `id_envolvimento` | INTEGER | PK — identificador do envolvimento |
| `ENVOLVIMENTO` | `id_acidente` | INTEGER | FK — referência ao acidente |
| `ENVOLVIMENTO` | `id_categoria` | INTEGER | FK — referência à categoria de participante |
| `ENVOLVIMENTO` | `quantidade` | INTEGER | Quantidade de participantes da categoria |
| `FONTE_DE_DADOS` | `id_fonte` | INTEGER | PK — identificador da fonte |
| `FONTE_DE_DADOS` | `nome_fonte` | VARCHAR(100) | Nome da fonte |
| `FONTE_DE_DADOS` | `sigla_fonte` | VARCHAR(10) | Sigla da fonte |
| `FONTE_DE_DADOS` | `abrangencia` | VARCHAR(100) | Abrangência geográfica da fonte |
| `LOCALIDADE` | `id_localidade` | INTEGER | PK — identificador da localidade |
| `LOCALIDADE` | `estado` | CHAR(2) | Unidade federativa |
| `LOCALIDADE` | `municipio` | VARCHAR(100) | Município |
| `LOCALIDADE` | `bairro` | VARCHAR(100) | Bairro |
| `LOCALIDADE` | `via_ou_rodovia` | VARCHAR(100) | Via urbana ou rodovia |
| `LOCALIDADE` | `quilometro` | NUMERIC(10,2) | Quilômetro, quando disponível |
| `LOCALIDADE` | `local_detalhado` | VARCHAR(255) | Detalhamento do local |

**Legenda:** PK = chave primária; FK = chave estrangeira.

As tabelas auxiliares `ACIDENTE_CTTU_TEMP` e `ENVOLVIMENTO_BACKUP` foram utilizadas durante o processo de ETL, mas não fazem parte das sete tabelas definitivas do banco.

## 6. Entidades

1. Fonte de Dados — origem do registro.
2. Localidade — local associado ao acidente.
3. Classificação do Acidente — classificação conforme a fonte.
4. Condição Climática — clima informado, quando disponível.
5. Categoria de Participante — tipo de participante.
6. Acidente — ocorrência registrada.
7. Envolvimento — associação entre acidente e categoria, com quantidade.

## 7. Perguntas que o banco deve responder

- Quais horários concentram mais acidentes em cada fonte?
- Quais classificações aparecem em cada fonte e em que quantidade?
- Quais municípios da PRF apresentam mais acidentes?
- Quais bairros do Recife aparecem com mais registros da CTTU?
- Quais condições climáticas foram registradas pela PRF?
- Quais categorias de participantes aparecem nos envolvimentos da CTTU?
- Como os registros se distribuem entre PRF e CTTU?

## 8. Fluxo do trabalho (storytelling)

1. Obtenção das bases de dados da PRF e da CTTU.
2. Preparação, tratamento e limpeza dos dados.
3. Integração e organização das informações nas tabelas.
4. Implementação das tabelas e dos relacionamentos no LETOS.
5. Elaboração e execução das consultas SQL.
6. Análise dos resultados obtidos.

## 9. Resultados já apurados

**Horários:** CTTU teve maior contagem às 08h (580); PRF às 18h (189). São contagens, não taxas de risco.

**Classificação dos acidentes:**

| Fonte | Classificação | Quantidade |
|---|---|---:|
| CTTU | Com Vítima | 4.338 |
| CTTU | Sem Vítima | 558 |
| CTTU | Vítima Fatal | 33 |
| PRF | Com Vítimas Feridas | 1.761 |
| PRF | Sem Vítimas | 387 |
| PRF | Com Vítimas Fatais | 262 |

**Participantes — CTTU:** Motocicleta 3.922; Automóvel 2.439; Ônibus 210; Pedestre 197; Viatura Policial 176; Caminhão 158; Bicicleta 127; Outros 46; Ciclomotor 15. Total contabilizado: 7.290 participantes, não acidentes.

**Locais — CTTU:** Boa Viagem 506; Imbiribeira 291; Santo Amaro 273; Afogados 182; Ibura 179.

**Locais — PRF:** Recife 501; Jaboatão dos Guararapes 204; Petrolina 198; Caruaru 171; Igarassu 106. Bairros e municípios são unidades geográficas diferentes.

**Clima — PRF:** Céu claro 1.617; Nublado 306; Chuva 209; Sol 158; Garoa 75; Ignorado 35; Nevoeiro/Neblina 6; Vento 4. Total 2.410. CTTU não tinha clima preenchido.

## 10. Divisão de responsabilidades dos integrantes

**Projeto:** Análise de Acidentes de Trânsito em Pernambuco

### 1. José Níllwerton dos Santos da Silva

- Organização e coordenação das atividades do projeto.
- Participação na definição dos requisitos do sistema.
- Organização e acompanhamento das etapas de desenvolvimento.
- Participação na integração das bases de dados e na elaboração da documentação.

### 2. João Gabriel Ribeiro Menezes

- Pesquisa e levantamento das fontes de dados utilizadas.
- Identificação e análise das informações disponibilizadas pela PRF e CTTU.
- Participação na seleção e organização dos dados relevantes.
- Apoio na documentação das fontes e dos procedimentos de coleta.

### 3. Péricles Tavares de Gois

- Participação na elaboração do modelo conceitual do banco de dados.
- Identificação das entidades, atributos e relacionamentos.
- Definição das cardinalidades e das chaves primárias e estrangeiras.
- Apoio na construção e validação do modelo lógico.

### 4. José Vitor Alves de Oliveira

- Participação na integração e preparação das bases de dados.
- Tratamento e organização dos registros para importação.
- Apoio na implementação das tabelas e relacionamentos no sistema LETOS.
- Verificação da integridade e consistência dos dados importados.

### 5. Natanael Siqueira Maciel

- Elaboração e execução de consultas SQL para análise dos dados.
- Levantamento de informações quantitativas sobre os acidentes.
- Organização dos resultados obtidos nas consultas.
- Participação na elaboração dos relatórios e da apresentação final.

## 11. Registro das reuniões

As reuniões da equipe foram realizadas nos seguintes dias de novembro de 2026, com o objetivo de organizar, acompanhar e revisar o desenvolvimento do projeto.

| Data | Participantes | Assuntos discutidos | Decisões e tarefas |
|---|---|---|---|
| 09/11/2026 | Integrantes do grupo | Discussão sobre a escolha do tema do projeto e avaliação das possibilidades de pesquisa. | Definição do tema relacionado à análise de acidentes de trânsito em Pernambuco, utilizando dados da PRF e da CTTU. |
| 16/11/2026 | Integrantes do grupo | Divisão das tarefas e discussão sobre a organização das tabelas e dos arquivos CSV. | Distribuição das responsabilidades e organização das bases de dados para a integração e estruturação do banco. |
| 26/11/2026 | Integrantes do grupo | Revisão final do projeto e conferência dos itens exigidos no checklist do professor. | Verificação dos materiais e das etapas concluídas antes da entrega. |

## 12. Uso de IA

Ferramentas de IA foram utilizadas como apoio para esclarecer conceitos, auxiliar na organização de consultas SQL, revisar textos e preparar a apresentação. O grupo deve revisar e validar todo conteúdo e código antes da entrega.

**Link público da conversa/registro:** https://chatgpt.com/share/6b0a04fc-afe0-83ea-a45f-37223a2c5b47

## 13. Checklist dos arquivos e envio

- [x] Documentação Markdown revisada.
- [x] Consultas SQL (`Consultas.sql`).
- [x] Estrutura do banco (`estrutura_banco.sql`).
- [x] Banco de dados (`.sqlite`).
- [x] Modelo conceitual.
- [x] Modelo lógico.
- [x] Relatório final em PDF publicado no GitHub.
- [x] Materiais do projeto publicados no GitHub da equipe.
- [x] Commit do relatório realizado.

**Arquivo do relatório no GitHub:** `Relatorio_Final_Analise_Acidentes_Pernambuco.pdf`.

**Observação:** o envio/resposta no Classroom deve ser realizado por apenas um integrante, após a conferência do último commit.

## 14. Limitações

- As fontes têm abrangências diferentes.
- As classificações foram mantidas por fonte.
- A CTTU não forneceu condição climática preenchida.
- Os dados detalhados de envolvimento por categoria usados na análise são da CTTU.
- Contagens não demonstram causalidade nem taxas de risco.
