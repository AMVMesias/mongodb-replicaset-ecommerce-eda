#!/bin/bash

# Script de utilidades para el proyecto MongoDB
# Uso: ./manage_project.sh [comando]

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

print_header() {
    echo -e "${GREEN}================================${NC}"
    echo -e "${GREEN}  MongoDB Replica Set Manager${NC}"
    echo -e "${GREEN}================================${NC}"
}

print_usage() {
    echo "Uso: $0 [comando]"
    echo ""
    echo "Comandos disponibles:"
    echo "  start     - Iniciar el cluster MongoDB"
    echo "  stop      - Detener el cluster MongoDB"
    echo "  status    - Ver estado del cluster"
    echo "  logs      - Ver logs del cluster"
    echo "  clean     - Limpiar volúmenes y reiniciar"
    echo "  connect   - Conectar al nodo primario"
    echo "  install   - Instalar dependencias Python"
    echo "  notebook  - Iniciar Jupyter Notebook"
    echo "  help      - Mostrar esta ayuda"
}

start_cluster() {
    echo -e "${YELLOW}🚀 Iniciando cluster MongoDB...${NC}"
    docker-compose up -d
    
    echo -e "${YELLOW}⏳ Esperando inicialización del replica set...${NC}"
    sleep 30
    
    echo -e "${GREEN}✅ Cluster iniciado${NC}"
    echo -e "${GREEN}📋 Servicios disponibles:${NC}"
    echo "   • MongoDB Primary: localhost:27020"
    echo "   • MongoDB Secondary 1: localhost:27021" 
    echo "   • MongoDB Secondary 2: localhost:27022"
    echo "   • MongoDB Web UI: http://localhost:8081"
}

stop_cluster() {
    echo -e "${YELLOW}🛑 Deteniendo cluster MongoDB...${NC}"
    docker-compose down
    echo -e "${GREEN}✅ Cluster detenido${NC}"
}

check_status() {
    echo -e "${YELLOW}📊 Estado del cluster:${NC}"
    docker-compose ps
    
    echo -e "\n${YELLOW}🔌 Verificando conectividad:${NC}"
    docker exec -it mongo-primary mongosh --eval "rs.status()" 2>/dev/null || echo "❌ Cluster no disponible"
}

show_logs() {
    echo -e "${YELLOW}📄 Logs del cluster:${NC}"
    docker-compose logs --tail=50 -f
}

clean_reset() {
    echo -e "${RED}⚠️  ATENCIÓN: Esto eliminará todos los datos${NC}"
    read -p "¿Continuar? (y/N): " confirm
    
    if [[ $confirm =~ ^[Yy]$ ]]; then
        echo -e "${YELLOW}🧹 Limpiando volúmenes...${NC}"
        docker-compose down -v
        docker volume prune -f
        echo -e "${GREEN}✅ Limpieza completada${NC}"
    else
        echo -e "${GREEN}❌ Operación cancelada${NC}"
    fi
}

connect_primary() {
    echo -e "${YELLOW}🔌 Conectando al nodo primario...${NC}"
    # Despliegue actual: sin autenticación. Si añades usuarios, usa -u/-p y --authenticationDatabase
    docker exec -it mongo-primary mongosh
}

install_dependencies() {
    echo -e "${YELLOW}📦 Instalando dependencias Python...${NC}"
    
    # Verificar si pip está disponible
    if ! command -v pip &> /dev/null; then
        echo -e "${RED}❌ pip no encontrado${NC}"
        exit 1
    fi
    
    echo "Instalando librerías..."
    pip install pandas matplotlib seaborn pymongo jupyter numpy docker-compose
    
    echo -e "${GREEN}✅ Dependencias instaladas${NC}"
}

start_notebook() {
    echo -e "${YELLOW}📓 Iniciando Jupyter Notebook...${NC}"
    
    # Verificar si jupyter está disponible
    if ! command -v jupyter &> /dev/null; then
        echo -e "${RED}❌ Jupyter no encontrado. Ejecuta: pip install jupyter${NC}"
        exit 1
    fi
    
    echo -e "${GREEN}🌐 Abriendo notebook en el navegador...${NC}"
    jupyter notebook EDA_MongoDB_Replicacion.ipynb
}

# Función principal
main() {
    print_header
    
    case "${1:-help}" in
        "start")
            start_cluster
            ;;
        "stop")
            stop_cluster
            ;;
        "status")
            check_status
            ;;
        "logs")
            show_logs
            ;;
        "clean")
            clean_reset
            ;;
        "connect")
            connect_primary
            ;;
        "install")
            install_dependencies
            ;;
        "notebook")
            start_notebook
            ;;
        "help"|*)
            print_usage
            ;;
    esac
}

# Ejecutar función principal con argumentos
main "$@"
