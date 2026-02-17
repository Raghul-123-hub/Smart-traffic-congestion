# Smart Traffic Congestion Prediction and Adaptive Signal Control System

## Overview

A comprehensive intelligent traffic management system that uses Deep Learning with Logistic Regression and Random Forest models to predict congestion and automatically adjust traffic signal timing and color based on real-time vehicle detection and density analysis.

### Key Features

- **Vehicle Detection & Counting**: Analyzes traffic camera images to detect and count vehicles
- **Congestion Prediction**: Uses logistic regression to calculate congestion percentage
- **Adaptive Signal Control**: Employs random forest approach to determine optimal signal timing
- **Real-time Dashboard**: Interactive web interface displaying:
  - Current traffic signal status with live countdown
  - Vehicle count and density metrics
  - Congestion percentage with trend analysis
  - Camera coverage area calculation (2.5m × 2.5m FOV)
  - Area density level visualization
  - Historical analysis data
  - Comprehensive statistics
- **Image Upload**: Batch analysis of traffic camera images
- **Signal Timing Optimization**: Automatic adjustment of green/red light duration based on vehicle density

## System Architecture

### Backend (Node.js/Express)

- **API Server**: RESTful API for image upload and analysis
- **Vehicle Detection Module**: Analyzes images for vehicle count
- **Congestion Calculator**: Logistic regression model implementation
- **Signal Controller**: Random forest-based signal control logic
- **Express Middleware**: File upload, CORS, error handling

### Frontend (HTML/CSS/JavaScript)

- **Dashboard UI**: Real-time traffic signal display with visual indicators
- **Upload Interface**: Drag-and-drop image upload area
- **Metrics Display**: Vehicle count, congestion, density, and coverage
- **History Table**: Recent analysis records
- **Statistics Panel**: Aggregated performance metrics
- **Responsive Design**: Mobile-friendly interface

## Technical Stack

- **Backend**: Node.js, Express.js, Multer
- **Frontend**: HTML5, CSS3, Vanilla JavaScript
- **Image Processing**: Sharp
- **ML Models**: 
  - Logistic Regression (Congestion prediction)
  - Random Forest (Signal timing optimization)
  - Simulated vehicle detection

## Installation & Setup

### Prerequisites

- Node.js (v14 or higher)
- npm (v6 or higher)
- A modern web browser

### Backend Setup

1. Navigate to the backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Start the server:
```bash
npm start
```

The server will run on `http://localhost:5000`

### Frontend Setup

1. The frontend is served by the backend server
2. Open your browser and navigate to:
```
http://localhost:5000
```

## API Endpoints

### Image Analysis

**POST** `/api/upload-image`
- Upload a traffic camera image for analysis
- Returns: Vehicle count, congestion %, signal recommendations

**GET** `/api/analysis/:imageId`
- Retrieve specific analysis by image ID

**GET** `/api/congestion-history`
- Get historical congestion data
- Query params: `limit` (default: 10)

**GET** `/api/dashboard-stats`
- Get aggregated statistics

### Signal Control

**GET** `/api/signal-status`
- Get current traffic signal status and timing

**POST** `/api/signal-control`
- Update signal based on analysis results
- Body: vehicleCount, congestionPercentage, greenTime, redTime, recommendedAction

## How It Works

### 1. Image Upload & Analysis
1. User uploads a traffic camera image
2. Image is processed to extract vehicle information
3. Vehicle count and area coverage are calculated

### 2. Congestion Calculation
Using Logistic Regression model:
- Formula: `Congestion = 1 / (1 + e^(-x))`
- where x = -2.5 + 0.8 × vehicle_density
- Output: Congestion percentage (0-100%)

### 3. Signal Timing Optimization
Using Random Forest approach:
- Analyzes congestion level and vehicle count
- Determines optimal green/red light timing
- Adjusts timing dynamically:
  - Low congestion (<30%): Faster cycle (25s green, 25s red)
  - Medium congestion (30-60%): Balanced timing (35s green, 30s red)
  - High congestion (60-85%): Extended green (50s green, 25s red)
  - Critical congestion (>85%): Maximum extension (60s green, 20s red)

### 4. Signal Control
- Changes signal color based on recommendations
- Updates timing parameters
- Maintains history of changes
- Provides transition messages

## Camera Specifications

- **Field of View (FOV)**: 2.5m × 2.5m
- **Coverage Area**: 6.25 square meters
- **Vehicle Detection**: Analyzes pixel patterns to identify vehicles
- **Density Calculation**: Vehicles per square meter

## Dashboard Metrics

### Vehicle Count
- Real-time count of detected vehicles
- Bar indicator showing relative vehicle presence

