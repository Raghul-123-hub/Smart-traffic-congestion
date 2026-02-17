# Quick Start Guide - Smart Traffic Control System

## What You Need

- Node.js installed on your computer (https://nodejs.org/)
- A web browser (Chrome, Firefox, Safari, etc.)
- Some traffic camera images (JPG, PNG, etc.)

## Getting Started (5 Minutes)

### Step 1: Start the Server

**On Windows:**
1. Open the project folder
2. Double-click `start-server.bat`
3. The server will start automatically

**On Mac/Linux:**
1. Open Terminal
2. Navigate to the project folder
3. Run: `bash start-server.sh`

You'll see:
```
Server running on http://localhost:5000
```

### Step 2: Open the Dashboard

1. Open your web browser
2. Go to: `http://localhost:5000`
3. You should see the Smart Traffic Control Dashboard

## Using the System

### Uploading an Image

1. Look for the **📸 Image Analysis** section at the top
2. Click the upload area or drag and drop an image
3. Wait for analysis to complete (usually 1-2 seconds)
4. Results will appear in the dashboard

### Understanding the Dashboard

**Traffic Signal Display**
- Shows current signal color (Green/Yellow/Red)
- Countdown timer to next change
- Signal timing information

**Vehicle Count**
- Number of vehicles detected in the image
- Relative capacity indicator

**Congestion Level**
- Percentage of congestion (0-100%)
- Color change indicator:
  - Green: Low congestion
  - Yellow: Medium congestion
  - Red: High congestion

**Coverage Area**
- Camera field of view (2.5m × 2.5m)
- Vehicle density metric
- Area coverage calculation

**Signal Timing**
- Green light duration (seconds)
- Red light duration (seconds)
- Automatic adjustment based on congestion

**Analysis History**
- Table of recent analyses
- Shows timestamp, vehicle count, congestion, signal color
- Click "View" to see detailed information

**Statistics**
- Total number of analyses performed
- Average vehicle count
- Maximum congestion recorded
- Average congestion level

## How the ML Works

### 1. Vehicle Detection
- Analyzes image pixels to find vehicles
- Counts detected vehicles
- Estimates density per square meter

### 2. Congestion Prediction (Logistic Regression)
- Uses vehicle density to calculate congestion
- Formula: `1 / (1 + e^(-x))`
- Output: 0-100% congestion

### 3. Signal Timing (Random Forest)
- Looks at congestion and vehicle count
- Decides optimal timing:
  - Low congestion: Faster cycle
  - High congestion: Extended green

### 4. Signal Control
- Updates signal color based on analysis
- Adjusts timing automatically
- Prevents congestion buildup

## Example Workflow

1. **Low Traffic Image**
   - Vehicle Count: 5
   - Congestion: 15%
   - Signal: 🟢 GREEN (25s)
   - Result: Fast cycle allows traffic flow

2. **Medium Traffic Image**
   - Vehicle Count: 25
   - Congestion: 45%
   - Signal: 🟡 YELLOW (35s)
   - Result: Balanced timing

3. **Heavy Traffic Image**
   - Vehicle Count: 60
   - Congestion: 82%
   - Signal: 🔴 RED (50s)
   - Result: Extended green to clear congestion

## Settings & Customization

### Want to change signal timing?

Edit `backend/utils/vehicleDetector.js`:
- Look for the `predictOptimalTiming` function
- Modify `baseGreenTime` and `baseRedTime` values
- Adjust the congestion percentage thresholds

### Want to change camera FOV?

Edit `backend/utils/vehicleDetector.js`:
- Find the line: `this.cameraFOV = 2.5;`
- Change to your actual camera coverage (in meters)

### Want to add more features?

1. Backend: Modify files in `backend/controllers/`
2. Frontend: Modify files in `frontend/js/`
3. Styling: Modify `frontend/css/styles.css`

## Troubleshooting

### Server won't start
```bash
# Check if Node.js is installed
node --version

# If not installed, download from https://nodejs.org/
# Then try again
```

### Dashboard won't load
```bash
# Make sure server is running
# Check: http://localhost:5000

# Try refreshing the page (Ctrl+R or Cmd+R)
# Check browser console for errors (F12)
```

### Upload fails
- File must be an image (JPG, PNG, GIF, WebP)
- File must be less than 50MB
- Browser must support HTML5 File API

### Help with prediction accuracy?

The system uses simulated ML models. In production:
1. Use actual neural networks (YOLO, Faster R-CNN)
2. Train on real traffic data
3. Fine-tune thresholds
4. Validate accuracy regularly

## Testing with Sample Images

Looking for test images? Try:
- Traffic images from Google Images: "traffic intersection" "traffic light"
- Screenshot your own traffic camera if you have one
- Use any image with dark areas (vehicles) on lighter background

## Keyboard Shortcuts

- **Ctrl + U** (Windows) or **Cmd + U** (Mac): Quick upload image
- **F12**: Open browser developer console
- **Ctrl + R** (Ctrl+Shift+R for hard refresh): Refresh page

## FAQ

**Q: Can I run on a different port?**
A: Edit `backend/server.js`, change `const PORT = process.env.PORT || 5000;`

**Q: How accurate is the vehicle detection?**
A: Current system uses simulated detection. Use trained ML models for real accuracy.

**Q: Can multiple users access simultaneously?**
A: Yes, all users share the same server instance.

**Q: Where are uploaded images stored?**
A: In the `backend/uploads/` folder

**Q: Can I integrate with real cameras?**
A: Yes, modify the image upload endpoint to accept streaming video.

## Next Steps

1. Try uploading multiple images
2. Watch how signals change based on congestion
3. Check the statistics panel
4. Explore the analysis history
5. Consider customizing for your city/intersection

## Support

- Check README.md for detailed documentation
- Review API endpoints in backend/
- Examine controller logic for ML implementation
- Check browser console (F12) for errors

## Production Deployment

When ready to deploy:
1. Use a production database (MongoDB/PostgreSQL)
2. Integrate real vehicle detection models
3. Add authentication for admin panel
4. Set up HTTPS certificate
5. Use Docker for containerization
6. Deploy to cloud (AWS, Azure, GCP, Heroku)
7. Monitor system performance

---

**Enjoy using Smart Traffic Control System!** 🚦
