## 🔒 Resumo de Módulos: Transações e Tratamento de Erros

### **Módulo 1: Iniciando com Tratamento de Erros**

Este módulo apresenta a estrutura fundamental para gerenciar erros de tempo de execução no SQL.

- [cite_start]**O que é um Erro?** Geralmente, um erro ocorre quando você viola uma regra do banco de dados, como tentar inserir um valor duplicado em uma coluna `UNIQUE`[cite: 1218].
- [cite_start]**Sintaxe `TRY...CATCH`[cite: 1222]:**
  - [cite_start]**`BEGIN TRY`...`END TRY`**: Você coloca aqui as declarações SQL que você espera que sejam executadas, mas que podem gerar um erro[cite: 1230].
  - [cite_start]**`BEGIN CATCH`...`END CATCH`**: Se um erro ocorrer no bloco `TRY`, o controle é passado para o bloco `CATCH`, onde você coloca o código para lidar com o erro[cite: 1231, 1232]. [cite_start]Se não houver erro, o bloco `CATCH` é ignorado[cite: 1233].
- [cite_start]**Anatomia do Erro[cite: 1272]:** As mensagens de erro do SQL Server contêm informações cruciais:
  - [cite_start]**Número (`Msg`):** Identificador do erro [cite: 1280] [cite_start](erros próprios começam em 50001 [cite: 1283]).
  - **Nível de Severidade (`Level`):** Indica a gravidade:
    - [cite_start]**0-10:** Mensagens informativas[cite: 1296].
    - [cite_start]**11-16:** Erros que podem ser corrigidos pelo usuário (ex: violação de restrição)[cite: 1298].
    - [cite_start]**17-24:** Outros erros, como problemas de software ou erros fatais[cite: 1299].
  - [cite_start]**Estado (`State`):** Indica o estado do erro[cite: 1303].
  - [cite_start]**Linha (`Line`):** O número da linha onde o erro ocorreu[cite: 1310].
  - [cite_start]**Procedimento (`Procedure`):** Nome da Stored Procedure ou Trigger[cite: 1313].
- [cite_start]**Erros Não-Capturáveis[cite: 1319]:** O bloco `CATCH` não captura:
  - [cite_start]Erros com severidade menor que 11 (os capturáveis são de 11 a 19)[cite: 1320].
  - [cite_start]Erros de severidade 20 ou superior que interrompem a conexão[cite: 1321].
  - [cite_start]Erros de compilação, como objetos e colunas que não existem[cite: 1322].

---

### **Módulo 2: Levantando, Lançando e Customizando Erros**

Você aprende a gerar seus próprios erros e a personalizar as mensagens.

- **Comandos para Gerar Erros:**
  - [cite_start]**`RAISERROR`**: Usado para levantar um erro[cite: 8]. [cite_start]Permite especificar a mensagem, severidade e estado[cite: 14, 15, 16].
    - [cite_start]Permite o uso de _placeholders_ como `%s` para string e `%d` para inteiro[cite: 28, 31].
    - [cite_start]Severidade 11-19 é capturável pelo `CATCH`; severidade 10 ou menos não é capturável[cite: 7].
  - [cite_start]**`THROW` [cite: 68][cite_start]:** O comando mais novo e recomendado pela Microsoft para lançar exceções[cite: 10, 72].
    - [cite_start]Sintaxe: `THROW [ error_number, message, state ]`[cite: 73, 106]. [cite_start]O número do erro deve ser >= 50000[cite: 145].
    - [cite_start]Pode ser usado sem parâmetros dentro de um bloco `CATCH` para relançar o erro original[cite: 77].
- [cite_start]**Customizando Mensagens de Erro[cite: 128]:**
  - [cite_start]**`CONCAT` com Variável:** Criar uma string de mensagem em uma variável usando `CONCAT` e valores dinâmicos[cite: 141, 143, 144].
  - [cite_start]**`FORMATMESSAGE` [cite: 150][cite_start]:** Cria uma string de mensagem formatada, usando o número da mensagem ou a própria string, preenchendo _placeholders_[cite: 153].
    - [cite_start]Sintaxe: `FORMATMESSAGE ( { 'msg_string' | msg_number } [ param_value ( ...n ] ] )`[cite: 153].

---

### **Módulo 3: Transações**

Focado no conceito fundamental de transações e sua implementação segura.

- [cite_start]**O que é uma Transação?** É uma ou mais declarações tratadas como uma única unidade; ou **todas** são executadas, ou **nenhuma** é[cite: 815].
- [cite_start]**Declarações de Transação[cite: 769]:**
  - [cite_start]**`BEGIN TRAN`** (`BEGIN TRANSACTION`): Marca o início de uma transação[cite: 825].
  - [cite_start]**`COMMIT TRAN`** (`COMMIT TRANSACTION`): Salva permanentemente as alterações feitas pela transação no banco de dados[cite: 833].
  - [cite_start]**`ROLLBACK TRAN`** (`ROLLBACK TRANSACTION`): Desfaz todas as alterações desde o `BEGIN TRAN` ou um _Savepoint_[cite: 839].
