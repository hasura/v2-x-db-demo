# Hasura Cross-Database Test Environment

## Quick Start

### Prerequisites

- Docker and Docker Compose
- Node.js (for the auth webhook)
- Hasura CLI (optional, for metadata management)

### 1. Clone and Setup

```bash
git clone https://github.com/hasura/v2-x-db-demo.git
cd v2-x-db-demo
make setup
```

### 2. Start Hasura Services

```bash
make start
```

This starts:

- PostgreSQL (default): `localhost:5432`
- PostgreSQL (beta): `localhost:5433`
- Hasura Console: `http://localhost:8080`
- Data Connector Agent: `localhost:8081`

### 3. Start the Auth Webhook

In a separate terminal, start the auth webhook (it needs to run outside Docker):

```bash
make auth-webhook
```

The webhook will be available at `http://localhost:3001/auth` and provides simple authentication by reading the
`x-user-id` header.

### 4. Access the Console

Open `http://localhost:8080` in your browser. The admin secret is `myadminsecretkey`. **In the headers, disable the
`x-hasura-admin-secret` to imitate a real user.**

### 5. Run the offending query

```gql
query {
  content {
    id
    title
    user_perms {
      permission_type
    }
  }
}
```

You should get this response back demonstrating that cross-db permissions are working:

```json
{
  "data": {
    "content": [
      {
        "id": 1,
        "title": "User 1 Content",
        "user_perms": [
          {
            "permission_type": "read"
          },
          {
            "permission_type": "write"
          }
        ]
      },
      {
        "id": 3,
        "title": "More User 1 Content",
        "user_perms": [
          {
            "permission_type": "read"
          },
          {
            "permission_type": "write"
          }
        ]
      }
    ]
  }
}
```
