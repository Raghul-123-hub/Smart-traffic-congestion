#!/bin/bash

# Smart Traffic Control System - Setup Script for Linux/Mac
# This script installs dependencies and starts the server

echo "========================================"
echo "Smart Traffic Control System - Setup"
echo "========================================"
echo ""

# Change to backend directory
cd backend

# Check if node_modules exists
if [ ! -d "node_modules" ]; then
    echo "Installing backend dependencies..."
    npm install
    if [ $? -ne 0 ]; then
        echo "Error installing dependencies!"
        exit 1
    fi
    echo "Dependencies installed successfully!"
else
    echo "Dependencies already installed"
fi

echo ""
echo "========================================"
echo "Starting Smart Traffic Control Server"
echo "========================================"
echo ""
echo "Server will start on http://localhost:5000"
echo ""
echo "Open your browser and go to: http://localhost:5000"
echo ""
echo "Press Ctrl+C to stop the server"
echo ""

npm start
