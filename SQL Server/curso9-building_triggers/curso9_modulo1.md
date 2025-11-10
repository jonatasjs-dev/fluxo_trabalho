# Curso 9 - trigger

## Módulo 1

## Video 1

## 💡 O que são Triggers?

Um **Trigger** (Gatilho) é um tipo especial de _Stored Procedure_ (Procedimento Armazenado) que é executado **automaticamente** em resposta a certos **eventos** que ocorrem no servidor de banco de dados, como modificações de dados.

---

## 🏷️ Tipos de Triggers (Baseados em Comandos T-SQL)

Existem três tipos principais de _triggers_ no SQL Server, baseados nos comandos T-SQL que os disparam:

- **Triggers DML (Data Manipulation Language):** São disparados quando um usuário ou processo modifica dados através de comandos como `INSERT`, `UPDATE` ou `DELETE`. Eles estão associados a tabelas ou _views_.
- **Triggers DDL (Data Definition Language):** São acionados em resposta a comandos executados no nível do banco de dados ou do servidor, como `CREATE`, `ALTER` ou `DROP`.
- **Logon Triggers:** São disparados em resposta a eventos `LOGON`, ou seja, quando a sessão de um usuário é estabelecida.

---

## ⚙️ Tipos de Triggers (Baseados em Comportamento)

Além da classificação por comando, os _triggers_ também se diferenciam pelo seu **comportamento** em relação à instrução que os disparou, resultando em dois tipos:

### 1. AFTER Trigger

O `AFTER` trigger executa seu código **depois** que a instrução inicial que o disparou (por exemplo, um `INSERT`) é concluída.

- **Exemplos de Uso:** Reconstruir um índice após uma grande inserção de dados, ou enviar alertas quando comandos `UPDATE` são executados.
- O _trigger_ irá realizar as ações definidas **somente após** o evento que o disparou ser finalizado[cite: 8].

### 2. INSTEAD OF Trigger

O `INSTEAD OF` trigger, como o nome sugere, **não executa a operação inicial**, mas executa um código personalizado **em seu lugar**.

- **Exemplos de Uso:** Impedir a inserção de dados em tabelas, ou prevenir _updates_ ou exclusões. Ele pode notificar o administrador do banco de dados de um comportamento suspeito enquanto previne qualquer alteração.
- Quando o `INSTEAD OF` é usado, o evento que o disparou **não será executado**, e **apenas as ações do _trigger_ serão realizadas**[cite: 8].

---

## 📝 Como Criar um Trigger

Para criar um novo _trigger_, que é um objeto do SQL Server, utilizamos a instrução `CREATE TRIGGER`. A estrutura básica para um _trigger_ DML é:

1.  **Nomear e Vincular:** Usar o `CREATE TRIGGER` seguido do nome, e vincular a um objeto existente (como a tabela "Products").
2.  **Definir o Comportamento:** Especificar o comportamento com `AFTER` ou `INSTEAD OF`.
3.  **Especificar o Evento:** Definir qual comando DML (`INSERT`, `UPDATE` ou `DELETE`) irá disparar o _trigger_.
4.  **Definir o Fluxo de Trabalho:** O comando `AS` marca o início do bloco de código (o fluxo de trabalho) que será executado pelo _trigger_.

```sql
-- Exemplo de criação de um AFTER Trigger para INSERT
CREATE TRIGGER [Nome_do_Trigger]
ON [Nome_da_Tabela]
AFTER INSERT
AS
BEGIN
    -- Ações a serem realizadas após o INSERT
    -- ...
END
```

## Vídeo 2

Olá! Aqui está um resumo da aula 2 sobre a utilização de Triggers DML, focando nas razões para usá-los e na diferença entre os tipos **AFTER** e **INSTEAD OF**:

---

## 🎯 Por que Usar Triggers DML?

Desenvolvedores e administradores de banco de dados utilizam _triggers_ por uma variedade de razões, mas a principal é iniciar ações ao manipular dados (inserir, modificar ou excluir informações)[cite: 1, 2].

Os principais casos de uso dos _triggers_ DML incluem:

- **Iniciar Ações Secundárias:** Iniciar ações (ou uma série de ações) após a manipulação de dados ter ocorrido (inserção, modificação ou exclusão de informação).
- **Prevenir Manipulação de Dados:** Às vezes, a manipulação de dados precisa ser prevenida, e isso pode ser feito com o uso de _triggers_.
- **Rastreamento e Auditoria:** Usar _triggers_ para rastrear mudanças nos dados.
- **Segurança:** Administradores utilizam _triggers_ para rastrear ações de usuários e proteger o banco de dados contra alterações indesejadas.

