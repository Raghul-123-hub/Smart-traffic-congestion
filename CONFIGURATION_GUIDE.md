# Configuration & Customization Guide

## Configuration File Structure

All configuration can be done through code modifications. This guide shows you how.

---

## 1. ML Model Parameters

### File: `backend/utils/vehicleDetector.js`

#### 1.1 Camera Configuration

```javascript
// Current settings (lines ~10-14)
this.cameraFOV = 2.5;           // Field of view in meters
this.pixelToMeterRatio = 1;     // Pixels per meter
this.vehicleAverageSize = 0.08; // Average vehicle size (meters)

// CUSTOMIZE:
// For wider-angle cameras:
this.cameraFOV = 5.0;   // 5m × 5m coverage
this.pixelToMeterRatio = 0.5; // Different aspect ratio

// For narrow angles:
this.cameraFOV = 1.5;   // 1.5m × 1.5m coverage
```

#### 1.2 Vehicle Detection Sensitivity

```javascript
// Current: 5000 pixels = 1 vehicle (lines ~47-48)
const avgPixelsPerVehicle = 5000;

// More conservative (fewer false positives):
const avgPixelsPerVehicle = 7000;

// More aggressive (detect smaller vehicles):
const avgPixelsPerVehicle = 3000;

// With variance adjustment (line ~50)
const variance = Math.random() * 0.3 - 0.15; // ±15%

// More accurate detection:
const variance = Math.random() * 0.1 - 0.05; // ±5%

// Less accurate (simulate noise):
const variance = Math.random() * 0.5 - 0.25; // ±25%
```

#### 1.3 Logistic Regression Model

```javascript
// Current parameters (lines ~67-68)
const bias = -2.5;
const coefficient = 0.8;

// EXAMPLES FOR DIFFERENT CONDITIONS:

// Highway (expect high density):
const bias = -3.5;        // Shift curve right (higher threshold)
const coefficient = 1.0;  // Steeper slope

// Urban street (moderate density):
const bias = -2.5;        // Default
const coefficient = 0.8;  // Default

// Residential area (low density):
const bias = -2.0;        // Shift curve left (sensitive to congestion)
const coefficient = 0.6;  // Gentler slope

// Downtown (very sensitive):
const bias = -1.5;
const coefficient = 0.7;
```

---

## 2. Signal Timing Configuration

### File: `backend/utils/vehicleDetector.js`

#### 2.1 Base Timing Values (lines ~84-87)

```javascript
// Current defaults
let baseGreenTime = 30; // seconds
let baseRedTime = 30;   // seconds

// CUSTOMIZE BASED ON INTERSECTION TYPE:

// Highway on-ramp (vehicle dominated):
let baseGreenTime = 45;
let baseRedTime = 20;

// Pedestrian intersection:
let baseGreenTime = 25;
let baseRedTime = 25;

// School zone (safety priority):
let baseGreenTime = 20;
let baseRedTime = 35;
```

#### 2.2 Congestion-Based Timing (lines ~90-104)

```javascript
// CURRENT RULES:
if (congestionPercentage < 30) {
  baseGreenTime = 25;
  baseRedTime = 25;
} else if (congestionPercentage < 60) {
  baseGreenTime = 35;
  baseRedTime = 30;
} else if (congestionPercentage < 85) {
  baseGreenTime = 50;
  baseRedTime = 25;
} else {
  baseGreenTime = 60;
  baseRedTime = 20;
}

// CUSTOMIZE: More aggressive response
if (congestionPercentage < 20) {
  baseGreenTime = 20;
  baseRedTime = 20;
} else if (congestionPercentage < 40) {
  baseGreenTime = 30;
  baseRedTime = 25;
} else if (congestionPercentage < 70) {
  baseGreenTime = 45;
  baseRedTime = 20;
} else if (congestionPercentage < 90) {
  baseGreenTime = 60;
  baseRedTime = 15;
} else {
  baseGreenTime = 70;
  baseRedTime = 10;
}
```

#### 2.3 Vehicle Count Adjustment (lines ~107-108)

