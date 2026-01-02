# Jits Labs Website

A modern, distinctive website for Jits Labs — an innovation studio based in Namibia. Built with Cloudflare Workers for edge performance and deep configuration capabilities.

## 🏗️ Architecture

This project uses **Cloudflare Workers with Static Assets** for:
- ⚡ Edge-first performance (sub-50ms response times globally)
- 🔒 Built-in security headers
- 🌐 Custom API endpoints at the edge
- 📊 Real-time observability
- 🔄 Automatic deployments via GitHub

## 📁 Project Structure

```
jitslabs-website/
├── public/                 # Static assets (served by Workers)
│   ├── index.html         # Main landing page
│   ├── 404.html           # Custom 404 page
│   ├── favicon.svg        # Site favicon
│   ├── _headers           # Custom HTTP headers
│   └── _redirects         # URL redirects
├── src/
│   └── worker.js          # Cloudflare Worker script
├── wrangler.toml          # Wrangler configuration
├── package.json           # Project dependencies
└── README.md              # This file
```

## 🚀 Quick Start

### Prerequisites

- [Node.js](https://nodejs.org/) (v18 or later)
- [Wrangler CLI](https://developers.cloudflare.com/workers/wrangler/install-and-update/)
- [Cloudflare Account](https://dash.cloudflare.com/sign-up)

### Installation

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/jitslabs-website.git
cd jitslabs-website

# Install dependencies
npm install

# Login to Cloudflare
npx wrangler login
```

### Local Development

```bash
# Start local development server
npm run dev
```

This starts a local server at `http://localhost:8787` with hot reload.

### Deployment

```bash
# Deploy to production
npm run deploy

# Deploy to staging
npm run deploy:staging
```

## ⚙️ Configuration

### wrangler.toml

The `wrangler.toml` file contains all configuration:

```toml
# Basic settings
name = "jitslabs-website"
main = "src/worker.js"
compatibility_date = "2025-01-02"

# Static assets
[assets]
directory = "./public"
binding = "ASSETS"

# Custom domain (uncomment when ready)
# [[routes]]
# pattern = "jitslabs.org"
# custom_domain = true
```

### Adding a Custom Domain

1. Ensure your domain is added to Cloudflare
2. Uncomment the routes section in `wrangler.toml`:
   ```toml
   [[routes]]
   pattern = "jitslabs.org"
   custom_domain = true
   ```
3. Deploy: `npm run deploy`

### Environment Variables

Set environment-specific variables in `wrangler.toml`:

```toml
[vars]
SITE_NAME = "Jits Labs"
ENVIRONMENT = "production"

[env.staging.vars]
ENVIRONMENT = "staging"
```

Or use secrets for sensitive data:

```bash
npx wrangler secret put API_KEY
```

## 🔧 Worker Features

The Worker (`src/worker.js`) provides:

### Security Headers
All responses include security headers:
- `X-Content-Type-Options: nosniff`
- `X-Frame-Options: DENY`
- `Content-Security-Policy`
- And more...

### API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/health` | GET | Health check with edge info |
| `/api/status` | GET | Site status |
| `/api/contact` | POST | Contact form handler |

### Edge Information
Each response includes `X-Edge-Location` header showing which Cloudflare datacenter served the request.

## 📊 Monitoring

View real-time logs:

```bash
npm run tail
```

Or in the Cloudflare Dashboard:
1. Go to Workers & Pages
2. Select your Worker
3. Click "Logs"

## 🎨 Design System

### Colors
- **Background**: `#0D0D0D` (primary), `#161616` (secondary)
- **Text**: `#FAFAFA` (primary), `#888` (secondary)
- **Accent Lime**: `#CDFF00`
- **Accent Coral**: `#FF6B4A`
- **Accent Blue**: `#4A9EFF`

### Typography
- **Display**: Syne (headers, emphasis)
- **Mono**: Space Mono (body, code)

## 🔄 CI/CD with GitHub Actions

Create `.github/workflows/deploy.yml`:

```yaml
name: Deploy to Cloudflare Workers

on:
  push:
    branches: [main]

jobs:
  deploy:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
      - run: npm install
      - run: npm run deploy
        env:
          CLOUDFLARE_API_TOKEN: ${{ secrets.CLOUDFLARE_API_TOKEN }}
```

Add your `CLOUDFLARE_API_TOKEN` to GitHub Secrets.

## 📝 License

MIT License - see [LICENSE](LICENSE) for details.

## 📧 Contact

**Jits Labs**  
📍 Ongwediva, Namibia  
📧 jits.namibia@gmail.com

---

Built with ❤️ by Jits Labs • Powered by Cloudflare Workers
