CONFIG = $(HOME)/Caddyfile

.PHONY: caddy-start caddy-stop caddy-reload caddy-restart caddy-status

caddy-start:
	caddy start --config $(CONFIG)

caddy-stop:
	caddy stop

caddy-reload:
	caddy reload --config $(CONFIG)

caddy-restart: caddy-stop caddy-start

caddy-status:
	@pgrep -a caddy || echo "caddy is not running"
