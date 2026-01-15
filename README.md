# 🐘 PostgreSQL para Backstage

## Configuración Docker

### Ubicación
```
/home/giovanemere/docker/postgres/
├── docker-compose.yml
├── start-postgres.sh
└── README.md
```

### Credenciales
- **Host**: localhost
- **Puerto**: 5432
- **Base de datos**: backstage
- **Usuario**: backstage
- **Contraseña**: backstage123

## Comandos

### Iniciar PostgreSQL
```bash
cd /home/giovanemere/docker/postgres
./start-postgres.sh
```

### Detener PostgreSQL
```bash
cd /home/giovanemere/docker/postgres
docker-compose down
```

### Verificar estado
```bash
docker ps | grep postgres
```

### Conectar manualmente
```bash
docker exec -it backstage-postgres psql -U backstage -d backstage
```

## Integración con Backstage

### Variables de entorno (.env)
```bash
POSTGRES_HOST=localhost
POSTGRES_PORT=5432
POSTGRES_USER=backstage
POSTGRES_PASSWORD=backstage123
POSTGRES_DB=backstage
```

### String de conexión
```
postgresql://backstage:backstage123@localhost:5432/backstage
```

## Configuración GitHub

### Token requerido
1. Ir a: https://github.com/settings/tokens
2. Crear token con permisos:
   - `repo` (acceso completo a repositorios)
   - `read:org` (leer organizaciones)
   - `read:user` (leer perfil de usuario)

### Variables adicionales
```bash
GITHUB_TOKEN=ghp_tu_token_aqui
AUTH_GITHUB_CLIENT_ID=tu_client_id (opcional)
AUTH_GITHUB_CLIENT_SECRET=tu_client_secret (opcional)
```

## Actualización automática del catálogo

El catálogo se actualiza automáticamente cada 5 minutos para detectar:
- Nuevos archivos YAML en repositorios configurados
- Cambios en componentes existentes
- Nuevos repositorios con catalog-info.yaml

### Repositorios monitoreados
- `demo-infra-ai-agent` (catálogo del agente)
- `demo-infra-ai-agent-template-idp` (componentes generados)

## Troubleshooting

### PostgreSQL no inicia
```bash
docker logs backstage-postgres
```

### Backstage no conecta a PostgreSQL
```bash
# Verificar puerto
nc -z localhost 5432

# Verificar variables
grep POSTGRES /home/giovanemere/demos/backstage-idp/infra-ai-backstage/.env
```

### Catálogo no se actualiza
- Verificar GITHUB_TOKEN
- Revisar logs de Backstage
- Verificar URLs de repositorios
