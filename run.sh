
#!/usr/bin/with-contenv bashio

export HASS_PORT=$(bashio::core.port)
export EXPOSED_PORT=$(bashio::app.port "8099/tcp")

echo "Starting Fusion..."

node server.js
