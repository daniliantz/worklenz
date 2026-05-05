#!/bin/sh
# Generate env-config.js with runtime environment variables.
cat > /app/build/env-config.js << ENVEOF
window.VITE_API_URL = "${VITE_API_URL}";
window.VITE_SOCKET_URL = "${VITE_SOCKET_URL}";
window.VITE_APP_TITLE = "${VITE_APP_TITLE:-Worklenz}";
window.VITE_APP_ENV = "${VITE_APP_ENV:-production}";
window.VITE_ENABLE_RECAPTCHA = "${VITE_ENABLE_RECAPTCHA:-false}";
window.VITE_RECAPTCHA_SITE_KEY = "${VITE_RECAPTCHA_SITE_KEY:-}";
window.VITE_ENABLE_GOOGLE_LOGIN = "${VITE_ENABLE_GOOGLE_LOGIN:-false}";
window.VITE_ENABLE_SURVEY_MODAL = "${VITE_ENABLE_SURVEY_MODAL:-false}";
ENVEOF
