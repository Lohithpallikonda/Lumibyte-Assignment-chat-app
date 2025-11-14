# Lumibyte Assignment Chat Application

A modern, responsive React + Express chat experience for structured data conversations and reporting workflows.

## Table of Contents

- [Quick Start](#quick-start)
- [Features](#features)
- [Technology Stack](#technology-stack)
- [Installation](#installation)
- [Running the Application](#running-the-application)
- [Project Structure](#project-structure)
- [API Endpoints](#api-endpoints)
- [Configuration](#configuration)
- [Development](#development)
- [Troubleshooting](#troubleshooting)
- [License](#license)

## Quick Start

### Windows Users (Easiest)
1. Double-click `start.bat` in the project folder
2. Two terminal windows will open automatically
3. Your browser will open to http://localhost:3002

### Manual Start (All Platforms)

**Terminal 1 - Backend:**
```bash
cd backend
npm install
npm start
```
Backend runs on `http://localhost:3001`

**Terminal 2 - Frontend:**
```bash
cd frontend
npm install
PORT=3002 npm start   # On Windows use: set PORT=3002 && npm start
```
Frontend opens at `http://localhost:3002`

## Features

- **Interactive Chat Interface**: Beautiful two-pane chat application with real-time messaging
- **Structured Data Responses**: Display analytical data in well-formatted tables
- **Session Management**: Create and manage multiple chat sessions
- **Dark/Light Theme Toggle**: Seamless theme switching with persistence
- **Responsive Design**: Works perfectly on desktop, tablet, and mobile devices
- **Real-time Feedback**: Like/dislike responses to improve insights
- **Multiple Mock Data Types**: 5 different pre-configured data response types
- **Error Handling**: Comprehensive error notifications and loading states

## Technology Stack

### Frontend
- React 18 (JavaScript) - UI framework
- React Router v6 - Navigation
- Tailwind CSS 3.4 - Styling

### Backend
- Node.js 18+ - Runtime environment
- Express 4.18 - Web framework
- CORS - Cross-origin resource sharing

### Recommended Tools

| Category | Tool/Technology | Description |
| --- | --- | --- |
| Frontend | React (with JavaScript/ES6) | Library for building the user interface. |
| Styling | Tailwind CSS | Utility-first CSS framework for rapid, responsive styling. |
| Backend | Node.js | JavaScript runtime environment. |
| Backend | Express.js | Fast, unopinionated, minimalist web framework for Node.js. |
| Tools | Git & GitHub | Version control and public repository for submission. |
| Tools | VS Code (Recommended) | Code editor. |
| Tools | npm | Package manager for installing dependencies. |

## Installation

### Prerequisites
- Node.js 18+ and npm

### Setup Steps

1. **Install frontend dependencies**
   ```bash
   npm install
   ```

2. **Install backend dependencies**
   ```bash
   cd backend
   npm install
   cd ..
   ```

## Running the Application

### Option 1: Windows Batch Script (Recommended for Windows)
```bash
start.bat
```
This will automatically launch both backend and frontend servers.

### Option 2: PowerShell (Windows)
```bash
.\start.ps1
```

### Option 3: Manual Start (All Platforms)

**Terminal 1 - Start Backend:**
```bash
cd backend
npm start
# Backend will run on http://localhost:3001
```

**Terminal 2 - Start Frontend:**
```bash
PORT=3002 npm start    # Windows: set PORT=3002 && npm start
# Frontend will open at http://localhost:3002
```

## Project Structure

```
chat-app-main/
├── backend/
│   ├── server.js
│   ├── mockData.js
│   ├── package.json
│   └── package-lock.json
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── components/
│   │   │   ├── AnswerCard.jsx
│   │   │   ├── ChatHeader.jsx
│   │   │   ├── ChatInput.jsx
│   │   │   ├── MessageList.jsx
│   │   │   ├── Sidebar.jsx
│   │   │   └── ThemeToggle.jsx
│   │   ├── pages/
│   │   │   ├── ChatPage.jsx
│   │   │   ├── LandingPage.jsx
│   │   │   └── NotFound.jsx
│   │   ├── lib/
│   │   │   ├── apiService.js
│   │   │   ├── sessionService.js
│   │   │   └── utils.js
│   │   ├── App.jsx
│   │   ├── index.css
│   │   └── main.jsx
│   ├── package.json
│   ├── package-lock.json
│   ├── tailwind.config.js
│   └── postcss.config.js
├── start.bat
├── start.ps1
├── .env.local
└── README.md
`


## API Endpoints

The backend provides the following REST API endpoints:

### Health Check
- **GET** `/health` - Server health status
  ```bash
  curl http://localhost:3001/health
  ```

### Sessions Management
- **GET** `/api/sessions` - Get all chat sessions
  ```bash
  curl http://localhost:3001/api/sessions
  ```

- **POST** `/api/new-chat` - Create a new chat session
  ```bash
  curl -X POST http://localhost:3001/api/new-chat \
    -H "Content-Type: application/json"
  ```

- **GET** `/api/session/:id` - Get a specific session with messages
  ```bash
  curl http://localhost:3001/api/session/session_demo_001
  ```

### Chat Messages
- **POST** `/api/chat/:id` - Send a message and get a response
  ```bash
  curl -X POST http://localhost:3001/api/chat/session_demo_001 \
    -H "Content-Type: application/json" \
    -d '{"question":"Show me the latest metrics"}'
  ```

- **PUT** `/api/chat/:id/feedback` - Update feedback for a message
  ```bash
  curl -X PUT http://localhost:3001/api/chat/session_demo_001/feedback \
    -H "Content-Type: application/json" \
    -d '{"messageIndex":1,"feedback":"like"}'
  ```

## Configuration

### Environment Variables

Create or edit `.env.local` file:

```env
REACT_APP_API_URL=http://localhost:3001
```

For production, set your backend URL:
```env
REACT_APP_API_URL=https://your-api-domain.com
```

### Backend Port

To use a different port for the backend:
```bash
cd backend
PORT=3002 npm start
```

Then update `.env.local`:
```env
REACT_APP_API_URL=http://localhost:3002
```

## Development

### Frontend Development Commands

```bash
npm start         # Start CRA dev server (set PORT=3002 for same URL)
npm run build     # Build for production
npm test          # Run Jest tests
```

### Backend Development Commands

```bash
cd backend
npm start         # Start backend server
```

For development with auto-restart on changes (requires nodemon):
```bash
cd backend
npm install -D nodemon
npx nodemon server.js
```

## Features in Detail

### Session Management
- Create new chat sessions by clicking "New Chat"
- View complete session history in the sidebar
- Switch between sessions by clicking session names
- Sessions are stored in backend memory (persists during runtime)
- Session titles are generated from first message

### Chat Messaging
- Send questions in the chat input box
- Press Enter or click the send button to submit
- Receive structured responses in table format
- Messages include timestamps
- Both user and bot messages are displayed

### Feedback System
- Rate each response with like/dislike buttons
- Feedback is stored with the message
- Helps track response quality

### Theme Support
- Toggle between light and dark themes
- Click the theme button in the top-right corner
- Theme preference is saved to localStorage
- Smooth transitions between themes
- Works across all pages

### Responsive UI
- Mobile-friendly sidebar with toggle menu
- Adaptive layouts for all screen sizes
- Touch-friendly buttons and inputs
- Works on desktop, tablet, and mobile devices

## Mock Data

The application comes with pre-configured mock data including:

1. **Technology Stocks**
   - Apple, Microsoft, NVIDIA, Amazon, Google
   - Includes price, change percentage, market cap

2. **Server Performance Metrics**
   - Server names with CPU, memory, uptime, status
   - Shows health indicators

3. **Regional Sales Analytics**
   - Revenue by region with growth percentages
   - Orders and average order value

4. **Employee Performance Metrics**
   - Task counts, efficiency ratings, performance stars
   - Department information

5. **Cryptocurrency Market Data**
   - Bitcoin, Ethereum, Cardano, Solana, Polygon
   - Prices, 24-hour changes, trading volumes, market caps

Each API request returns a random response from these datasets.

## Troubleshooting

### Backend won't start
- **Check if port 3001 is already in use:**
  ```bash
  # Windows
  netstat -ano | findstr :3001

  # Kill the process
  taskkill /F /IM node.exe
  ```

- **Try a different port:**
  ```bash
  cd backend
  PORT=3002 npm start
  ```

- **Verify Node.js is installed:**
  ```bash
  node -v
  npm -v
  ```

### Frontend can't connect to backend
- Ensure backend is running on port 3001
- Check `.env.local` has correct `REACT_APP_API_URL`
- Clear browser cache (Ctrl+Shift+Delete)
- Open browser DevTools (F12) and check console for errors
- Check CORS errors in browser console

### npm install fails
```bash
# Delete node_modules and reinstall
rm -rf node_modules
rm package-lock.json
npm install
```

### localhost not opening in browser
- Manually visit: `http://localhost:3002`
- For network access: `HOST=0.0.0.0 PORT=3002 npm start` (Windows: `set HOST=0.0.0.0 && set PORT=3002 && npm start`)

### Port already in use
```bash
# Windows - Kill process using port 3001
netstat -ano | findstr :3001
taskkill /PID <PID> /F

# Mac/Linux
lsof -i :3001
kill -9 <PID>
```

## Building for Production

### Frontend Build
```bash
npm run build
# Output in dist/ folder
```

### Backend Deployment
```bash
cd backend
npm install --production
PORT=8000 npm start
```

Deploy the `dist/` folder (frontend) to static hosting and the `backend/` folder to your server.

## Performance Tips

- Frontend uses TanStack React Query for efficient data fetching
- Sidebar sessions list is lazy-loaded
- Messages are streamed as they arrive
- Tailwind CSS is purged for production (only used styles included)
- Use CDN for static assets in production

## Security Notes

- This is a development application with mock data
- No authentication is currently implemented
- CORS is open for localhost development
- For production, configure CORS with specific origins:
  ```javascript
  const cors = require('cors');
  app.use(cors({
    origin: 'https://yourdomain.com'
  }));
  ```
- Add rate limiting for API endpoints
- Implement proper session/user management

## Browser Support

- Chrome/Edge (latest)
- Firefox (latest)
- Safari (latest)
- Mobile browsers

## License

ISC

## Support

For issues or feature requests:
1. Check this README for solutions
2. Review error messages in console (F12)
3. Check browser DevTools network tab
4. Verify backend is running and accessible

## What's Included

- Fully functional chat application
- Express backend with REST API
- Mock data with 5 response types
- Beautiful responsive UI
- Dark/Light theme support
- Session management
- Error handling & notifications
- React + Tailwind (Create React App) frontend stack
- Windows startup script

## Next Steps

1. **Quick Start**: Run `start.bat` or manual start commands
2. **Explore Features**: Create sessions and send messages
3. **Customize**: Modify mock data in `backend/mockData.js`
4. **Extend**: Add new API endpoints or UI components
5. **Deploy**: Build frontend and deploy backend to production

---

**Project Version:** 1.0.0
**Last Updated:** November 14, 2025
**Status:** Production Ready
