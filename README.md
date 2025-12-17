# 🗄️ Transações, Procedures e Backup – MySQL (E-commerce)
🚀 **Desafio de Projeto – DIO | MySQL com XAMPP e MySQL Workbench**

Este repositório contém a implementação prática de **transações no MySQL**, abrangendo controle manual de transações, uso de **procedures com tratamento de erro (ROLLBACK)** e **backup/recovery** do banco de dados utilizando `mysqldump`.

O projeto simula um cenário real de **e-commerce**, seguindo boas práticas de integridade, consistência e segurança dos dados.

---

## 🎯 Objetivo do Desafio

Aplicar na prática conceitos fundamentais de banco de dados relacional, incluindo:

- 📌 Controle transacional com `START TRANSACTION`, `COMMIT` e `ROLLBACK`
- 📌 Desativação do `autocommit`
- 📌 Transações encapsuladas em **stored procedures**
- 📌 Tratamento de erros com **ROLLBACK automático**
- 📌 Backup e recuperação completa do banco de dados
- 📌 Uso do `mysqldump` incluindo **procedures, eventos e triggers**

---

## 🛠️ O que foi desenvolvido

### ✔️ 1. Estrutura do Banco de Dados
Criação do banco **ecommerce** com tabelas relacionadas, utilizando o mecanismo **InnoDB**:

- `produto` – controle de estoque  
- `pedido` – registro de pedidos  
- `item_pedido` – relação entre pedidos e produtos  

---

### ✔️ 2. Transação Manual (sem procedure)
Execução de uma transação completa via MySQL Workbench:

- Inserção de pedido
- Inserção de itens do pedido
- Atualização de estoque
- Controle explícito de `COMMIT` e `ROLLBACK`

Arquivo:
- `sql/manual_transacao.sql`

---

### ✔️ 3. Transação com Procedure e ROLLBACK
Criação de procedure transacional com:

- Início explícito da transação
- Verificação de erro lógico (ex.: estoque insuficiente)
- `ROLLBACK` automático em caso de falha
- `COMMIT` apenas quando todas as regras são atendidas

Arquivos:
- `sql/procedure_rollback.sql`
- `sql/teste_procedure.sql`

---

### ✔️ 4. Backup e Recovery
Backup completo do banco `ecommerce` utilizando `mysqldump`, incluindo:

- Estrutura do banco
- Dados
- Procedures
- Triggers
- Eventos

Também foi realizado o **recovery**, apagando o banco e restaurando-o a partir do arquivo `.sql`.

Arquivo:
- `backup/backup_ecommerce.sql`

---

## 📂 Estrutura do Repositório

```
📁 DIO-ecommerce-mysql/
 ┣ 📂 backup/
 ┃ ┗ 📄 backup_ecommerce.sql
 ┣ 📂 sql/
 ┃ ┣ 📄 schema.sql
 ┃ ┣ 📄 data.sql
 ┃ ┣ 📄 manual_transacao.sql
 ┃ ┣ 📄 procedure_rollback.sql
 ┃ ┗ 📄 teste_procedure.sql
 ┗ 📘 README.md
```

---

## 🧰 Tecnologias Utilizadas

- MySQL
- MySQL Workbench
- XAMPP
- PowerShell (Windows)
- SQL (DDL, DML, Transações, Procedures)

---

## 👨‍💻 Autor

**Arthur Gonçalves**  
Projeto desenvolvido como parte da formação **Formação SQL Database Specialist**

---

## 📌 Observação

Este projeto possui fins **educacionais**, demonstrando boas práticas no uso de transações, procedures e estratégias de backup e recuperação de dados em bancos de dados relacionais.
