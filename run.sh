
#!/command/with-contenv bashio

export EXPOSED_PORT="$(bashio::app.port 8099)"
export HASS_PORT="$(bashio::app.ingress_port)"

echo "Starting Fusion..."
echo "EXPOSED_PORT: ${EXPOSED_PORT}"
echo "HASS_PORT: ${HASS_PORT}"
echo "ADDON: ${ADDON}"

exec node server.js
