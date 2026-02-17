# Developer & AI Engineer Guide - Smart Traffic Control System

## Architecture Overview

### System Components

```
┌─────────────────────────────────────────────┐
│         Frontend (HTML/CSS/JS)              │
│  ┌────────────────────────────────────────┐ │
│  │ Dashboard UI                           │ │
│  │ - Image Upload Interface               │ │
│  │ - Signal Display                       │ │
│  │ - Metrics & Statistics                 │ │
│  │ - History & Analysis Records           │ │
│  └────────────────────────────────────────┘ │
└──────────────┬───────────────────────────────┘
               │ HTTP REST API
┌──────────────▼───────────────────────────────┐
│         Backend (Node.js/Express)            │
│  ┌────────────────────────────────────────┐ │
│  │ Controller Layer                       │ │
│  │ - trafficController.js (Image/History)│ │
│  │ - signalController.js (Signal Control)│ │
│  └────────────┬───────────────────────────┘ │
│               │                             │
│  ┌────────────▼───────────────────────────┐ │
│  │ Utilities Layer                        │ │
│  │ - vehicleDetector.js (ML Models)      │ │
│  │   - Vehicle Detection                 │ │
│  │   - Logistic Regression               │ │
│  │   - Random Forest Simulation          │ │
│  └────────────────────────────────────────┘ │
│               │                             │
│  ┌────────────▼───────────────────────────┐ │
│  │ Storage Layer                          │ │
│  │ - In-memory (current)                 │ │
│  │ - Database-ready architecture         │ │
│  └────────────────────────────────────────┘ │
└─────────────────────────────────────────────┘
```

---

## Machine Learning Models

### 1. Vehicle Detection Module

**Location:** `backend/utils/vehicleDetector.js` → `analyzeImage()`

**Current Implementation:**
- Simulated pixel-based analysis
- Image size analysis for vehicle count estimation
- Random variance to simulate detection noise

**Real-World Enhancement:**
```python
# Suggested TensorFlow JS implementation
import * as tf from '@tensorflow/tfjs';
import * as coco from '@tensorflow-models/coco-ssd';

async function detectVehicles(imagePath) {
  const model = await coco.load();
  const img = await tf.browser.fromPixels(imagePath);
  const predictions = await model.estimateObjects(img);
  
  // Filter for cars, trucks, buses
  const vehicles = predictions.filter(p => 
    ['car', 'truck', 'bus'].includes(p.class)
  );
  
  return {
    count: vehicles.length,
    confidence: vehicles.map(v => v.score),
    locations: vehicles.map(v => v.bbox)
  };
}
```

---

### 2. Logistic Regression (Congestion Prediction)

**Location:** `backend/utils/vehicleDetector.js` → `calculateCongestion()`

**Mathematical Model:**

```
Logistic Function:
P(X) = 1 / (1 + e^(-X))

Where:
X = bias + coefficient * density
bias = -2.5
coefficient = 0.8

Output: Probability (0-1) → Percentage (0-100%)
```

**Current Parameters:**
```javascript
const bias = -2.5;
const coefficient = 0.8;
```

**Training Data Curve:**
- At density 0: ~8% congestion (baseline)
- At density 3: ~45% congestion (medium)
- At density 6+: ~96% congestion (critical)

### Enhanced Implementation (Real ML)

```python
# Using scikit-learn
from sklearn.linear_model import LogisticRegression
from sklearn.preprocessing import StandardScaler
import numpy as np

class CongestionPredictor:
    def __init__(self):
        self.scaler = StandardScaler()
        self.model = LogisticRegression(max_iter=1000)
    
    def train(self, X_train, y_train):
        """
        X_train: Vehicle density features
        y_train: Congestion labels (0=no congestion, 1=congestion)
        """
        X_scaled = self.scaler.fit_transform(X_train)
        self.model.fit(X_scaled, y_train)
    
    def predict(self, density):
        """Predict congestion probability"""
        density_scaled = self.scaler.transform([[density]])
        probability = self.model.predict_proba(density_scaled)[0][1]
        return probability * 100  # Convert to percentage
```

**Training Data Example:**
```
Density | Congestion
--------|------------
0.5     | 5%
1.0     | 12%
2.0     | 28%
3.0     | 45%
4.0     | 62%
5.0     | 76%
6.0     | 86%
7.0     | 92%
```

---

### 3. Random Forest (Signal Timing Optimization)

**Location:** `backend/utils/vehicleDetector.js` → `predictOptimalTiming()`

**Decision Trees (Simplified):**

