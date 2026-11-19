# Projektvariabler
APP_NAME := gohockey261020
BUILD_DIR := bin
DOCKER_IMAGE := $(APP_NAME):latest

# Hämta nuvarande git-commit (om git används) för taggning
GIT_COMMIT := $(shell git rev-parse --short HEAD 2>/dev/null || echo "dev")

.PHONY: all build test docker clean help

# Standardtarget: kör tester och bygger binären
all: test build

## build: Kompilerar Go-applikationen till bin/$(APP_NAME)
build:
	@echo "Bygger $(APP_NAME)..."
	@mkdir -p $(BUILD_DIR)
	go build -ldflags="-s -w" -o $(BUILD_DIR)/$(APP_NAME) .
## test: Kör samtliga enhetstester med race-detektering
test:
	@echo "Kör tester..."
	go test 

## docker: Bygger en Docker-image för projektet
docker:
	@echo "Bygger Docker-image $(DOCKER_IMAGE)..."
	docker build -t $(DOCKER_IMAGE) -t $(APP_NAME):$(GIT_COMMIT) .

## clean: Tar bort byggda binärer och rensar test-cache
clean:
	@echo "Rensar byggfiler..."
	rm -rf $(BUILD_DIR)
	go clean -testcache

## help: Visar tillgängliga kommandon
help:
	@grep -E '^## ' $(MAKEFILE_LIST) | sed 's/## //' | column -t -s ':'