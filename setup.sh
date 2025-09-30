# ========================================
# 🚀 SETUP COMPLET REAL ESTATE APP
# ========================================

# ========================================
# ÉTAPE 1 : CRÉER LA STRUCTURE PRINCIPALE
# ========================================

# Créer le dossier principal
mkdir real-estate-app
cd real-estate-app

# Initialiser Git
git init
echo "node_modules/" > .gitignore
echo ".env" >> .gitignore
echo "dist/" >> .gitignore
echo "build/" >> .gitignore
echo "logs/" >> .gitignore
echo "uploads/" >> .gitignore

# ========================================
# ÉTAPE 2 : CRÉER LE BACKEND
# ========================================

# Créer structure backend
mkdir -p backend/src/{config,models,controllers,routes,middleware,services,validators,utils,socket,jobs,seeders}
mkdir -p backend/{uploads/{properties,documents,avatars,chat},logs}

cd backend

# Initialiser npm
npm init -y

# Installer dépendances backend
npm install express mongoose dotenv cors helmet express-rate-limit
npm install bcryptjs jsonwebtoken express-validator
npm install socket.io redis bull
npm install nodemailer twilio
npm install multer cloudinary
npm install stripe
npm install winston morgan
npm install compression

# Installer dev dependencies
npm install -D nodemon

cd ..

# ========================================
# ÉTAPE 3 : CRÉER LE FRONTEND
# ========================================

# Créer l'app React frontend
npx create-react-app frontend

cd frontend

# Installer dépendances frontend
npm install axios redux react-redux @reduxjs/toolkit
npm install react-router-dom
npm install socket.io-client
npm install react-toastify
npm install formik yup
npm install @mui/material @emotion/react @emotion/styled
npm install @mui/icons-material
npm install recharts
npm install date-fns
npm install react-dropzone
npm install jwt-decode

# Créer structure frontend
mkdir -p src/{api,assets/{images,icons,fonts},components/{common/{Header,Footer,Sidebar,Navbar,Loader,Modal,Button},properties,rentals,contracts,payments,maintenance,chat,notifications,reviews,documents,dashboard},pages/{auth,properties,rentals,contracts,payments,maintenance,chat,profile,dashboard,documents,notifications,reviews},routes,store,reducers,actions,hooks,utils,services,context}

cd ..

# ========================================
# ÉTAPE 4 : CRÉER L'ADMIN DASHBOARD
# ========================================

# Créer l'app React admin
npx create-react-app admin-dashboard

cd admin-dashboard

# Installer dépendances admin
npm install axios redux react-redux @reduxjs/toolkit
npm install react-router-dom
npm install react-admin
npm install @mui/material @emotion/react @emotion/styled
npm install @mui/icons-material
npm install recharts
npm install date-fns
npm install react-toastify

# Créer structure admin
mkdir -p src/{components/{layout,dashboard,users,properties,payments,reports,settings},pages/{dashboard,users,properties,contracts,payments,maintenance,reports,settings},api,store,routes,utils}

cd ..

# ========================================
# ÉTAPE 5 : CRÉER LES DOSSIERS PARTAGÉS
# ========================================

mkdir -p shared/{types,constants,utils}
mkdir -p docs

# ========================================
# ÉTAPE 6 : CRÉER LES FICHIERS .ENV
# ========================================

# Backend .env
cat > backend/.env << 'EOF'
# Server
NODE_ENV=development
PORT=5000
API_VERSION=v1

# Database
MONGODB_URI=mongodb://localhost:27017/real-estate-app

# JWT
JWT_SECRET=your_super_secret_jwt_key_change_this
JWT_EXPIRE=7d
JWT_REFRESH_SECRET=your_refresh_token_secret
JWT_REFRESH_EXPIRE=30d

# Redis
REDIS_HOST=localhost
REDIS_PORT=6379

# Cloudinary
CLOUDINARY_CLOUD_NAME=your_cloud_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret

# Email (Gmail, SendGrid, etc.)
EMAIL_HOST=smtp.gmail.com
EMAIL_PORT=587
EMAIL_USER=your_email@gmail.com
EMAIL_PASSWORD=your_app_password
EMAIL_FROM=noreply@realestate.com

# SMS (Twilio)
TWILIO_ACCOUNT_SID=your_account_sid
TWILIO_AUTH_TOKEN=your_auth_token
TWILIO_PHONE_NUMBER=your_twilio_number

# Stripe
STRIPE_SECRET_KEY=your_stripe_secret_key
STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key
STRIPE_WEBHOOK_SECRET=your_webhook_secret

# Frontend URL
FRONTEND_URL=http://localhost:3000
ADMIN_URL=http://localhost:3001

# File Upload
MAX_FILE_SIZE=5242880
ALLOWED_FILE_TYPES=jpg,jpeg,png,pdf,doc,docx
EOF

# Frontend .env
cat > frontend/.env << 'EOF'
REACT_APP_API_URL=http://localhost:5000/api/v1
REACT_APP_SOCKET_URL=http://localhost:5000
REACT_APP_STRIPE_PUBLISHABLE_KEY=your_stripe_publishable_key
REACT_APP_GOOGLE_MAPS_API_KEY=your_google_maps_key
EOF

# Admin .env
cat > admin-dashboard/.env << 'EOF'
REACT_APP_API_URL=http://localhost:5000/api/v1
REACT_APP_ADMIN_URL=http://localhost:3001
EOF

# ========================================
# ÉTAPE 7 : CRÉER DOCKER-COMPOSE (OPTIONNEL)
# ========================================