- [cite_start]**Uso com `TRY...CATCH`:** É a forma ideal de gerenciar transações[cite: 884]:
  - [cite_start]`BEGIN TRAN` no `TRY`[cite: 885].
  - [cite_start]`COMMIT TRAN` no `TRY` (se não houver erro)[cite: 890].
  - [cite_start]`ROLLBACK TRAN` no `CATCH` (se ocorrer um erro)[cite: 893].
- [cite_start]**`@@TRANCOUNT` [cite: 954][cite_start]:** Uma variável do sistema que retorna o **número de declarações `BEGIN TRAN` ativas** na sua conexão[cite: 955].
  - [cite_start]`> 0`: Transação(ões) aberta(s)[cite: 957].
  - [cite_start]`0`: Nenhuma transação aberta[cite: 958].
- [cite_start]**Transações Aninhadas (`Nested`):** Transações iniciadas dentro de outras[cite: 965]. [cite_start]O `COMMIT` de uma transação interna só tem efeito se o `COMMIT` da transação mais externa for executado[cite: 970].
- [cite_start]**Savepoints [cite: 1028][cite_start]:** Marcadores dentro de uma transação que permitem reverter alterações apenas até aquele ponto, usando `ROLLBACK TRAN savepoint_name`[cite: 1030, 1039, 1041].
- **`SET XACT_ABORT {ON | [cite_start]OFF}` [cite: 1064][cite_start]:** Controla se a transação será revertida automaticamente quando um erro ocorrer[cite: 1063].
  - [cite_start]`ON`: Se houver erro, a transação é revertida e a execução é abortada[cite: 1070].
- [cite_start]**`XACT_STATE()`[cite: 1121]:** Uma função que retorna o estado da transação atual:
  - [cite_start]`0`: Nenhuma transação aberta[cite: 1123].
  - [cite_start]`1`: Transação aberta e `COMMITTABLE` (pode ser salva)[cite: 1125].
  - [cite_start]`-1`: Transação aberta e `UNCOMMITTABLE` (condenada, só pode ser revertida)[cite: 1126].

---

### **Módulo 4: Níveis de Isolamento de Transação**

Explica como o SQL Server gerencia a concorrência (múltiplas transações simultâneas) e seus efeitos.

- [cite_start]**Concorrência:** Duas ou mais transações lendo ou alterando dados compartilhados ao mesmo tempo[cite: 206, 780].
- [cite_start]**Níveis de Isolamento:** Configurações que definem o quão uma transação está isolada das outras[cite: 207]. [cite_start]Definido por: `SET TRANSACTION ISOLATION LEVEL {NÍVEL}`[cite: 217].
- [cite_start]**Anomalias de Concorrência[cite: 787]:**
  - [cite_start]**Dirty Reads:** Ler dados não salvos (`COMMIT`) por outra transação[cite: 238, 248].
  - [cite_start]**Non-Repeatable Reads:** Ler o mesmo dado duas vezes e obter resultados diferentes porque o dado foi modificado e salvo por outra transação entre as leituras[cite: 265].
  - [cite_start]**Phantom Reads:** Obter um conjunto diferente de linhas na mesma consulta de intervalo porque outra transação inseriu ou deletou linhas entre as consultas[cite: 292].

#### [cite_start]**Níveis de Isolamento (do Menos ao Mais Restritivo)[cite: 353, 416, 497, 650]:**

| Nível de Isolamento  | Dirty Reads | Non-Repeatable Reads | Phantom Reads |
| :------------------- | :---------- | :------------------- | :------------ |
| **READ UNCOMMITTED** | Sim         | Sim                  | Sim           |
| **READ COMMITTED**   | Não         | Sim                  | Sim           |
| **REPEATABLE READ**  | Não         | Não                  | Sim           |
| **SERIALIZABLE**     | Não         | Não                  | Não           |
| **SNAPSHOT**         | Não         | Não                  | Não           |

- **READ UNCOMMITTED:** O menos restritivo. [cite_start]Lê linhas modificadas por outra transação que ainda não fez `COMMIT`[cite: 238].
- **READ COMMITTED (Padrão):** Não lê dados não salvos. [cite_start]Tem que esperar[cite: 347, 348, 367].
- [cite_start]**REPEATABLE READ:** Impede _Non-Repeatable Reads_ ao impedir que outras transações modifiquem os dados que estão sendo lidos[cite: 412].
- **SERIALIZABLE:** O mais restritivo. [cite_start]Impede todas as anomalias e garante alta consistência[cite: 492, 623]. [cite_start]Pode bloquear o intervalo de índices ou a tabela inteira, se a consulta não for baseada em índice[cite: 501, 502].
- **SNAPSHOT:** Impede todas as anomalias sem bloquear leituras e escritas. [cite_start]Você só vê alterações salvas antes do início da transação `SNAPSHOT`[cite: 641, 643]. [cite_start]Exige `ALTER DATABASE ... SET ALLOW_SNAPSHOT_ISOLATION ON`[cite: 645].
- [cite_start]**`WITH (NOLOCK)`:** Usado para ler dados não salvos em uma tabela **específica**, sob qualquer nível de isolamento[cite: 727, 729].
