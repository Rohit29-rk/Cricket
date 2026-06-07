# Cricket App Deployment Guide

## 🔴 Current Issues Found

### 1. NewsData API - Page Parameter Error
- **Error**: `page=0` is invalid (should start from 1)
- **Location**: `src/component/News.js`
- **Fix**: Change initial page from 0 to 1

### 2. Cricket API - No data today
- The API might not have data for today's date
- This is normal; will show data when matches are available

---

## ✅ FREE Hosting Options (Since Heroku is Closed)

### **Option 1: Vercel (RECOMMENDED - Easiest)**
- **Cost**: Free tier available
- **Perfect for**: React apps
- **Steps**:
  ```bash
  npm install -g vercel
  vercel
  # Follow prompts, connect your GitHub (or deploy directly)
  ```
- **Website**: https://vercel.com

### **Option 2: Netlify**
- **Cost**: Free tier available
- **Perfect for**: Static React builds
- **Steps**:
  ```bash
  npm run build
  # Drag & drop 'build' folder to Netlify
  # OR use Netlify CLI:
  npm install -g netlify-cli
  netlify deploy --prod --dir=build
  ```
- **Website**: https://netlify.com

### **Option 3: Railway**
- **Cost**: $5/month free credits (enough for small apps)
- **Perfect for**: React + backend (if needed later)
- **Steps**: Connect GitHub, auto-deploys on push
- **Website**: https://railway.app

### **Option 4: Render**
- **Cost**: Free tier available
- **Perfect for**: Static React sites
- **Steps**: Connect GitHub repo, auto-deploys
- **Website**: https://render.com

### **Option 5: AWS Amplify**
- **Cost**: Free tier (12 months)
- **Perfect for**: Production-grade apps
- **Steps**: Connect GitHub, auto-deploys
- **Website**: https://aws.amazon.com/amplify/

---

## 📋 Steps to Deploy

### **Before Deployment - Fix API Issues**
1. Update NewsData API pagination (start from page 1)
2. Use environment variables for API keys (never commit secrets!)
3. Run `npm run build` to verify build succeeds

### **Recommended: Deploy to Vercel**

**Step 1**: Install Vercel CLI
```bash
npm install -g vercel
```

**Step 2**: Deploy
```bash
cd d:\cric
vercel
```

**Step 3**: Follow prompts
- Link to GitHub (optional but recommended)
- Choose project name
- Vercel will auto-detect React + build settings

**Step 4**: Set Environment Variables (if using API keys)
- Go to Vercel Dashboard → Project Settings → Environment Variables
- Add your API keys there (don't hardcode in source)

---

## 🔑 Important: Secure Your API Keys

### Current Issue ⚠️
Your API keys are **hardcoded** in the source code:
- `a13885e6f8mshb6863976f9c74dcp15ff38jsnd774e276b914` (Cricket API)
- `pub_3058bcd099932c95931004aa8f87093ede70` (NewsData API)

### Solution: Use Environment Variables
1. Create `.env.local` (for local development)
2. Create environment variables in your hosting platform
3. Access with `process.env.REACT_APP_*`

**Example**:
```
REACT_APP_CRICKET_API_KEY=your_key_here
REACT_APP_NEWS_API_KEY=your_key_here
```

---

## 📱 Local Testing

To test locally before deployment:
```bash
cd d:\cric
npm install
npm start
# Should start on http://localhost:3000
```

---

## ⚡ Quick Deployment Checklist

- [ ] Fix NewsData API pagination (page starts from 1)
- [ ] Move API keys to environment variables
- [ ] Run `npm run build` successfully
- [ ] Create account on Vercel/Netlify
- [ ] Deploy using CLI or GitHub connection
- [ ] Test all routes (/, /recent, /upcoming, /news)
- [ ] Verify APIs are responding