```javascript
// Current: 5 seconds max adjustment per 50 vehicles
const vehicleAdjustment = (vehicleCount / 50) * 5;

// More sensitive to vehicle count:
const vehicleAdjustment = (vehicleCount / 30) * 8; // 8s per 30 vehicles

// Less sensitive:
const vehicleAdjustment = (vehicleCount / 100) * 3; // 3s per 100 vehicles

// Disable vehicle count adjustment:
const vehicleAdjustment = 0;
```

---

## 3. Server Configuration

### File: `backend/server.js`

#### 3.1 Port Configuration (line ~11)

```javascript
// Current
const PORT = process.env.PORT || 5000;

// CUSTOMIZE:
// Using environment variable:
// SET PORT=8000 (Windows)
// export PORT=8000 (Linux/Mac)
// then start server

// Or hardcode:
const PORT = 3000; // Always use port 3000
```

#### 3.2 File Upload Limits (lines ~37-38)

```javascript
// Current: 50MB limit
limits: { fileSize: 50 * 1024 * 1024 },

// Smaller limit (5MB):
limits: { fileSize: 5 * 1024 * 1024 },

// Larger limit (200MB):
limits: { fileSize: 200 * 1024 * 1024 },
```

#### 3.3 Supported Image Formats (lines ~40-42)

```javascript
// Current
const allowedMimes = ['image/jpeg', 'image/png', 'image/gif', 'image/webp'];

// Add more formats:
const allowedMimes = [
  'image/jpeg',
  'image/png',
  'image/gif',
  'image/webp',
  'image/bmp',
  'image/tiff'
];

// Only allow JPEG:
const allowedMimes = ['image/jpeg'];
```

---

## 4. Data Storage Configuration

### File: `backend/controllers/trafficController.js`

#### 4.1 History Size (line ~9)

```javascript
// Current: Keep last 100 analyses
const maxHistorySize = 100;

// Store more history:
const maxHistorySize = 1000;

// Minimal storage:
const maxHistorySize = 20;
```

---

## 5. Frontend Configuration

### File: `frontend/js/app.js`

#### 5.1 API Base URL (line ~9)

```javascript
// Current
const API_BASE = 'http://localhost:5000/api';

// Remote server:
const API_BASE = 'https://traffic-control.example.com/api';

// Development:
const API_BASE = 'http://192.168.1.100:5000/api';
```

#### 5.2 Signal Update Interval (line ~174)

```javascript
// Current: Update every 1 second
signalUpdateInterval = setInterval(updateSignalStatus, 1000);

// Update every 2 seconds:
signalUpdateInterval = setInterval(updateSignalStatus, 2000);

// Update every 100ms (real-time):
signalUpdateInterval = setInterval(updateSignalStatus, 100);
```

#### 5.3 History Table Limit (line ~156)

```javascript
// Current: Show max 20 items in table
if (analysisHistory.length > 20) {
  analysisHistory.pop();
}

// Show more history:
if (analysisHistory.length > 100) {
  analysisHistory.pop();
}
```

#### 5.4 Toast Notification Timing (lines ~286-287)

```javascript
// Current: Success toast shows 3 seconds
setTimeout(() => toast.remove(), 3000);

// Show longer:
setTimeout(() => toast.remove(), 5000);

// Show shorter:
setTimeout(() => toast.remove(), 1500);
```

---

## 6. Dashboard Styling

### File: `frontend/css/styles.css`

#### 6.1 Color Theme

```css
/* Current color scheme */
:root {
  --primary-color: #1e40af;
  --success-color: #10b981;
  --warning-color: #f59e0b;
  --danger-color: #ef4444;
}

/* CUSTOMIZE: Dark theme */
:root {
  --primary-color: #0ea5e9;
  --success-color: #06b6d4;
  --warning-color: #f97316;
  --danger-color: #dc2626;
}

/* Light company colors */
:root {
  --primary-color: #6366f1;    /* Indigo */
  --success-color: #059669;    /* Emerald */
  --warning-color: #d97706;    /* Amber */
  --danger-color: #dc2626;     /* Red */
}
```

#### 6.2 Font Family