---

## 🆚 Decidindo entre AFTER e INSTEAD OF

Embora os dois tipos de _triggers_ se pareçam muito na definição, eles têm resultados muito diferentes na prática. A escolha do tipo depende do resultado que você deseja:

| Tipo de Trigger | Comportamento na Execução                                                                                                                           | Uso Típico                                                                                                                                    |
| :-------------- | :-------------------------------------------------------------------------------------------------------------------------------------------------- | :-------------------------------------------------------------------------------------------------------------------------------------------- |
| **AFTER**       | **Adiciona** novas instruções à instrução inicial. O código do _trigger_ é executado **depois** que a instrução inicial que o disparou é concluída. | Usado para limpeza de dados, gerar relatórios, ou enviar e-mails **depois** que a alteração no banco é confirmada.                            |
| **INSTEAD OF**  | **Impede** que a instrução inicial seja executada. O _trigger_ executa o código personalizado **em vez de** a operação inicial.                     | Usado para prevenir operações (como um `DELETE` ou `UPDATE`) ou lidar com situações complexas onde nem todas as linhas devem ser atualizadas. |

### Exemplo de Uso do AFTER Trigger

Um caso de uso comum para um **AFTER** trigger é para grandes inserções de dados em uma tabela de vendas. Após os dados serem inseridos, o _trigger_ pode iniciar um passo de **limpeza de dados** para remover ou corrigir informações indesejadas. Ao final, o _trigger_ pode gerar um relatório e enviá-lo por e-mail aos responsáveis.

### Exemplo de Uso do INSTEAD OF Trigger

Um caso de uso para um **INSTEAD OF** trigger envolve uma atualização onde se deseja mudar o valor da coluna "Power" em uma tabela de lâmpadas. O trigger pode ajudar em uma situação complexa onde alguns modelos em estoque com valores antigos **não devem ser atualizados** [cite: 6, 7], e os novos modelos devem ser inseridos como **novas linhas**[cite: 8].

---

O uso de _triggers_ DML é muito flexível e o único limite é a sua imaginação[cite: 9]! Gostaria de se aprofundar em algum desses exemplos ou discutir um cenário prático?

## Vídeo 3

# Alternativas aos Triggers e Comparações

**Objetivo da Aula:** Comparar os triggers com outros objetos do banco de dados (procedimentos armazenados e colunas computadas) para entender em quais situações cada um é a melhor solução.

## 1. Introdução

- Os triggers são uma ferramenta útil, mas nem sempre são a melhor opção.
- Esta aula explora alternativas e situações adequadas para seu uso.

## 2. Triggers vs. Procedimentos Armazenados

### Semelhança:

- Ambos são blocos de código SQL armazenados no servidor.

### Diferenças Principais:

| Característica       | Trigger                  | Procedimento Armazenado        |
| :------------------- | :----------------------- | :----------------------------- |
| **Execução**         | Automática (por eventos) | Manual (chamada explícita)     |
| **Parâmetros**       | Não aceita               | Aceita parâmetros de entrada   |
| **Transações**       | Não permite controle     | Permite controle de transações |
| **Valores de Saída** | Não pode retornar        | Pode retornar valores          |

### Casos de Uso:

- **Triggers:** Auditoria e aplicação de integridade de dados.
- **Procedimentos Armazenados:** Tarefas genéricas e reutilizáveis.

## 3. Triggers vs. Colunas Computadas

### Coluna Computada:

- Valor calculado a partir de **outras colunas da mesma tabela**
- Definição faz parte da estrutura da tabela
- **Limitação:** Só pode acessar dados da mesma tabela

### Trigger:

- Pode calcular valores usando dados de **outras tabelas**
- Cálculo executado durante operações INSERT/UPDATE

### Exemplo Prático:

- **Coluna Computada:** `TotalAmount = Quantity * Price` (ambas na mesma tabela)
- **Trigger:** `TotalAmount` calculado usando `Price` de outra tabela (ex: "Products")

![alt text](image.png)

![alt text](image-1.png)

## 4. Conclusão

- Triggers são flexíveis e podem substituir outros objetos em cenários específicos
- Ideais para reação automática a eventos e cálculos com dados de múltiplas tabelas
- A escolha da ferramenta depende das necessidades específicas de cada caso
