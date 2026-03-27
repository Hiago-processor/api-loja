require 'sinatra'
require 'json'
require 'pg'
require 'dotenv/load'

DB = PG.connect(
  host: ENV['DB_HOST'],
  port: ENV['DB_PORT'],
  dbname: ENV['DB_NAME'],
  user: ENV['DB_USER'],
  password: ENV['DB_PASSWORD']
  );
  # Listar todos os produtos
 get '/produtos' do
  content_type :json
  result = DB.exec("SELECT * FROM produtos")
  result.to_a.to_json
end

# Buscar produto por id
get '/produtos/:id' do
  content_type :json
  result = DB.exec_params("SELECT * FROM produtos WHERE id = $1", [params[:id]])
  result.to_a.first.to_json
end

# Criar produto
post '/produtos' do
  content_type :json
  body = JSON.parse(request.body.read)
  DB.exec_params(
    "INSERT INTO produtos (nome, descricao, preco, estoque) VALUES ($1, $2, $3, $4)",
    [body['nome'], body['descricao'], body['preco'], body['estoque']]
  )
  { mensagem: 'Produto criado!' }.to_json
end

# Atualizar produto
put '/produtos/:id' do
  content_type :json
  body = JSON.parse(request.body.read)
  DB.exec_params(
    "UPDATE produtos SET nome = $1, descricao = $2, preco = $3, estoque = $4 WHERE id = $5",
    [body['nome'], body['descricao'], body['preco'], body['estoque'], params[:id]]
  )
  { mensagem: 'Produto atualizado!' }.to_json
end

# Deletar produto
delete '/produtos/:id' do
  content_type :json
  DB.exec_params("DELETE FROM produtos WHERE id = $1", [params[:id]])
  { mensagem: 'Produto deletado!' }.to_json
end