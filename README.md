# Monitor de Infraestructura con Docker

![Docker](https://img.shields.io/badge/Docker-2496ED?style=flat&logo=docker&logoColor=white)
![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=flat&logo=prometheus&logoColor=white)
![Grafana](https://img.shields.io/badge/Grafana-F46800?style=flat&logo=grafana&logoColor=white)
![Linux](https://img.shields.io/badge/Linux-FCC624?style=flat&logo=linux&logoColor=black)
![Docker Compose](https://img.shields.io/badge/Docker%20Compose-2496ED?style=flat&logo=docker&logoColor=white)

Sistema de monitoreo completo para contenedores e infraestructura utilizando Prometheus, Grafana, Node Exporter y cAdvisor, todo orquestado con Docker Compose.

## Componentes

- **Prometheus**: Sistema de recolección de métricas y almacenamiento de series temporales
- **Grafana**: Plataforma de visualización y dashboards
- **Node Exporter**: Exportador de métricas del sistema operativo
- **cAdvisor**: Analizador de contenedores de Google para métricas de Docker

## Características

- Configuración de puertos personalizable mediante variables de entorno
- Generación automática de archivos de configuración
- Dashboards preconfigurados para cert-manager y métricas de sistema
- Aislamiento de configuración sensible (`.env` ignorado en git)
- Comunicación segura entre contenedores mediante redes Docker dedicadas

## 📁 Estructura del Proyecto

```
Monitor/
├── .env                 # Variables de entorno (configuración local)
├── .env.sample          # Plantilla de configuración
├── .gitignore          # Archivos ignorados por Git
├── docker-compose.yml   # Orquestación de contenedores
├── generate-config.sh   # Script de generación de configs
├── install.sh          # Script de instalación
├── prometheus/
│   └── prometheus.yml   # Plantilla de configuración de Prometheus
├── grafana/
│   ├── datasources/
│   │   └── prometheus.yml  # Plantilla de datasource de Grafana
│   └── dashboards/          # Dashboards preconfigurados
└── generated/           # Archivos generados (ignorados en git)
    ├── prometheus.yml
    ├── datasources/
    └── dashboards/
```

## Variables de Entorno

Las siguientes variables pueden personalizarse en el archivo `.env`:

| Variable | Por Defecto | Descripción |
|----------|------------|-------------|
| `PROMETHEUS_PORT` | 9090 | Puerto de Prometheus en el host |
| `GRAFANA_PORT` | 3000 | Puerto de Grafana en el host |
| `ALERTMANAGER_PORT` | 9093 | Puerto de AlertManager en el host |
| `PUSHGATEWAY_PORT` | 9091 | Puerto de PushGateway en el host |
| `NODE_EXPORTER_PORT` | 9100 | Puerto de Node Exporter en el host |
| `CADVISOR_PORT` | 8080 | Puerto de cAdvisor en el host |

## Configuración

El proyecto utiliza un sistema de plantillas para generar configuraciones:

1. **Plantillas**: Archivos con variables `${VARIABLE}` en `prometheus/` y `grafana/`
2. **Generación**: Script `generate-config.sh` sustituye variables con valores reales
3. **Resultados**: Archivos finales en `generated/` (montados en contenedores)

## Dashboards Disponibles

- **cert-manager**: Monitoreo de certificados SSL/TLS
- **Node Exporter**: Métricas del sistema operativo
- **cAdvisor**: Métricas de contenedores Docker
- **Dashboard General**: Vista combinada de métricas

## Red Docker

Todos los servicios se comunican a través de una red Docker llamada `monitoring`, asegurando comunicación segura y aislada entre servicios.

## Ejecución del Proyecto

### Requisitos Previos
- Docker instalado en el sistema
- Docker Compose disponible

### Paso 1: Configuración Inicial
```bash
# Copiar archivo de variables de entorno
cp .env.sample .env

# Editar los puertos según sea necesario (opcional)
vim .env
```

### Paso 2: Generar Configuraciones
```bash
# Hacer ejecutable el script de generación
chmod +x generate-config.sh

# Generar archivos de configuración con las variables de entorno
./generate-config.sh
```

### Paso 3: Iniciar Servicios
```bash
# Iniciar todos los servicios en modo detached
docker-compose up -d --build
```

### Paso 4: Verificar Estado
```bash
# Verificar que todos los servicios estén en ejecución
docker-compose ps

# Ver logs de algún servicio específico si es necesario
docker-compose logs grafana
```

### Paso 5: Acceder a los Servicios

Una vez iniciados los servicios, podrás acceder a:

- **Grafana**: http://localhost:3000
  - Usuario: `admin`
  - Contraseña: `admin`

- **Prometheus**: http://localhost:9090

- **cAdvisor**: http://localhost:8080

## Comandos Útiles
```bash
# Verificar estado de todos los servicios
docker-compose ps

# Ver logs en tiempo real
docker-compose logs -f

# Detener todos los servicios
docker-compose down

# Reiniciar un servicio específico
docker-compose restart grafana

# Actualizar configuración y reiniciar
./generate-config.sh && docker-compose restart
```

## Actualización de Configuración
Para cambiar los puertos o cualquier configuración:

1. Editar el archivo `.env`
2. Ejecutar `./generate-config.sh` para regenerar configuraciones
3. Reiniciar los servicios con `docker-compose restart`