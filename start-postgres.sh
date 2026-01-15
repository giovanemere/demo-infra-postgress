#!/bin/bash

echo "🐘 Iniciando PostgreSQL para Backstage..."

# Iniciar PostgreSQL
docker-compose up -d

# Esperar a que PostgreSQL esté listo
echo "⏳ Esperando a que PostgreSQL esté listo..."
sleep 10

# Verificar conexión
docker exec backstage-postgres pg_isready -U backstage -d backstage

if [ $? -eq 0 ]; then
    echo "✅ PostgreSQL está listo"
    echo "📊 Conexión: postgresql://backstage:backstage123@localhost:5432/backstage"
    echo "🔧 Para detener: docker-compose down"
else
    echo "❌ Error al conectar con PostgreSQL"
fi
