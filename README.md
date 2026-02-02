# backend-cardapio

Backend do Cardápio Digital (Java 17, Spring Boot).

## Deploy no Render (plano Free)

1. Conecte o repositório no [Render](https://render.com) e crie um **Web Service**.
2. Escolha **Docker** como runtime (o `Dockerfile` na raiz será usado).
3. No serviço, em **Environment**, adicione as variáveis:

   | Variável | Descrição |
   |----------|-----------|
   | `SPRING_DATASOURCE_URL` | URL JDBC do PostgreSQL (ex.: `jdbc:postgresql://host:5432/food`) |
   | `SPRING_DATASOURCE_USERNAME` | Usuário do banco |
   | `SPRING_DATASOURCE_PASSWORD` | Senha do banco (use **Secret** no Render) |

4. Se criar um **PostgreSQL** no Render (Free), use a **Internal Database URL** e adapte para JDBC:  
   `jdbc:postgresql://<host>:5432/<database>`
5. O Render define `PORT` automaticamente; a aplicação já usa `server.port=${PORT:8080}`.

### Build local com Docker

```bash
docker build -t backend-cardapio .
docker run -p 8080:8080 -e SPRING_DATASOURCE_URL=jdbc:postgresql://host.docker.internal:5432/food -e SPRING_DATASOURCE_USERNAME=postgres -e SPRING_DATASOURCE_PASSWORD=xxx backend-cardapio
```
