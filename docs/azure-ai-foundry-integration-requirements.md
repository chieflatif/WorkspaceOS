---
type: documentation
status: active
created: 2025-10-29
updated: 2025-10-29
tags: [azure, ai-foundry, integration, requirements]
summary: Clear articulation of Azure AI Foundry integration requirements for service providers
---

# Azure AI Foundry Integration Requirements

## Use Case Summary

I have deployed multiple AI models through Azure AI Foundry (formerly Azure OpenAI) and need to integrate these models with third-party development tools and services, specifically for:

- **Multi-model access**: I have deployed 4+ different models (DeepSeek-R1, GPT-5-mini, O3-mini, Grok-4-fast-reasoning) each with unique deployment names
- **Dynamic model switching**: I need to switch between models based on task requirements (coding, reasoning, strategy, content creation) without manual configuration changes
- **Unified endpoint**: I need a single API endpoint that can route requests to different Azure deployments based on model selection
- **Cost optimization**: Using $5,000 Azure credits instead of paying $600/month for subscription services

## Technical Requirements

### Azure AI Foundry Setup
- **Service Type**: Azure AI Foundry (upgraded from Azure OpenAI)
- **Models Deployed**: Multiple models with unique deployment names
  - Example deployment names: `deepseek-r1`, `gpt-5-mini`, `o3-mini`, `grok-4-fast-reasoning`
- **Authentication**: Azure API keys and endpoint URLs are available
- **Endpoint Format**: Azure AI Foundry project endpoint (e.g., `https://[resource].services.ai.azure.com/api/projects/[project-name]`)

### Integration Needs

#### Required Capabilities
1. **OpenAI-Compatible API**: Service must support OpenAI-compatible API format OR Azure OpenAI API format
2. **Model Routing**: Ability to route requests to different Azure deployments based on model parameter/selection
3. **Multiple Deployment Support**: Handle 4+ different deployment names from single Azure resource
4. **Dynamic Model Selection**: Switch models via dropdown/selector UI without changing API keys or endpoints
5. **Model Name Mapping**: Map user-friendly model names (e.g., "GPT-4", "DeepSeek") to Azure deployment names

#### Current Limitations with Direct Integration
- **Single Deployment Per Config**: Most services only support one Azure deployment name per configuration
- **No Native Multi-Model Switching**: Services don't automatically detect or list Azure deployments in model selector
- **API Compatibility**: Newer models (GPT-5, O3) may use different API formats than standard OpenAI completions API

## Specific Use Cases

### Use Case 1: Development IDE Integration
**Service**: Cursor IDE (or similar code editor)
**Challenge**: Cursor's Azure OpenAI integration only supports one deployment name. To switch models, users must manually change the deployment name in settings.
**Desired Solution**: 
- Single endpoint configuration that maps to multiple Azure deployments
- Model dropdown in IDE shows all available models
- Selecting a model automatically routes to corresponding Azure deployment

### Use Case 2: General AI Application Integration
**Services**: Any application that supports OpenAI-compatible APIs
**Challenge**: Applications expect single model endpoint, but we need multiple models
**Desired Solution**:
- Proxy/router service that presents unified OpenAI-compatible endpoint
- Model parameter in API calls maps to correct Azure deployment
- All requests authenticated with single Azure API key

## Potential Solutions We're Exploring

1. **Proxy Gateway**: Lightweight proxy server (e.g., LiteLLM) that routes requests
2. **API Management Layer**: Azure API Management or similar routing solution
3. **Service Provider Native Support**: Direct multi-deployment support in target services
4. **Model Aggregation Service**: Third-party service that aggregates multiple Azure deployments

## Questions for Service Providers

When evaluating a service or requesting support, I need to know:

1. **Azure AI Foundry Support**: Does your service support Azure AI Foundry endpoints (not just standard Azure OpenAI)?
2. **Multiple Deployment Handling**: Can your service handle multiple deployment names from a single Azure resource?
3. **Model Selection UI**: Do you provide a model selector that can list/switch between Azure deployments?
4. **API Format Compatibility**: Which API format do you use? (OpenAI completions, Azure OpenAI, or custom)
5. **Deployment Name Mapping**: Can we configure model name → deployment name mappings?
6. **Proxy/Override Support**: Can we use a proxy URL with "Override Base URL" feature that routes to Azure?

## Current Workarounds Being Considered

1. **Manual Configuration Switching**: Change deployment name in settings when switching models (not ideal - too slow)
2. **Multiple Service Accounts**: Create separate configurations for each model (not ideal - cumbersome)
3. **LiteLLM Proxy Setup**: Local proxy server that handles routing (requires technical setup)
4. **Keep Subscription Service**: Maintain one paid subscription for native multi-model support (defeats cost optimization goal)

## Success Criteria

A successful solution would provide:

✅ Single configuration (API key + endpoint)  
✅ Access to 4+ Azure deployments  
✅ UI-based model switching (dropdown/selector)  
✅ No manual configuration changes when switching models  
✅ Uses Azure credits, not additional subscription costs  
✅ Works with Azure AI Foundry format (not just legacy Azure OpenAI)

## Technical Details for Support

**Azure Resource Type**: Azure AI Foundry (upgraded from Azure OpenAI)  
**API Format**: Azure OpenAI compatible (may need OpenAI-compatible proxy layer)  
**Authentication**: Azure API Key + Project Endpoint  
**Model Access**: Multiple deployments under single Azure resource  
**Endpoints**: Project-level endpoints (not deployment-specific endpoints)

