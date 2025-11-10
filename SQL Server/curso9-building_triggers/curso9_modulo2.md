## Módulo 2

Vídeo 1

Resumo da Aula: **AFTER Triggers (DML)**

## **1. Conceito Básico:**

- **AFTER triggers** são acionados **após** a conclusão de um evento DML (INSERT, UPDATE, DELETE) em uma tabela ou view.
- Foco em DML (não DDL nesta aula).

## **2. Propriedades:**

- Executam ações adicionais (código T-SQL) depois que o comando DML original é finalizado.
- Vinculados a tabelas/views específicas.

## **3. Pré-requisitos para Criação:**

- **Tabela alvo**: O trigger deve estar associado a uma tabela existente (ex: "Products").
- **Objetivo claro**: Definir qual problema o trigger resolverá.
- **Exemplo prático**:
  - Problema: Preservar dados de produtos removidos da tabela "Products"
  - Solução: Trigger que salva dados excluídos na tabela "RetiredProducts"
  - Nome do trigger: "TrackRetiredProducts"

## **4. Estrutura de Criação:**

```sql
CREATE TRIGGER [Nome]
ON [Tabela]
AFTER [Insert/Update/Delete]
AS
[Código T-SQL]
```

## **5. Tabelas Especiais:**

- **deleted**: Armazena cópias das linhas afetadas por DELETE ou UPDATE (valores antigos)
- **inserted**: Armazena cópias das linhas afetadas por INSERT ou UPDATE (novos valores)

## **6. Comportamento das Tabelas Especiais:**

| Operação | inserted      | deleted           |
| -------- | ------------- | ----------------- |
| INSERT   | Novos valores | Vazia             |
| UPDATE   | Novos valores | Valores antigos   |
| DELETE   | Vazia         | Valores excluídos |

## **7. Aplicação no Exemplo:**

- O trigger "TrackRetiredProducts" usa a tabela **deleted** para recuperar os dados dos produtos excluídos da "Products" e inseri-los na "RetiredProducts".

**Conclusão:** AFTER triggers são ferramentas poderosas para automatizar ações pós-DML, usando as tabelas temporárias "inserted" e "deleted" para acessar os dados afetados pelas operações.

############################

## Video 2

## INSTEAD OF Triggers (DML)

## 1. Conceito Básico

- **INSTEAD OF triggers** são acionados **no lugar** (em substituição) do evento DML que os disparou
- Funcionam apenas com statements DML (INSERT, UPDATE, DELETE)
- **Diferença principal**: O evento original **não é executado** quando o trigger é acionado

## 2. Propriedades

- Executam um conjunto de ações **em substituição** ao comando DML original
- Mesmos eventos disparadores: INSERT, UPDATE, DELETE
- Úteis para implementar regras de negócio que impedem operações específicas

## 3. Exemplo Prático

### Contexto:

- **Tabela alvo**: "Orders" (pedidos da empresa Fresh Fruit Delivery)
- **Regra de negócio**: Pedidos já realizados não podem ser modificados
- **Nome do trigger**: "PreventOrdersUpdate" (nome descritivo)

### Objetivo:

- Impedir atualizações na tabela "Orders"
- Informar o usuário sobre a regra através de mensagem de erro

## 4. Estrutura e Implementação

```sql
CREATE TRIGGER PreventOrdersUpdate
ON Orders
INSTEAD OF UPDATE
AS
RAISERROR('Updates on Orders are not permitted', 16, 1)
```

### Parâmetros do RAISERROR:

- **Mensagem**: Texto descritivo do erro
- **Severity (16)**: Nível de gravidade médio (mais comum)
- **State (1)**: Identificador do erro no código (usado quando o erro aparece múltiplas vezes)

## 5. Diferenças INSTEAD OF vs AFTER Triggers

| Característica      | INSTEAD OF                     | AFTER                       |
| ------------------- | ------------------------------ | --------------------------- |
| **Timing**          | Executa **em vez** do DML      | Executa **após** o DML      |
| **Evento original** | **Não é executado**            | **É executado** normalmente |
| **Uso principal**   | Impedir/redirecionar operações | Ações pós-processamento     |

## Conclusão

INSTEAD OF triggers são ideais para cenários onde é necessário **interceptar e substituir** operações DML, implementando regras de negócio que restringem ou redirecionam ações do usuário na base de dados.

############################

## Video 3

# Resumo da Aula: DDL Triggers

## 1. Conceito Básico

- **DDL Triggers** respondem a eventos de **Data Definition Language** (CREATE, ALTER, DROP)
- Diferentes dos DML triggers que respondem a INSERT, UPDATE, DELETE

## 2. Diferenças entre DDL e DML Triggers

| Característica        | DML Triggers           | DDL Triggers                 |
| --------------------- | ---------------------- | ---------------------------- |
| **Eventos**           | INSERT, UPDATE, DELETE | CREATE, ALTER, DROP          |
| **Palavras-chave**    | AFTER, INSTEAD OF      | APENAS AFTER                 |
| **Escopo**            | Tabelas ou Views       | **Database ou Server level** |
| **Tabelas Especiais** | inserted, deleted      | **Não possuem**              |

## 3. Sintaxe: FOR vs AFTER

- **FOR** e **AFTER** têm o **mesmo resultado** no SQL Server
- **Convenção**:
  - FOR → DDL Triggers
  - AFTER → DML Triggers
- Ambas as sintaxes são válidas e equivalentes

## 4. Exemplo Prático

### Contexto:

- **Trigger**: "TrackTableChanges"
- **Objetivo**: Logar informações sobre alterações de tabelas no banco
- **Escopo**: Nível de database

### Eventos Monitorados:

- Criação, alteração e exclusão de tabelas

## 5. Estrutura de Criação

```sql
CREATE TRIGGER TrackTableChanges
ON DATABASE
FOR CREATE_TABLE, ALTER_TABLE, DROP_TABLE
AS
-- Código para inserir logs
```

### Particularidades da Sintaxe DDL:

- **Underscore entre palavras**: CREATE_TABLE (ao invés de CREATE TABLE)
- **EVENTDATA()**: Função que captura informações do evento que disparou o trigger

## 6. Prevenção de Eventos em DDL Triggers

### Limitação:

- **Não suportam INSTEAD OF**
- **Solução alternativa**: Rollback manual

### Exemplo de Prevenção:

```sql
CREATE TRIGGER PreventTableDrop
ON DATABASE
FOR DROP_TABLE
AS
    RAISERROR('Table drops are not permitted', 16, 1)
    ROLLBACK
```

### Mecanismo:

1. Trigger é acionado pelo DROP_TABLE
2. RAISERROR informa o usuário
3. **ROLLBACK** desfaz a operação original

## 7. Funções Especiais

- **EVENTDATA()**: Retorna dados XML com informações detalhadas sobre o evento
- Permite capturar usuário, horário, comando executado, etc.

## Conclusão

DDL triggers são poderosas ferramentas para:

- **Auditoria** de mudanças na estrutura do banco
- **Prevenção** de operações DDL indesejadas
- **Monitoramento** em nível de database/server
- Utilizam **ROLLBACK** como mecanismo de prevenção (substituindo INSTEAD OF)