```css
/* Current */
font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;

/* CUSTOMIZE: System fonts only */
font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;

/* Google Fonts */
@import url('https://fonts.googleapis.com/css2?family=Poppins:wght@600&display=swap');
font-family: 'Poppins', sans-serif;
```

#### 6.3 Signal Size

```css
/* Current signal dimensions */
.signal {
  width: 120px;
  height: 360px;
}

.light {
  width: 100px;
  height: 100px;
}

/* CUSTOMIZE: Larger signal */
.signal {
  width: 150px;
  height: 450px;
}

.light {
  width: 120px;
  height: 120px;
}

/* Smaller signal (mobile) */
.signal {
  width: 80px;
  height: 240px;
}

.light {
  width: 70px;
  height: 70px;
}
```

---

## 7. Environment Variables

### Creating `.env` file

```bash
# backend/.env
PORT=5000
NODE_ENV=development
CORS_ALLOWED_ORIGINS=http://localhost:3000,https://example.com
MAX_FILE_SIZE=52428800
MAX_HISTORY_SIZE=100
LOG_LEVEL=info
DATABASE_URL=mongodb://localhost:27017/traffic-control
```

### Using Environment Variables

```javascript
// backend/server.js
require('dotenv').config();

const PORT = process.env.PORT || 5000;
const NODE_ENV = process.env.NODE_ENV || 'development';
const MAX_FILE_SIZE = parseInt(process.env.MAX_FILE_SIZE) || 50 * 1024 * 1024;
```

---

## 8. Performance Tuning

### Backend Optimization

```javascript
// Add caching middleware
const cache = require('memory-cache');

app.get('/api/signal-status', (req, res) => {
  const cached = cache.get('signal-status');
  if (cached) return res.json(cached);
  
  const status = getSignalStatus();
  cache.put('signal-status', status, 1000); // Cache 1 second
  res.json(status);
});
```

### Frontend Optimization

```javascript
// Lazy load heavy components
const observer = new IntersectionObserver((entries) => {
  entries.forEach(entry => {
    if (entry.isIntersecting) {
      // Load heavy component when visible
      loadChartLibrary();
    }
  });
});
```

---

## 9. Security Hardening

### Add Basic Authentication

```javascript
// backend/middleware/auth.js
function requireApiKey(req, res, next) {
  const apiKey = req.headers['x-api-key'];
  
  if (apiKey === process.env.API_KEY) {
    next();
  } else {
    res.status(401).json({ error: 'Unauthorized' });
  }
}

// Use in server.js
app.use('/api/', requireApiKey);
```

### Input Validation

```javascript
// Validate image analysis request
const validateAnalysisRequest = (req, res, next) => {
  if (!req.file) {
    return res.status(400).json({ error: 'File required' });
  }
  
  const maxSize = 50 * 1024 * 1024;
  if (req.file.size > maxSize) {
    return res.status(400).json({ error: 'File too large' });
  }
  
  next();
};
```

---

## 10. Quick Reference

### Commonly Changed Values

```javascript
// Congestion sensitivity (0.5-1.5)
coefficient = 0.8;  // Current

// Signal extension (20-70 seconds)
greenTime = 30;     // Current

// Vehicle detection (2000-10000)
avgPixelsPerVehicle = 5000;  // Current

// History size (10-1000)
maxHistorySize = 100;  // Current

// Update frequency (100ms-5s)
updateInterval = 1000; // Current

// Camera coverage (0.5-10 meters)
cameraFOV = 2.5;    // Current
```

---

## Hot Restart During Development

```bash
# Install nodemon
npm install -D nodemon

# In package.json, change script:
"dev": "nodemon server.js"

# Run with hot reload
npm run dev
```

---

## Testing Configurations

### Development
```javascript
const isDevelopment = true;
const verbose = true;
const vehicleNoiseLevel = 0.3; // 30% variance
```

### Staging
```javascript
const isDevelopment = false;
const verbose = false;
const vehicleNoiseLevel = 0.15; // 15% variance
```

### Production
```javascript
const isDevelopment = false;
const verbose = false;
const vehicleNoiseLevel = 0.05; // 5% variance
```

---

**Configuration Guide Version:** 1.0
**Last Updated:** February 2026
