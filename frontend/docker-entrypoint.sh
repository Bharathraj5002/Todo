#!/bin/sh

# Replace API URL in config.json with the environment variable
if [ -n "$REACT_APP_API_URL" ]; then
  echo "Writing runtime config with REACT_APP_API_URL=$REACT_APP_API_URL"
  cat <<EOF > /usr/share/nginx/html/config/config.json
{
  "REACT_APP_API_URL": "$REACT_APP_API_URL"
}
EOF
fi

# Start nginx
exec "$@"