cat > docker-compose.yml << 'EOF'
version: '3.8'

services:
  mongodb:
    image: mongo:latest
    container_name: real-estate-mongodb
    ports:
      - "27017:27017"
    volumes:
      - mongodb_data:/data/db
    environment:
      MONGO_INITDB_ROOT_USERNAME: admin
      MONGO_INITDB_ROOT_PASSWORD: admin123

  redis:
    image: redis:alpine
    container_name: real-estate-redis
    ports:
      - "6379:6379"
    volumes:
      - redis_data:/data

  backend:
    build: ./backend
    container_name: real-estate-backend
    ports:
      - "5000:5000"
    volumes:
      - ./backend:/app
      - /app/node_modules
    environment:
      - NODE_ENV=development
    depends_on:
      - mongodb
      - redis

  frontend:
    build: ./frontend
    container_name: real-estate-frontend
    ports:
      - "3000:3000"
    volumes:
      - ./frontend:/app
      - /app/node_modules
    depends_on:
      - backend

  admin:
    build: ./admin-dashboard
    container_name: real-estate-admin
    ports:
      - "3001:3001"
    volumes:
      - ./admin-dashboard:/app
      - /app/node_modules
    depends_on:
      - backend

volumes:
  mongodb_data:
  redis_data:
EOF

# ========================================
# ÉTAPE 8 : CRÉER README PRINCIPAL
# ========================================

cat > README.md << 'EOF'
# 🏠 Real Estate App

Application complète de gestion immobilière avec 3 interfaces (Frontend, Admin, Backend)

## 📋 Fonctionnalités

- ✅ Gestion des propriétés
- ✅ Location et contrats
- ✅ Paiements en ligne
- ✅ Chat en temps réel (type Airbnb)
- ✅ Demandes de maintenance
- ✅ Notifications
- ✅ Dashboard admin complet
- ✅ 3 rôles : Admin, Propriétaire, Locataire

## 🚀 Installation

### Prérequis
- Node.js (v16+)
- MongoDB
- Redis
- npm ou yarn

### Installation rapide

```bash
# Cloner le repo
git clone https://github.com/votre-username/real-estate-app.git
cd real-estate-app

# Backend
cd backend
npm install
cp .env.example .env
npm run dev

# Frontend (nouveau terminal)
cd frontend
npm install
npm start

# Admin Dashboard (nouveau terminal)
cd admin-dashboard
npm install
npm start
```

## 📦 Structure

```
real-estate-app/
├── backend/          # API Node.js/Express
├── frontend/         # Interface utilisateur React
├── admin-dashboard/  # Panel admin React
├── shared/           # Code partagé
└── docs/            # Documentation
```

## 🔧 Technologies

- **Frontend**: React, Redux, Material-UI, Socket.io-client
- **Backend**: Node.js, Express, MongoDB, Socket.io, Redis
- **Admin**: React Admin, Material-UI
- **Paiements**: Stripe
- **Storage**: Cloudinary

## 📝 License

MIT
EOF

# ========================================
# ÉTAPE 9 : PACKAGE.JSON SCRIPTS
# ========================================

# Backend package.json scripts
cd backend
npm pkg set scripts.start="node src/server.js"
npm pkg set scripts.dev="nodemon src/server.js"
npm pkg set scripts.seed="node src/seeders/index.js"
cd ..

# Frontend package.json scripts  
cd frontend
npm pkg set scripts.dev="react-scripts start"
cd ..

# Admin package.json scripts
cd admin-dashboard
npm pkg set scripts.dev="PORT=3001 react-scripts start"
cd ..

# ========================================
# ÉTAPE 10 : GITHUB SETUP
# ========================================

# Créer .gitignore principal
cat > .gitignore << 'EOF'
# Dependencies
node_modules/
*/node_modules/

# Environment variables
.env
.env.local
.env.development
.env.production

# Build
dist/
build/
*/dist/
*/build/

# Logs
logs/
*.log
npm-debug.log*

# Uploads
uploads/
*/uploads/

# IDE
.vscode/
.idea/
*.swp
*.swo

# OS
.DS_Store
Thumbs.db

# Testing
coverage/

# Misc
.cache/
EOF

# Initialiser le repo et faire le premier commit
git add .
git commit -m "🎉 Initial commit: Real Estate App structure"

# ========================================
# COMMANDES GITHUB
# ========================================

echo ""
echo "================================================"
echo "✅ STRUCTURE CRÉÉE AVEC SUCCÈS!"
echo "================================================"
echo ""
echo "📌 PROCHAINES ÉTAPES POUR GITHUB:"
echo ""
echo "1. Créer un repo sur GitHub: https://github.com/new"
echo ""
echo "2. Lier votre repo local:"
echo "   git remote add origin https://github.com/VOTRE-USERNAME/real-estate-app.git"
echo ""
echo "3. Pousser le code:"
echo "   git branch -M main"
echo "   git push -u origin main"
echo ""
echo "================================================"
echo "🚀 LANCER L'APPLICATION:"
echo "================================================"
echo ""
echo "Terminal 1 - Backend:"
echo "   cd backend"
echo "   npm run dev"
echo ""
echo "Terminal 2 - Frontend:"
echo "   cd frontend"
echo "   npm start"
echo ""
echo "Terminal 3 - Admin:"
echo "   cd admin-dashboard"
echo "   npm run dev"
echo ""
echo "================================================"
echo "📱 URLS D'ACCÈS:"
echo "================================================"
echo "Frontend: http://localhost:3000"
echo "Admin:    http://localhost:3001"
echo "Backend:  http://localhost:5000"
echo "================================================"