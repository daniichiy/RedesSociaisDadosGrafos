# 📊 RedesSociaisDadosGrafos

Este projeto tem como objetivo modelar e consultar um **banco de dados orientado a grafos** utilizando **Neo4j**.

A proposta simula uma plataforma de rede social capaz de fornecer **insights sobre conexões, engajamento e popularidade de conteúdo**, explorando consultas avançadas em **Cypher**.

---

## 🚀 Objetivo do Projeto

- Representar entidades como nós
- Criar relacionamentos entre usuários e conteúdos
- Aplicar **constraints (UNIQUE / EXISTS)**
- Executar consultas analíticas complexas

---

## 🧠 Tecnologias Utilizadas

- **Neo4j** (Banco de Dados em Grafos)
- **Cypher Query Language**
- **Neo4j Graph Data Science (GDS)** (conceitualmente aplicável)

---

## 🗺️ Modelagem do Grafo

### 📌 Nós (Nodes)

- `User` → Usuários da plataforma  
- `Post` → Publicações criadas pelos usuários  
- `Group` → Grupos de interesse

### 📌 Relacionamentos

- `(:User)-[:FOLLOWS]->(:User)`
- `(:User)-[:CREATED]->(:Post)`
- `(:User)-[:LIKES]->(:Post)`
- `(:User)-[:COMMENTS]->(:Post)`
- `(:User)-[:MEMBER_OF]->(:Group)`
