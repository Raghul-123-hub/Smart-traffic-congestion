# API Documentation - Smart Traffic Control System

## Base URL
```
http://localhost:5000/api
```

## Endpoints

### 1. Image Upload and Analysis

**Endpoint:** `POST /upload-image`

**Description:** Upload a traffic camera image for vehicle detection and congestion analysis.

**Request:**
- Method: `POST`
- Content-Type: `multipart/form-data`
- Body:
  - `image` (file): Traffic camera image (required)
    - Supported formats: JPEG, PNG, GIF, WebP
    - Max size: 50MB

**Response:**
```json
{
  "success": true,
  "message": "Image analyzed successfully",
  "data": {
    "imageId": "1707739200000-abc123",
    "imagePath": "/uploads/1707739200000-abc123.jpg",
    "vehicleCount": 25,
    "areaCovered": "6.25",
    "vehicleDensity": "4.00",
    "congestionPercentage": "45.23",
    "cameraFOV": 2.5,
    "timestamp": "2026-02-12T10:30:45.123Z",
    "signalControl": {
      "greenTime": "35.0",
      "redTime": "30.0",
      "cycleTime": "65.0",
      "recommendedAction": "YELLOW"
    },
    "analysisTimestamp": "2026-02-12T10:30:45.123Z"
  }
}
```

**Example Request:**
```javascript
const formData = new FormData();
formData.append('image', imageFile);

fetch('http://localhost:5000/api/upload-image', {
  method: 'POST',
  body: formData
})
.then(response => response.json())
.then(data => console.log(data));
```

---

### 2. Get Specific Analysis

**Endpoint:** `GET /analysis/:imageId`

**Description:** Retrieve the detailed analysis result for a specific uploaded image.

**Parameters:**
- `imageId` (string): The image ID from upload response

**Response:**
```json
{
  "success": true,
  "data": {
    "imageId": "1707739200000-abc123",
    "vehicleCount": 25,
    "areaCovered": "6.25",
    "vehicleDensity": "4.00",
    "congestionPercentage": "45.23",
    "signalControl": {
      "greenTime": "35.0",
      "redTime": "30.0",
      "cycleTime": "65.0",
      "recommendedAction": "YELLOW"
    }
  }
}
```

**Example Request:**
```javascript
fetch('http://localhost:5000/api/analysis/1707739200000-abc123')
  .then(response => response.json())
  .then(data => console.log(data));
```

---

### 3. Get Signal Status

**Endpoint:** `GET /signal-status`

**Description:** Get the current traffic signal status and timing information.

**Response:**
```json
{
  "success": true,
  "data": {
    "color": "GREEN",
    "greenTime": 35,
    "redTime": 30,
    "yellowTime": 3,
    "cycleTime": 68,
    "vehicleCount": 25,
    "congestionLevel": 45.23,
    "nextChangeIn": 18,
    "lastUpdated": "2026-02-12T10:30:45.123Z",
    "direction": "NORTH-SOUTH",
    "isActive": true,
    "currentTime": "2026-02-12T10:31:02.456Z"
  }
}
```

**Example Request:**
```javascript
fetch('http://localhost:5000/api/signal-status')
  .then(response => response.json())
  .then(data => console.log('Current signal:', data.data.color));
```

---

### 4. Update Traffic Signal Control

**Endpoint:** `POST /signal-control`

**Description:** Update traffic signal based on congestion analysis. Typically called after image analysis.

**Request Body:**
```json
{
  "vehicleCount": 25,
  "congestionPercentage": 45.23,
  "greenTime": 35,
  "redTime": 30,
  "recommendedAction": "YELLOW"
}
```

**Response:**
```json
{
  "success": true,
  "message": "Signal updated successfully",
  "data": {
    "color": "YELLOW",
    "greenTime": 35,
    "redTime": 30,
    "yellowTime": 3,
    "cycleTime": 68,
    "vehicleCount": 25,
    "congestionLevel": 45.23,
    "nextChangeIn": 20,
    "lastUpdated": "2026-02-12T10:30:45.123Z",
    "transitionMessage": "Transitioning to yellow. 25 vehicles detected.",
    "previousColor": "GREEN"
  }
}
```

**Example Request:**
```javascript
fetch('http://localhost:5000/api/signal-control', {
  method: 'POST',
  headers: {
    'Content-Type': 'application/json'
  },
  body: JSON.stringify({
    vehicleCount: 25,
    congestionPercentage: 45.23,
    greenTime: 35,
    redTime: 30,
    recommendedAction: "YELLOW"
  })
})
.then(response => response.json())
.then(data => console.log(data));
```

---

### 5. Get Congestion History

**Endpoint:** `GET /congestion-history`

**Description:** Retrieve historical congestion data from previous analyses.

**Query Parameters:**
- `limit` (number, optional): Maximum number of records to return (default: 10)

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "timestamp": "2026-02-12T10:31:02.456Z",
      "vehicleCount": 25,
      "congestionPercentage": "45.23",
      "signalColor": "YELLOW"
    },
    {
      "timestamp": "2026-02-12T10:30:45.123Z",
      "vehicleCount": 18,
      "congestionPercentage": "32.15",
      "signalColor": "GREEN"
    }
  ]
}
```

**Example Request:**
```javascript
// Get last 20 records
fetch('http://localhost:5000/api/congestion-history?limit=20')
  .then(response => response.json())
  .then(data => console.log(data.data));
