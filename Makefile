
CONFIG = $(HOME)/Caddyfile

.PHONY: help \
	caddy-start caddy-stop caddy-reload caddy-restart caddy-status caddy-validate caddy-format \
	pm2-start pm2-stop pm2-restart pm2-reload pm2-status pm2-logs pm2-monit start-debian

# Debian
start-debian:
	proot-distro login debian

# Help
help:
	@echo "Server Management Commands"
	@echo ""
	@echo "Caddy:"
	@echo "  make caddy-start       Start Caddy"
	@echo "  make caddy-stop        Stop Caddy"
	@echo "  make caddy-reload      Reload Caddy configuration"
	@echo "  make caddy-restart     Restart Caddy"
	@echo "  make caddy-status      Check Caddy status"
	@echo "  make caddy-validate    Validate Caddy configuration"
	@echo "  make caddy-format      Format Caddyfile"
	@echo ""
	@echo "PM2:"
	@echo "  make pm2-start         Resurrect saved PM2 processes"
	@echo "  make pm2-stop          Stop all PM2 processes"
	@echo "  make pm2-restart       Restart all PM2 processes"
	@echo "  make pm2-reload        Reload all PM2 processes"
	@echo "  make pm2-status        Show PM2 status"
	@echo "  make pm2-logs          Show PM2 logs"
	@echo "  make pm2-monit         Open PM2 monitoring"

# Caddy
caddy-start:
	caddy start --config $(CONFIG)

caddy-stop:
	caddy stop

caddy-reload:
	caddy reload --config $(CONFIG)

caddy-restart: caddy-stop caddy-start

caddy-status:
	@pgrep -a caddy || echo "caddy is not running"

caddy-validate:
	caddy validate --config $(CONFIG)

caddy-format:
	caddy fmt --overwrite ~/Caddyfile

# PM2
pm2-start:
	pm2 resurrect

pm2-stop:
	pm2 stop all

pm2-restart:
	pm2 restart all

pm2-reload:
	pm2 reload all

pm2-status:
	pm2 status

pm2-logs:
	pm2 logs

pm2-monit:
	pm2 monit
