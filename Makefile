.PHONY: backend frontend test docker-up
backend:
	bash scripts/run_backend.sh
frontend:
	bash scripts/run_frontend.sh
test:
	pytest -q
docker-up:
	docker compose -f docker/docker-compose.yml up --build
