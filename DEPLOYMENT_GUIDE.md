# Cloudflare Dashboard Deployment Guide for Jits Labs Website

## Method 1: Direct Dashboard Upload (Easiest)

### Step 1: Prepare a ZIP file
1. Go to your project folder locally
2. Create a ZIP file containing:
   - `public/` folder (with index.html, 404.html, favicon.svg)
   - `src/` folder (with worker.js)
   - `wrangler.toml`

### Step 2: Deploy via Cloudflare Dashboard
1. Go to https://dash.cloudflare.com
2. Click **Workers & Pages** in the left sidebar
3. Click **Create Application**
4. Select **Workers** tab
5. Click **Create Worker**
6. Give it a name: `jitslabs-website`
7. Click **Deploy**

### Step 3: Configure the Worker
1. After deployment, click **Edit Code**
2. Delete the default code
3. Copy and paste the content from `src/worker.js`
4. Click **Save and Deploy**

### Step 4: Add Static Assets
Unfortunately, the dashboard UI doesn't directly support the new Workers Static Assets feature. You'll need to use Wrangler CLI for full functionality.

---

## Method 2: Using Wrangler CLI (Recommended)

This is the proper way to deploy with all features including static assets.

### Prerequisites
```bash
# Install Node.js (if not already installed)
# Download from: https://nodejs.org/

# Install Wrangler globally
npm install -g wrangler
```

### Step 1: Authenticate
```bash
wrangler login
```
This will open a browser window to authenticate with Cloudflare.

### Step 2: Navigate to Project
```bash
cd /path/to/jitslabs-website
```

### Step 3: Deploy
```bash
# Deploy to production
wrangler deploy

# Or deploy to staging
wrangler deploy --env staging
```

### Step 4: View Your Site
After deployment, Wrangler will display URLs like:
- Production: `https://jitslabs-website.YOUR_SUBDOMAIN.workers.dev`
- Or your custom domain if configured

---

## Method 3: GitHub Integration (Best for CI/CD)

### Step 1: Create a GitHub Repository
1. Create a new repository on GitHub
2. Push your code:
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/jitslabs-website.git
git push -u origin main
```

### Step 2: Connect to Cloudflare Pages
1. Go to https://dash.cloudflare.com
2. Click **Workers & Pages**
3. Click **Create Application**
4. Select **Pages** tab
5. Click **Connect to Git**
6. Select your GitHub repository
7. Configure build settings:
   - **Build command**: (leave empty for Workers)
   - **Build output directory**: `public`
8. Click **Save and Deploy**

### Step 3: Configure Worker
After the initial deployment:
1. Go to **Settings** > **Functions**
2. Upload or paste your `worker.js` code
3. Save and redeploy

---

## Adding a Custom Domain

### Via Dashboard:
1. Go to your Worker in the Cloudflare Dashboard
2. Click **Triggers** tab
3. Click **Add Custom Domain**
4. Enter your domain: `jitslabs.org` or `www.jitslabs.org`
5. Click **Add Domain**

**Note:** Your domain must be already added to Cloudflare DNS for this to work.

### Via Wrangler:
Uncomment these lines in `wrangler.toml`:
```toml
[[routes]]
pattern = "jitslabs.org"
custom_domain = true

[[routes]]
pattern = "www.jitslabs.org"
custom_domain = true
```

Then deploy:
```bash
wrangler deploy
```

---

## Environment Variables

### Via Dashboard:
1. Go to your Worker
2. Click **Settings** > **Variables**
3. Add variables:
   - `SITE_NAME`: Jits Labs
   - `ENVIRONMENT`: production
4. Click **Save**

### Via Wrangler:
Already configured in `wrangler.toml`:
```toml
[vars]
SITE_NAME = "Jits Labs"
ENVIRONMENT = "production"
```

---

## Monitoring & Logs

### Real-time Logs:
```bash
wrangler tail
```

### Via Dashboard:
1. Go to your Worker
2. Click **Logs** tab
3. View real-time or historical logs

---

## Testing Endpoints

After deployment, test these endpoints:

```bash
# Health check
curl https://your-worker.workers.dev/health

# API status
curl https://your-worker.workers.dev/api/status

# robots.txt
curl https://your-worker.workers.dev/robots.txt
```

---

## Troubleshooting

### Issue: "Static assets not loading"
- Make sure `public/` folder exists with all files
- Verify `wrangler.toml` has correct `[assets]` configuration
- Try: `wrangler deploy --compatibility-date=2025-01-02`

### Issue: "Worker not updating"
- Clear Cloudflare cache
- Wait 1-2 minutes for global propagation
- Check you're deploying to the right environment

### Issue: "Custom domain not working"
- Verify domain is in Cloudflare
- Check DNS records are properly configured
- Ensure SSL/TLS is set to "Full" or "Full (strict)"

---

## Quick Command Reference

```bash
# Deploy to production
wrangler deploy

# Deploy to staging
wrangler deploy --env staging

# Local development
wrangler dev

# View logs
wrangler tail

# List deployments
wrangler deployments list

# Delete worker
wrangler delete
```

---

## Support

If you encounter issues:
1. Check Cloudflare Workers documentation: https://developers.cloudflare.com/workers/
2. View wrangler.toml configuration
3. Check worker logs in the dashboard
4. Verify all files are in the correct locations

---

**Pro Tip:** For the best experience with Workers Static Assets, use Wrangler CLI. The dashboard UI has limited support for this newer feature.