```

---

### 6. Get Dashboard Statistics

**Endpoint:** `GET /dashboard-stats`

**Description:** Get aggregated statistics from all analyses performed.

**Response:**
```json
{
  "success": true,
  "data": {
    "totalAnalyses": 42,
    "averageCongestion": "48.50",
    "averageVehicleCount": 28,
    "maxCongestion": "89.75",
    "minCongestion": "12.30",
    "currentCongestion": 45.23,
    "currentVehicleCount": 25,
    "currentStatus": "YELLOW",
    "lastUpdated": "2026-02-12T10:31:02.456Z"
  }
}
```

**Example Request:**
```javascript
fetch('http://localhost:5000/api/dashboard-stats')
  .then(response => response.json())
  .then(stats => {
    console.log(`Total Analyses: ${stats.data.totalAnalyses}`);
    console.log(`Avg Congestion: ${stats.data.averageCongestion}%`);
  });
```

---

## Error Responses

### 400 Bad Request
```json
{
  "success": false,
  "message": "No file uploaded"
}
```

### 404 Not Found
```json
{
  "success": false,
  "message": "Analysis not found"
}
```

### 500 Server Error
```json
{
  "success": false,
  "message": "Server error"
}
```

---

## Data Models

### Analysis Result
```javascript
{
  imageId: String,              // Unique image identifier
  imagePath: String,            // Path to uploaded image
  vehicleCount: Number,         // Detected vehicle count
  areaCovered: String,          // Camera FOV in m²
  vehicleDensity: String,       // Vehicles per m²
  congestionPercentage: String, // 0-100
  cameraFOV: Number,            // Field of view in meters
  timestamp: String,            // ISO timestamp
  signalControl: {
    greenTime: String,          // Green light duration (seconds)
    redTime: String,            // Red light duration (seconds)
    cycleTime: String,          // Total cycle duration
    recommendedAction: String   // 'GREEN' | 'YELLOW' | 'RED'
  },
  analysisTimestamp: String     // Analysis completion time
}
```

### Signal Status
```javascript
{
  color: String,                // Current signal: 'RED' | 'YELLOW' | 'GREEN'
  greenTime: Number,            // Green duration in seconds
  redTime: Number,              // Red duration in seconds
  yellowTime: Number,           // Yellow duration (fixed 3s)
  cycleTime: Number,            // Total cycle time
  vehicleCount: Number,         // Vehicles in current analysis
  congestionLevel: Number,      // Current congestion %
  nextChangeIn: Number,         // Seconds until next change
  lastUpdated: String,          // ISO timestamp
  direction: String,            // 'NORTH-SOUTH' | 'EAST-WEST'
  isActive: Boolean             // Signal operational status
}
```

---

## Integration Examples

### Complete Upload and Control Workflow

```javascript
// 1. Upload image
const formData = new FormData();
formData.append('image', imageFile);

const uploadResponse = await fetch('http://localhost:5000/api/upload-image', {
  method: 'POST',
  body: formData
});

const analysis = await uploadResponse.json();

// 2. Update signal based on analysis
const signalUpdate = await fetch('http://localhost:5000/api/signal-control', {
  method: 'POST',
  headers: { 'Content-Type': 'application/json' },
  body: JSON.stringify({
    vehicleCount: analysis.data.vehicleCount,
    congestionPercentage: analysis.data.congestionPercentage,
    greenTime: analysis.data.signalControl.greenTime,
    redTime: analysis.data.signalControl.redTime,
    recommendedAction: analysis.data.signalControl.recommendedAction
  })
});

// 3. Get updated signal status
const statusResponse = await fetch('http://localhost:5000/api/signal-status');
const currentStatus = await statusResponse.json();

console.log('Signal updated to:', currentStatus.data.color);
```

### Real-time Monitoring

```javascript
// Poll for signal status every second
setInterval(async () => {
  const response = await fetch('http://localhost:5000/api/signal-status');
  const data = await response.json();
  
  updateSignalDisplay(data.data.color);
  updateCountdown(data.data.nextChangeIn);
}, 1000);
```

### Batch Analysis

```javascript
// Analyze multiple images
const images = [img1, img2, img3];

for (const image of images) {
  const formData = new FormData();
  formData.append('image', image);
  
  const response = await fetch('http://localhost:5000/api/upload-image', {
    method: 'POST',
    body: formData
  });
  
  const result = await response.json();
  processAnalysis(result.data);
}

// Get statistics
const statsResponse = await fetch('http://localhost:5000/api/dashboard-stats');
const stats = await statsResponse.json();
displayStatistics(stats.data);
```

---

## Rate Limiting

Currently, the API has no rate limiting. For production:
- Implement rate limiting middleware
- Add API key authentication
- Monitor request volume
- Set thresholds per client

---

## CORS Configuration

The API supports CORS requests from any origin. For production:
- Restrict to specific domains
- Add authentication tokens
- Implement origin whitelist

---

## Future API Versions

### v2 (Planned)
- Multi-intersection support
- Historical trends API
- Real-time WebSocket updates
- Advanced ML model selection
- Custom timing profiles

### v3 (Planned)
- Video stream analysis
- Machine learning retraining endpoint
- Advanced analytics dashboard
- Integration with smart city APIs

---

**API Version:** 1.0.0  
**Last Updated:** February 2026
