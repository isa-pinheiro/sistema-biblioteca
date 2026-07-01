# Testes de Erro da API

Execute os comandos `curl` abaixo diretamente no seu terminal para verificar como o sistema lida com diferentes cenários de erro. Todas as requisições passam pelo **Nginx** na porta 80 (`http://localhost/api/...`).

> **Nota:** Certifique-se de que os contêineres estejam rodando! Se você parou o `sudo docker compose up`, inicie-o novamente em segundo plano com `sudo docker compose up -d`.

---

## 1. Erro 401 (Unauthorized) - Falta de Autenticação
Tentar acessar uma rota protegida sem enviar o token JWT no cabeçalho.

```bash
curl -i -X GET http://localhost/api/livros
```

---

## 2. Erro 403 (Forbidden) - Permissão Negada (RBAC)
Tentar executar uma ação de escrita (POST) utilizando um token com perfil apenas de leitura (`ROLE_USUARIO`).

```bash
curl -i -X POST http://localhost/api/livros \
  -H "Authorization: Bearer eyJhbGciOiAiSFMyNTYifQ.eyJzdWIiOiAidXN1YXJpbyIsICJyb2xlIjogIlVTVUFSSU8iLCAiaWF0IjogMTc4Mjg4MDU2OSwgImV4cCI6IDE3ODI5NjY5Njl9.dd0dobZx_PkXUoDO9cpircx6_ahFYeD959iTBP4Mmk0" \
  -H "Content-Type: application/json" \
  -d '{"titulo": "Novo Livro", "genero": "Ficção", "anoPublicacao": 2023, "autorId": 1}'
```

---

## 3. Erro 400 (Bad Request) - Falha de Validação
Tentar criar um livro sem enviar os campos obrigatórios (como o `titulo`), mas usando um token de bibliotecário com permissão válida (`ROLE_BIBLIOTECARIO`).

```bash
curl -i -X POST http://localhost/api/livros \
  -H "Authorization: Bearer eyJhbGciOiAiSFMyNTYifQ.eyJzdWIiOiAiYmlibGlvdGVjYXJpbyIsICJyb2xlIjogIkJJQkxJT1RFQ0FSSU8iLCAiaWF0IjogMTc4Mjg4MDU2OSwgImV4cCI6IDE3ODI5NjY5Njl9.mautBoFIzFBisbtQBpzv_B_jhrPhm1i3n3LOHO2Tml4" \
  -H "Content-Type: application/json" \
  -d '{"genero": "Ficção", "anoPublicacao": 2023, "autorId": 1}'
```

---

## 4. Erro 404 (Not Found) - Recurso Inexistente
Tentar buscar um livro ou autor passando um ID que não existe no banco de dados.

```bash
curl -i -X GET http://localhost/api/livros/99999 \
  -H "Authorization: Bearer eyJhbGciOiAiSFMyNTYifQ.eyJzdWIiOiAiYmlibGlvdGVjYXJpbyIsICJyb2xlIjogIkJJQkxJT1RFQ0FSSU8iLCAiaWF0IjogMTc4Mjg4MDU2OSwgImV4cCI6IDE3ODI5NjY5Njl9.mautBoFIzFBisbtQBpzv_B_jhrPhm1i3n3LOHO2Tml4"
```

---

## 5. Erro 405 (Method Not Allowed) - Método Incorreto
Tentar fazer um `POST` em uma rota que só aceita `GET` (ou vice-versa), como a rota de um livro específico por ID.

```bash
curl -i -X POST http://localhost/api/livros/1 \
  -H "Authorization: Bearer eyJhbGciOiAiSFMyNTYifQ.eyJzdWIiOiAiYmlibGlvdGVjYXJpbyIsICJyb2xlIjogIkJJQkxJT1RFQ0FSSU8iLCAiaWF0IjogMTc4Mjg4MDU2OSwgImV4cCI6IDE3ODI5NjY5Njl9.mautBoFIzFBisbtQBpzv_B_jhrPhm1i3n3LOHO2Tml4" \
  -H "Content-Type: application/json" \
  -d '{"titulo": "Tentando atualizar errado"}'
```
