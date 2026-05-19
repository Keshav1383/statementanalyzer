#!/bin/bash

echo "========================================"
echo "  Bank Statement Analyzer API - Setup  "
echo "========================================"

# Check Python
if ! command -v python3 &> /dev/null; then
    echo "ERROR: Python3 not found. Install Python 3.10+ first."
    exit 1
fi

# Create virtual environment if not exists
if [ ! -d "venv" ]; then
    echo "[1/3] Creating virtual environment..."
    python3 -m venv venv
fi

# Activate venv
source venv/bin/activate

# Install dependencies
echo "[2/3] Installing dependencies..."
pip install -r requirements.txt -q

# Check for API key
if [ -z "$ANTHROPIC_API_KEY" ]; then
    echo ""
    echo "⚠️  WARNING: ANTHROPIC_API_KEY not set."
    echo "   /analyze/ai endpoint (AI narrative) will not work."
    echo "   Set it with: export ANTHROPIC_API_KEY=sk-ant-..."
    echo ""
fi

# Start server
echo "[3/3] Starting API server..."
echo ""
echo "  ✅ API running at: http://0.0.0.0:8000"
echo "  📖 Swagger docs:  http://YOUR_SERVER_IP:8000/docs"
echo "  ❤️  Health check:  http://YOUR_SERVER_IP:8000/health"
echo ""
echo "Press Ctrl+C to stop."
echo "========================================"

uvicorn main:app --host 0.0.0.0 --port 8000 --reload
