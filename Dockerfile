# n8n production image for Railway
# Pinned to a specific version for reproducible deploys.
# Bump this tag when you want to ship a new n8n release.
FROM n8nio/n8n:1.97.1

# n8n listens on N8N_PORT (set to Railway's $PORT via a template variable).
# The base image already defines USER node and the correct ENTRYPOINT/CMD,
# so we don't override them — we only document the exposed port.
EXPOSE 5678
