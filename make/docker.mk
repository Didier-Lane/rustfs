COMPOSE_PROJECT_NAME		?= rustfs

# https://hub.docker.com/r/rustfs/rustfs
RUSTFS_VERSION				?= 1.0.7
RUSTFS_DIGEST				?= sha256:d56a18b722567850f35bb11f9767d145809e5a98548d4fd3b20fd77318db8774

# Docker container restart policy
RESTART_POLICY				?= unless-stopped

RUSTFS_OBS_LOGGER_LEVEL		?= info

RUSTFS_REGION				?= eu-west-3

RUSTFS_ACCESS_KEY			?= $(shell $(random_hash))
RUSTFS_SECRET_KEY			?= $(shell $(random_hash))

ifndef RUSTFS_TLS_KEY
$(error variable RUSTFS_TLS_KEY is undefined)
endif

ifndef RUSTFS_TLS_CERT
$(error variable RUSTFS_TLS_CERT is undefined)
endif

.PHONY: config
config: # 🐋 Renders the Docker Compose file
	docker compose config

.PHONY: up
up: # 🐋 Runs The RustFS container
	docker compose up --detach

.PHONY: down
down: # 🐋 Stops The RustFS container
	docker compose down $(ARGS)

PHONY: destroy
destroy: # 🐋 Removes The RustFS container and volumes
	$(MAKE) down ARGS=--volumes