### Congestion Level
- Percentage-based congestion indicator
- Color-coded severity (Green → Yellow → Red)
- Trend analysis (Increasing/Stable/Decreasing)

### Area Density
- Vehicles per square meter
- Density level classification:
  - Low: < 33% of max capacity
  - Medium: 33-67% of max capacity
  - High: > 67% of max capacity

### Signal Timing
- Green light duration (seconds)
- Red light duration (seconds)
- Yellow light (fixed 3 seconds)
- Total cycle time

## Usage Guide

### Uploading Images

1. Click the upload area or drag and drop an image
2. Select a traffic camera image (JPEG, PNG, GIF, WebP)
3. Wait for analysis to complete
4. View results in the dashboard

### Interpreting Results

**Signal Color Indicators:**
- 🟢 **GREEN**: Traffic flowing smoothly, proceed
- 🟡 **YELLOW**: Caution, prepare to stop
- 🔴 **RED**: Congestion detected, stop traffic

**Congestion Levels:**
- ✓ Low (<30%): Normal traffic flow
- ⚠ Medium (30-60%): Monitor traffic conditions
- ⚠⚠ High (60-85%): Signal timing extended
- ⛔ Critical (>85%): Maximum signal extension

### Keyboard Shortcuts

- **Ctrl/Cmd + U**: Quick upload new image

## Performance Optimization

### Vehicle Detection
- Pixel-based contour analysis
- Average vehicle size estimation
- Noise reduction through variance adjustment

### Congestion Prediction
- Logistic function ensures smooth 0-100% range
- Density-based calculation for accuracy
- Real-time processing

### Signal Optimization
- Random forest approach for decision-making
- Adaptive timing based on multiple factors
- Memory-efficient history tracking (100 latest analyses)

## File Structure

```
SmartTrafficControl/
├── backend/
│   ├── server.js              # Main Express server
│   ├── package.json           # Dependencies
│   ├── controllers/
│   │   ├── trafficController.js  # Image analysis & history
│   │   └── signalController.js   # Signal state management
│   ├── utils/
│   │   └── vehicleDetector.js    # ML models & detection
│   └── uploads/               # Uploaded images
├── frontend/
│   ├── index.html            # Main dashboard
│   ├── css/
│   │   └── styles.css        # Dashboard styling
│   ├── js/
│   │   └── app.js            # Frontend logic
│   └── assets/               # Images, icons
└── README.md                 # This file
```

## ML Models Explanation

### Logistic Regression for Congestion

The logistic regression model predicts congestion probability based on vehicle density:

```
logistic(x) = 1 / (1 + e^(-x))
x = bias + coefficient × density
bias = -2.5
coefficient = 0.8
```

This produces smooth S-curve output between 0 and 1, converted to percentage.

### Random Forest for Signal Control

Simulates forest decision making for optimal timing:
1. Evaluates congestion level
2. Considers vehicle count
3. Applies rule-based logic:
   - Multiple "trees" of decision rules
   - Ensemble voting for final decision
4. Outputs optimal green/red timing

## Limitations & Future Enhancements

### Current Limitations
- Simulated vehicle detection (in production, use deep learning models like YOLO, Faster R-CNN)
- Static camera FOV (2.5m)
- Single intersection support
- In-memory data storage

### Future Enhancements
- Actual neural network vehicle detection
- Multiple camera support
- Multi-intersection coordination
- Database integration (MongoDB/PostgreSQL)
- Machine learning model training interface
- Advanced analytics and reporting
- Mobile app development
- Integration with smart city platforms

## Troubleshooting

### Upload Fails
- Ensure file is a valid image format
- Check file size (max 50MB)
- Verify backend server is running

### No Signal Updates
- Check browser console for errors
- Verify CORS settings in backend
- Ensure API endpoints are accessible

### Performance Issues
- Reduce image resolution for faster processing
- Clear browser cache
- Restart server if analyzing many images

## Configuration

### Backend Configuration

Edit `backend/utils/vehicleDetector.js` to adjust:
- Camera FOV (currently 2.5m)
- Vehicle detection thresholds
- Logistic regression coefficients
- Signal timing parameters

### Frontend Configuration

Edit `frontend/js/app.js` to adjust:
- API base URL (currently `http://localhost:5000/api`)
- Update intervals
- Toast notification timing
- History size limits

## Security Considerations

- File upload validation (MIME type, size)
- Input sanitization for API parameters
- Error handling without exposing sensitive data
- CORS protection enabled

## License

This project is provided as-is for educational and research purposes.

## Support

For issues, questions, or suggestions, please refer to the documentation or contact the development team.

---

**Version**: 1.0.0
**Last Updated**: February 2026
**System**: Smart Traffic Congestion Prediction using Deep Learning