```
Tree 1: Based on Congestion Level
├─ if congestion < 30%
│  └─ GREEN_TIME = 25s, RED_TIME = 25s
├─ if 30% ≤ congestion < 60%
│  └─ GREEN_TIME = 35s, RED_TIME = 30s
├─ if 60% ≤ congestion < 85%
│  └─ GREEN_TIME = 50s, RED_TIME = 25s
└─ if congestion ≥ 85%
   └─ GREEN_TIME = 60s, RED_TIME = 20s

Tree 2: Based on Vehicle Count
├─ if vehicles < 10
│  └─ CYCLE_ADJUSTMENT = -5s
├─ if 10 ≤ vehicles < 50
│  └─ CYCLE_ADJUSTMENT = 0s
└─ if vehicles ≥ 50
   └─ CYCLE_ADJUSTMENT = +10s

Tree 3: Based on Density + Time of Day
├─ PEAK_HOURS (7-9am, 5-7pm)
│  └─ EXTEND_GREEN = 1.2x
└─ OFF_PEAK
   └─ EXTEND_GREEN = 0.9x
```

### Enhanced Implementation (Real ML)

```python
from sklearn.ensemble import RandomForestClassifier
import numpy as np

class SignalOptimizer:
    def __init__(self, n_trees=10):
        self.model = RandomForestClassifier(n_estimators=n_trees)
    
    def train(self, features, timings):
        """
        features: [congestion, vehicle_count, density, hour]
        timings: [green_time, red_time]
        """
        self.model.fit(features, timings)
    
    def predict_timing(self, congestion, vehicle_count, density):
        """Predict optimal signal timing"""
        features = np.array([[congestion, vehicle_count, density, 12]])
        green_time, red_time = self.model.predict(features)[0]
        return {
            'green': max(20, min(70, green_time)),
            'red': max(15, min(50, red_time))
        }
    
    def feature_importance(self):
        """Show which factors matter most"""
        return {
            'congestion': self.model.feature_importances_[0],
            'vehicle_count': self.model.feature_importances_[1],
            'density': self.model.feature_importances_[2],
            'time_of_day': self.model.feature_importances_[3]
        }
```

---

## Customization Guide

### Adjusting Vehicle Detection Sensitivity

**File:** `backend/utils/vehicleDetector.js`

```javascript
// Current: 5000 pixels per vehicle
const avgPixelsPerVehicle = 5000;

// For larger vehicles, use higher value:
const avgPixelsPerVehicle = 8000; // Less sensitive

// For smaller vehicles, use lower value:
const avgPixelsPerVehicle = 3000; // More sensitive
```

### Adjusting Logistic Regression Parameters

```javascript
// Current parameters (good for medium-density roads)
const bias = -2.5;
const coefficient = 0.8;

// For highways (expect higher density):
const bias = -3.0;
const coefficient = 1.2;

// For city streets (lower density):
const bias = -2.0;
const coefficient = 0.6;
```

### Customizing Signal Timing Rules

```javascript
// Current: 30-60 seconds green
baseGreenTime = 30;

// For pedestrian-heavy areas:
baseGreenTime = 20; // Shorter cycles for foot traffic

// For highway exits:
baseGreenTime = 80; // Longer times for vehicle flow
```

### Adding New Features

**Example: Time-of-Day Adjustments**

```javascript
function getTimeAdjustment() {
  const hour = new Date().getHours();
  
  if (hour >= 7 && hour <= 9) {
    return 1.3; // Morning rush: +30%
  } else if (hour >= 17 && hour <= 19) {
    return 1.4; // Evening rush: +40%
  } else if (hour >= 0 && hour <= 5) {
    return 0.5; // Night: -50%
  }
  
  return 1.0; // Default
}

// Use in calculateCongestion:
const timeAdjustment = getTimeAdjustment();
const adjustedCongestion = congestion * timeAdjustment;
```

---

## Advanced Model Training

### Setting Up Python ML Pipeline

```bash
# Install dependencies
pip install scikit-learn pandas numpy tensorflow opencv-python

# Create training data
python scripts/prepare_training_data.py

# Train models
python scripts/train_models.py

# Export to JavaScript
python scripts/export_to_js.py
```

### Example Training Script

```python
# train_models.py
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.ensemble import RandomForestClassifier
import joblib

# Load training data
train_data = pd.read_csv('traffic_data.csv')
X = train_data[['density', 'vehicle_count', 'hour']]
y_congestion = train_data['congestion']
y_timing = train_data[['green_time', 'red_time']]

# Train Logistic Regression
lr_model = LogisticRegression()
lr_model.fit(X[['density']], y_congestion)
joblib.dump(lr_model, 'models/congestion_predictor.pkl')

# Train Random Forest
rf_model = RandomForestClassifier(n_estimators=50)
rf_model.fit(X, y_timing)
joblib.dump(rf_model, 'models/timing_optimizer.pkl')

print("Models trained and saved!")
```

