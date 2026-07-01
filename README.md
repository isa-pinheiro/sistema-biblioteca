# Sistema de Biblioteca

Sistema de gerenciamento de biblioteca com interface web, desenvolvido com uma arquitetura distribuída baseada em microsserviços.

## Arquitetura Simplificada

O projeto é dividido em serviços menores independentes que se comunicam entre si. Tudo é orquestrado de forma automatizada via Docker Compose:

* **Proxy (Nginx):** Funciona como a porta de entrada única do sistema (porta 80), distribuindo o tráfego para a interface ou para as APIs.
* **Frontend:** Responsável por exibir a interface web e consumir os dados.
* **Microsserviços de Backend:** APIs REST (Autores e Livros) com regras de negócio e persistência em bancos de dados isolados (PostgreSQL).

## Como Executar

O ambiente já está todo configurado via contêineres. Para subir o sistema completo (bancos de dados, APIs, front-end e gateway), execute o comando abaixo na raiz do projeto:

```bash
sudo docker compose up --build
```

Aguarde o carregamento de todos os serviços. Depois, basta acessar no seu navegador: **`http://localhost`**

### Como Parar o Sistema

Para derrubar a aplicação, abra outro terminal na mesma pasta e rode:

```bash
sudo docker compose down
```

## Usuários de Teste

O sistema conta com autenticação e níveis de acesso (RBAC). Para entrar no sistema, utilize um dos perfis pré-configurados para testar:

| Perfil | Usuário | Senha | Permissões |
|---|---|---|---|
| **Bibliotecário** | `bibliotecario` | `bibliotecario` | Acesso total (Criar, Editar, Excluir e Visualizar). |
| **Usuário Comum** | `usuario` | `usuario` | Acesso restrito (Apenas visualizar o acervo). |
