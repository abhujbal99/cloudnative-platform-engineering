.PHONY: install test run build docker-build kind-create kind-delete terraform-fmt terraform-validate

install:
	python3 -m pip install -r app/requirements.txt -r app/requirements-dev.txt

test:
	PYTHONPATH=app pytest -q app/tests

run:
	PYTHONPATH=app python3 app/main.py

build:
	docker build -t platform-demo-api:dev app

docker-build: build

kind-create:
	kind create cluster --name platform-lab --config kubernetes/kind-config.yaml

kind-delete:
	kind delete cluster --name platform-lab

terraform-fmt:
	terraform -chdir=terraform fmt -recursive

terraform-validate:
	terraform -chdir=terraform init -backend=false
	terraform -chdir=terraform validate
