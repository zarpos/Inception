# docker-compose down
# docker-compose build
# docker-compose up -d

NAME = Inception

all: dirs build

dirs:
	@mkdir -p /home/$(USER)/data/wp_database
	@mkdir -p /home/$(USER)/data/wp_website
	@chmod -R 755 /home/$(USER)/data/ 2>/dev/null || true

build:
	@docker-compose -f srcs/docker-compose.yml build

up:
	@docker-compose -f srcs/docker-compose.yml up -d

down:
	@docker-compose -f srcs/docker-compose.yml down

clean:
	@echo "🗑️  Parando contenedores..."
	@docker-compose -f srcs/docker-compose.yml down -v --remove-orphans 2>/dev/null || true
	@echo "🧹 Limpiando Docker..."
	@docker system prune -a -f --volumes 2>/dev/null || true
	@docker builder prune -a -f 2>/dev/null || true
	@echo "📁 Eliminando directorios de datos..."
	@sudo rm -rf /home/$(USER)/data 2>/dev/null || true
	@echo "✅ Limpieza completa terminada"

re: down build up
