# n8n — Production (Railway Template)

Deploy a **production-ready [n8n](https://n8n.io)** instance on Railway in one click.
Workflow automation with a **persistent Postgres database**, **HTTPS**, **basic-auth
protected editor**, and a **persistent volume** for binary data and encryption keys.

[![Deploy on Railway](https://railway.com/button.svg)](https://railway.com/new/template)

> Replace the button URL above with your published template URL after publishing.

---

## ✨ What you get

- **n8n** pinned to a stable version (reproducible deploys)
- **PostgreSQL** for durable workflow + execution storage (survives restarts)
- **Persistent volume** mounted at `/home/node/.n8n` (keeps your encryption key & data)
- **HTTPS** out of the box via Railway's public domain
- **Basic auth** on the editor UI
- **Health checks** for zero-downtime deploys

## 🚀 One-click deploy

Click the Deploy button. Railway will:

1. Provision a **Postgres** service.
2. Build and start **n8n** from this repo's `Dockerfile`.
3. Wire the environment variables (see below) automatically.

When it's live, open the generated domain and log in with the basic-auth
credentials shown in the n8n service **Variables** tab.

## ⚙️ Environment variables

All variables are pre-wired in the template. The important ones:

| Variable | Purpose |
|---|---|
| `N8N_ENCRYPTION_KEY` | Encrypts stored credentials. **Auto-generated once — never change it.** |
| `N8N_BASIC_AUTH_USER` / `N8N_BASIC_AUTH_PASSWORD` | Editor UI login |
| `DB_POSTGRESDB_*` | Connection to the bundled Postgres service |
| `WEBHOOK_URL` | Public URL used for incoming webhooks |
| `GENERIC_TIMEZONE` | Default timezone (set to `Asia/Tashkent`) |

Full list with Railway reference syntax: [`.env.example`](./.env.example).

## 📦 Persistent volume

Mount a volume on the n8n service at **`/home/node/.n8n`**. This stores the
encryption key and local files. Without it, regenerating the container would
lose access to saved credentials.

## 🔧 Upgrading n8n

Bump the version tag in the [`Dockerfile`](./Dockerfile) (`FROM n8nio/n8n:X.Y.Z`),
commit, and Railway redeploys automatically.

## 🧰 Optional: queue mode (high volume)

For heavy workloads, add a **Redis** service and run n8n in queue mode with a
separate worker. See [n8n scaling docs](https://docs.n8n.io/hosting/scaling/queue-mode/).

---

## 📝 License

n8n is distributed under the [Sustainable Use License](https://github.com/n8n-io/n8n/blob/master/LICENSE.md).
This template configuration is MIT licensed.
