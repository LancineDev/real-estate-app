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
