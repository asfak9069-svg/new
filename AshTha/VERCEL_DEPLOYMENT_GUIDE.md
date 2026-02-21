# 🚀 Deploying to Vercel - Complete Guide

## ⚠️ Important: Vercel Limitations

Your friend might be using PHP on Vercel, but there are critical limitations:

### What Vercel Supports:
- ✅ PHP files (with vercel-php runtime)
- ✅ Static files (HTML, CSS, JS)
- ✅ Serverless functions

### What Vercel DOESN'T Support:
- ❌ MySQL databases (no persistent database)
- ❌ File uploads (no persistent storage)
- ❌ Session storage (serverless = stateless)

### What This Means for Your Website:
- ✅ Frontend pages will work (story, reasons, letters, anniversary, future)
- ❌ Admin panel won't work (needs database)
- ❌ Photo gallery won't work (needs database)
- ❌ Photo uploads won't work (no persistent storage)

---

## 🎯 Two Options for Vercel

### Option 1: Static Version (No Database)
Deploy only the frontend, hardcode photos, no admin panel.

### Option 2: Use External Database (Complex)
Use services like:
- PlanetScale (free MySQL)
- Supabase (free PostgreSQL)
- MongoDB Atlas (free NoSQL)

---

## 📋 Option 1: Deploy Static Version to Vercel

This will work but you'll lose:
- ❌ Admin panel
- ❌ Dynamic photo gallery
- ❌ Database features

### Step 1: Create vercel.json

I already created this file for you: `vercel.json`

### Step 2: Remove Database Dependencies

You need to:
1. Use `gallery.html` instead of `gallery.php`
2. Remove admin panel
3. Hardcode all content

### Step 3: Deploy to Vercel

**Via Vercel CLI:**
```bash
npm install -g vercel
cd C:\xampp\htdocs\AshTha
vercel
```

**Via Vercel Website:**
1. Go to: https://vercel.com/
2. Click "Add New Project"
3. Import from Git or upload folder
4. Deploy

---

## 📋 Option 2: Use External Database (Recommended)

This keeps all features working!

### Step 1: Create Free Database on PlanetScale

**Why PlanetScale?**
- Free MySQL database
- Works with Vercel
- 5GB storage free
- No credit card needed

**Setup:**
1. Go to: https://planetscale.com/
2. Sign up (free)
3. Create new database: `ashtha_love`
4. Get connection details

### Step 2: Update Database Config

Create a new file: `db/config_vercel.php`

```php
<?php
// PlanetScale connection for Vercel
$host = 'aws.connect.psdb.cloud';
$dbname = 'your_database_name';
$username = 'your_username';
$password = 'your_password';

// SSL connection required for PlanetScale
$conn = mysqli_init();
mysqli_ssl_set($conn, NULL, NULL, NULL, NULL, NULL);
mysqli_real_connect(
    $conn,
    $host,
    $username,
    $password,
    $dbname,
    3306,
    NULL,
    MYSQLI_CLIENT_SSL
);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}

$conn->set_charset("utf8mb4");
?>
```

### Step 3: Import Database to PlanetScale

1. In PlanetScale dashboard, open your database
2. Click "Console" tab
3. Copy content from `ashtha_love.sql`
4. Paste and execute

### Step 4: Update vercel.json

```json
{
  "version": 2,
  "builds": [
    {
      "src": "*.php",
      "use": "vercel-php@0.6.0"
    },
    {
      "src": "admin/*.php",
      "use": "vercel-php@0.6.0"
    }
  ],
  "routes": [
    {
      "src": "/(.*\\.php)",
      "dest": "/$1"
    },
    {
      "src": "/(.*)",
      "dest": "/$1"
    }
  ],
  "env": {
    "DB_HOST": "@db_host",
    "DB_NAME": "@db_name",
    "DB_USER": "@db_user",
    "DB_PASS": "@db_pass"
  }
}
```

### Step 5: Add Environment Variables in Vercel

1. Go to Vercel dashboard
2. Select your project
3. Go to Settings → Environment Variables
4. Add:
   - `DB_HOST` = your PlanetScale host
   - `DB_NAME` = your database name
   - `DB_USER` = your username
   - `DB_PASS` = your password

### Step 6: Deploy

```bash
vercel --prod
```

---

## 🚨 The File Upload Problem

Even with external database, **file uploads won't work on Vercel** because:
- Vercel is serverless (no persistent file system)
- Uploaded files disappear after deployment

### Solution: Use Cloud Storage

You need to use:
- **Cloudinary** (free image hosting)
- **AWS S3** (free tier)
- **Imgur API** (free)

This requires code changes to upload to cloud instead of local server.

---

## 💡 My Honest Recommendation

### For Your Use Case:

**Use InfinityFree instead of Vercel**

Here's why:

| Feature | Vercel | InfinityFree |
|---------|--------|--------------|
| Setup Complexity | Complex | Simple |
| Database | Need external service | Built-in MySQL |
| File Uploads | Need cloud storage | Works directly |
| Admin Panel | Complex setup | Works immediately |
| Time to Deploy | 2-3 hours | 30 minutes |
| Cost | Free (but complex) | Free (simple) |

### Vercel is Great For:
- Static websites
- Next.js apps
- Node.js backends
- React/Vue apps

### InfinityFree is Great For:
- PHP + MySQL websites
- Traditional LAMP stack
- File uploads
- Your exact use case! ✅

---

## 🎯 Quick Decision Guide

**Choose Vercel if:**
- You want to learn serverless architecture
- You're willing to setup external database
- You're willing to setup cloud storage
- You have 2-3 hours for setup

**Choose InfinityFree if:**
- You want it working in 30 minutes
- You want everything to work as-is
- You don't want to change code
- You want simple deployment

---

## 🚀 If You Still Want Vercel

I can help you:
1. Setup PlanetScale database
2. Convert file uploads to Cloudinary
3. Update all PHP files for serverless
4. Configure Vercel properly

But this will take 2-3 hours and require significant code changes.

---

## ✅ Recommended: InfinityFree in 30 Minutes

Follow: `SIMPLE_INFINITYFREE_GUIDE.md`

Everything works perfectly without any code changes!

---

## 📞 Your Choice

Tell me what you want to do:

**Option A**: Deploy to Vercel (2-3 hours, complex setup)
- I'll help you setup PlanetScale
- Convert to cloud storage
- Update all code

**Option B**: Deploy to InfinityFree (30 minutes, simple)
- Follow the simple guide
- Everything works as-is
- No code changes needed

Which option do you prefer?
