#!/data/data/com.termux/files/usr/bin/bash
set -e

deploy_playnine() {
  echo "Deploying PlayNine..."
  cd ~/Developer/play-nine
  git pull
  pnpm install --frozen-lockfile
  NODE_OPTIONS=--max-old-space-size=1024 make phone-build
  pm2 restart playnine
}

deploy_termux_server() {
  echo "Deploying Termux Server..."
  cd ~/Developer/termux-server
  git pull
  make install
  NODE_OPTIONS=--max-old-space-size=1024 make build
  pm2 restart TurmuxServer
}

deploy_dashboard_server() {
  echo "Deploying Dashboard Server..."
  cd ~/Developer/dashboard-termux
  git pull
  make install
  NODE_OPTIONS=--max-old-space-size=1024 make build
  pm2 restart dashboard
}

choice="$1"

if [ -z "$choice" ]; then
  echo "Which one do you want to deploy?"
  echo "  1) playnine"
  echo "  2) termux-server"
  echo "  3) dashboard-server"
  echo "  4) both"
  read -p "Enter 1, 2, 3 or 4: " choice
fi

case "$choice" in
  1|playnine)       deploy_playnine ;;
  2|termux-server)  deploy_termux_server ;;
  3|dashboard-server) deploy_dashboard_server ;;
  4|both)           deploy_playnine; deploy_termux_server; deploy_dashboard_server ;;
  *) echo "Invalid choice: $choice"; exit 1 ;;
esac

echo "Deployed"
