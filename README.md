# API de Produtos

API REST construída com ruby + Sinatra + PostgresSQL.

## Endpoints
| Método | Rota | Descrição |
|--------|------|-----------|
| GET | /produtos | Lista todos os produtos |
| GET | /produtos/:id | Busca produto por id |
| POST | /produtos | Cria um produto|
| PUT | /produtos/:id | Atualiza um produto |
| DELETE | /produtos/:id | Delete um produto |

## Como rodar

1. Instale as dependências:
gem install sinatra pg dotenv puma rackup

2. Configure o `.env` com suas credenciais do banco

3. Rode o servidor:
ruby app.rb