---

## Performance Optimization

### Vehicle Detection Optimization

```javascript
// Use worker threads for heavy computation
const worker = new Worker('utils/detection-worker.js');

worker.postMessage({
  imagePath: imagePath,
  threshold: 0.5
});

worker.onmessage = (e) => {
  const vehicleCount = e.data.count;
};
```

### Model Caching

```javascript
// Cache recent predictions to avoid re-computation
const cache = new Map();

function getPredictionWithCache(density) {
  if (cache.has(density)) {
    return cache.get(density);
  }
  
  const prediction = calculateCongestion(density);
  cache.set(density, prediction);
  
  // Keep cache size limited
  if (cache.size > 1000) {
    const firstKey = cache.keys().next().value;
    cache.delete(firstKey);
  }
  
  return prediction;
}
```

---

## Testing & Validation

### Unit Testing

```javascript
// tests/vehicleDetector.test.js
const detector = require('../utils/vehicleDetector');

describe('Vehicle Detection', () => {
  test('should calculate congestion correctly', () => {
    const result = detector.calculateCongestion(3.0);
    expect(result).toBeGreaterThan(40);
    expect(result).toBeLessThan(50);
  });
  
  test('should predict timing based on density', () => {
    const timing = detector.predictOptimalTiming(25, 45, 4);
    expect(timing.greenTime).toBeGreaterThan(25);
    expect(timing.redTime).toBeLessThan(35);
  });
});
```

### Integration Testing

```javascript
// tests/integration.test.js
const app = require('../server');
const request = require('supertest');

describe('API Integration', () => {
  test('should upload and analyze image', async () => {
    const response = await request(app)
      .post('/api/upload-image')
      .attach('image', 'test_images/traffic.jpg');
    
    expect(response.status).toBe(200);
    expect(response.body.data.vehicleCount).toBeGreaterThan(0);
  });
});
```

---

## Database Integration (Future)

### MongoDB Schema

```javascript
// models/Analysis.js
const analysisSchema = {
  imageId: String,
  imagePath: String,
  vehicleCount: Number,
  congestionPercentage: Number,
  density: Number,
  signalRecommendation: String,
  timestamp: Date,
  metadata: {
    cameraId: String,
    location: String,
    weatherConditions: String
  }
};

const signalStateSchema = {
  intersectionId: String,
  currentColor: String,
  greenTime: Number,
  redTime: Number,
  cycleTime: Number,
  efficiency: Number,
  timestamp: Date,
  history: [analysisSchema]
};
```

---

## Scaling Considerations

### Multi-Process Architecture

```javascript
// Use cluster for multi-core processing
const cluster = require('cluster');
const os = require('os');

if (cluster.isMaster) {
  const numCPUs = os.cpus().length;
  
  for (let i = 0; i < numCPUs; i++) {
    cluster.fork();
  }
} else {
  app.listen(3000);
}
```

### Load Balancing

```bash
# Use nginx to distribute traffic
upstream traffic_control {
  server localhost:3000;
  server localhost:3001;
  server localhost:3002;
}

server {
  listen 80;
  location / {
    proxy_pass http://traffic_control;
  }
}
```

---

## Monitoring & Logging

```javascript
// backend/utils/logger.js
const logger = {
  info: (msg) => console.log(`[INFO] ${new Date().toISOString()} - ${msg}`),
  error: (msg) => console.error(`[ERROR] ${new Date().toISOString()} - ${msg}`),
  debug: (msg) => console.log(`[DEBUG] ${new Date().toISOString()} - ${msg}`)
};

// Usage in controllers
logger.info(`Vehicle count: ${vehicleCount}, Congestion: ${congestion}%`);
```

---

## Contributing

To improve the ML models:

1. **Collect real traffic data** from multiple intersections
2. **Label data** with actual congestion levels and optimal timings
3. **Train models** using collected data
4. **Validate** against real-world performance
5. **Deploy** updated models to production
6. **Monitor** accuracy metrics continuously

---

## References

- **Logistic Regression**: https://scikit-learn.org/stable/modules/linear_model.html#logistic-regression
- **Random Forest**: https://scikit-learn.org/stable/modules/ensemble.html#forests
- **Vehicle Detection**: https://github.com/tensorflow/models/blob/master/research/object_detection/README.md
- **TensorFlow.js**: https://www.tensorflow.org/js

---

**Version:** 1.0 Developer Guide
**Last Updated:** February 2026
