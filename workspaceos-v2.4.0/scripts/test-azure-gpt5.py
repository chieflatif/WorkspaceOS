#!/usr/bin/env python3
"""
Simple test script to verify Azure AI Foundry GPT-5 deployment is working.

This will:
1. Test connection to your Azure endpoint
2. Verify API key works
3. Check if gpt-5 deployment is accessible
4. Make a test request to confirm it's working

Usage:
    python test-azure-gpt5.py
"""

import requests
import json
import sys

# ============================================================================
# CONFIGURATION - UPDATE THESE WITH YOUR VALUES
# ============================================================================

# Get these from Azure portal → Your gpt-5 deployment → Details tab
AZURE_ENDPOINT = "https://cursor-agent.cognitiveservices.azure.com/"  # Base URL (with trailing slash)
DEPLOYMENT_NAME = "gpt-5"  # Your deployment name
API_KEY = "6WYWFzG0tSCiFunCN6R8G333TwAoTbMGJwMHF7slvq3bvipek5eVJQQJ99BJACYeBjFXJ3w3AAABACOGATxR"  # Your actual API key

# Full endpoint URL for chat completions
# Note: Using API version from your full endpoint: 2025-01-01-preview
CHAT_ENDPOINT = f"{AZURE_ENDPOINT}openai/deployments/{DEPLOYMENT_NAME}/chat/completions?api-version=2025-01-01-preview"

# Alternative: If you want to test with the full endpoint directly (uncomment below and comment out above):
# FULL_ENDPOINT = "https://cursor-agent.cognitiveservices.azure.com/openai/deployments/gpt-5/chat/completions?api-version=2025-01-01-preview"

# ============================================================================
# TEST FUNCTION
# ============================================================================

def test_azure_connection():
    """Test Azure AI Foundry connection and GPT-5 deployment."""
    
    print("=" * 60)
    print("Azure AI Foundry GPT-5 Connection Test")
    print("=" * 60)
    print()
    
    # Check if API key is set
    if API_KEY == "YOUR_API_KEY_HERE":
        print("❌ ERROR: Please update API_KEY in the script with your actual key")
        print()
        print("To get your API key:")
        print("1. Go to Azure portal")
        print("2. Navigate to your gpt-5 deployment")
        print("3. Click 'Details' tab")
        print("4. Click 'Reveal' next to Key")
        print("5. Copy and paste into this script")
        return False
    
    # Prepare headers
    headers = {
        "Content-Type": "application/json",
        "api-key": API_KEY
    }
    
    # Prepare test request
    # Note: GPT-5 has specific requirements:
    # - Uses 'max_completion_tokens' instead of 'max_tokens'
    # - Temperature only supports default value (1) or omit it
    payload = {
        "messages": [
            {
                "role": "user",
                "content": "Say 'Connection successful!' if you can read this."
            }
        ],
        "max_completion_tokens": 50  # GPT-5 requires this instead of max_tokens
        # Note: Not including temperature - GPT-5 only supports default value of 1
    }
    
    print(f"Testing endpoint: {CHAT_ENDPOINT}")
    print()
    
    try:
        print("Sending test request...")
        response = requests.post(
            CHAT_ENDPOINT,
            headers=headers,
            json=payload,
            timeout=30
        )
        
        print(f"Status Code: {response.status_code}")
        print()
        
        if response.status_code == 200:
            print("✅ SUCCESS! Connection is working!")
            print()
            result = response.json()
            
            if "choices" in result and len(result["choices"]) > 0:
                message = result["choices"][0]["message"]["content"]
                print("Model Response:")
                print(f"  {message}")
                print()
            
            # Show usage info if available
            if "usage" in result:
                usage = result["usage"]
                print("Token Usage:")
                print(f"  Prompt tokens: {usage.get('prompt_tokens', 'N/A')}")
                print(f"  Completion tokens: {usage.get('completion_tokens', 'N/A')}")
                print(f"  Total tokens: {usage.get('total_tokens', 'N/A')}")
                print()
            
            print("=" * 60)
            print("✅ Your Azure GPT-5 deployment is WORKING!")
            print("=" * 60)
            return True
            
        else:
            print(f"❌ ERROR: Request failed with status {response.status_code}")
            print()
            print("Response:")
            try:
                error_data = response.json()
                print(json.dumps(error_data, indent=2))
            except:
                print(response.text)
            print()
            
            # Common error messages
            if response.status_code == 401:
                print("💡 This usually means: Invalid API key")
                print("   Check that your API key is correct")
            elif response.status_code == 404:
                print("💡 This usually means: Deployment not found")
                print(f"   Check that deployment name '{DEPLOYMENT_NAME}' is correct")
            elif response.status_code == 400:
                print("💡 This usually means: Bad request")
                print("   Check your endpoint URL format")
            
            return False
            
    except requests.exceptions.Timeout:
        print("❌ ERROR: Request timed out")
        print("   Check your internet connection and endpoint URL")
        return False
    except requests.exceptions.ConnectionError as e:
        print(f"❌ ERROR: Connection failed")
        print(f"   {str(e)}")
        print()
        print("💡 Check:")
        print("   - Endpoint URL is correct")
        print("   - Internet connection is working")
        print("   - Azure service is accessible")
        return False
    except Exception as e:
        print(f"❌ ERROR: Unexpected error occurred")
        print(f"   {str(e)}")
        return False


# ============================================================================
# MAIN
# ============================================================================

if __name__ == "__main__":
    print()
    success = test_azure_connection()
    print()
    
    if not success:
        print("=" * 60)
        print("TROUBLESHOOTING:")
        print("=" * 60)
        print()
        print("1. Verify your endpoint URL in Azure portal:")
        print("   - Go to deployment → Details tab")
        print("   - Copy the Target URI")
        print("   - Remove '/openai/deployments/gpt-5/...' from the end")
        print("   - You should have: https://[name].cognitiveservices.azure.com/")
        print()
        print("2. Verify your deployment name:")
        print("   - Should match exactly: gpt-5")
        print()
        print("3. Verify your API key:")
        print("   - Get from Azure portal → Details tab")
        print("   - Click 'Reveal' to see the key")
        print()
        print("4. Make sure your deployment is active:")
        print("   - Status should be 'Succeeded' in Azure portal")
        print()
    
    sys.exit(0 if success else 1)

