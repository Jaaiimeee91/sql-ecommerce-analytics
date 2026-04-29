# 🛒 Modelagem e Análise de Dados: E-commerce SQL

Este projeto apresenta a modelagem completa de um banco de dados para um sistema de Loja Online, incluindo a criação de tabelas, inserção de dados fictícios para teste e consultas analíticas avançadas.

O foco principal foi demonstrar como o SQL pode ser usado para extrair insights de negócios, como faturamento mensal e comportamento de compra dos clientes.

---

## 📊 Estrutura do Banco de Dados
O banco de dados `loja_online` é composto pelas seguintes entidades:
* **Produtos:** Informações sobre itens, preços e categorias.
* **Clientes:** Cadastro de usuários e data de registro.
* **Pedidos:** Registro de transações, quantidades e status de pagamento.
* **Estoque:** Controle de disponibilidade de produtos.
* **Pagamentos:** Registro dos métodos utilizados (Pix, Cartão, Dinheiro).



---

## 🚀 Consultas de Negócio (Queries)
O projeto inclui scripts para responder perguntas reais de uma operação de vendas:

1.  **Relatório de Vendas Mensal:** Soma do faturamento dos últimos 6 meses agrupado por mês.
2.  **Análise de Retenção:** Identificação de clientes que não realizaram pedidos nos últimos 90 dias.
3.  **Ranking de Categorias:** Identificação dos produtos mais vendidos por categoria.
4.  **Customer Lifetime Value (LTV):** Receita total gerada por cada cliente nos últimos 12 meses.
5.  **Gestão de Riscos:** Listagem de pedidos pendentes de pagamento e alertas de estoque baixo.

---

## 🛠️ Tecnologias Utilizadas
* **Linguagem:** SQL
* **SGBD Sugerido:** MySQL / MariaDB

---

## 📋 Como utilizar
1. Execute o script de criação das tabelas e inserção de dados.
2. Utilize as queries de consulta localizadas ao final do arquivo para gerar os relatórios analíticos.
