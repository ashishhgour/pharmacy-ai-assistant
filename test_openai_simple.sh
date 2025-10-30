#!/bin/bash

# Simple OpenAI API Key Test Script

echo "🧪 Testing OpenAI API Key..."
echo ""

# Load .env file
export $(cat .env | grep -v '^#' | xargs)

if [ -z "$OPENAI_API_KEY" ]; then
    echo "❌ ERROR: OPENAI_API_KEY not found in .env file"
    echo "   Make sure you have: OPENAI_API_KEY=sk-... in your .env file"
    exit 1
fi

echo "✅ API Key loaded: ${OPENAI_API_KEY:0:20}...${OPENAI_API_KEY: -10}"
echo ""
echo "🔄 Making test API call to OpenAI..."
echo ""

# Make API call using curl
response=$(curl -s -w "\n%{http_code}" \
  -H "Authorization: Bearer $OPENAI_API_KEY" \
  -H "Content-Type: application/json" \
  "https://api.openai.com/v1/models")

# Extract status code (last line)
http_code=$(echo "$response" | tail -n1)
# Extract body (all but last line)
body=$(echo "$response" | head -n-1)

if [ "$http_code" = "200" ]; then
    echo "✅ SUCCESS! OpenAI API Key is working!"
    echo ""
    echo "📊 Response received successfully"
    echo ""
    
    # Try to extract model count
    model_count=$(echo "$body" | grep -o '"id"' | wc -l | tr -d ' ')
    if [ ! -z "$model_count" ]; then
        echo "Available models in response: $model_count"
    fi
    
    echo ""
    echo "🎉 Your API key is valid and ready to use!"
    echo ""
    echo "✅ Next steps:"
    echo "   1. Your OpenAI integration is ready"
    echo "   2. You can now test chat features in your app"
    echo "   3. Run: flutter run"
    exit 0
else
    echo "❌ ERROR: API call failed"
    echo "   HTTP Status: $http_code"
    echo ""
    echo "Response:"
    echo "$body" | head -20
    echo ""
    
    case "$http_code" in
        401)
            echo "💡 This means your API key is INVALID"
            echo "   Check if you copied it correctly"
            echo "   Get a new key from: https://platform.openai.com/api-keys"
            ;;
        429)
            echo "💡 Rate limit exceeded"
            echo "   Wait a moment and try again"
            ;;
        500)
            echo "💡 OpenAI server error"
            echo "   Try again later"
            ;;
        *)
            echo "💡 Unknown error occurred"
            echo "   Status code: $http_code"
            ;;
    esac
    
    exit 1
fi
