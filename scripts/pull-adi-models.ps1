$ErrorActionPreference = "Stop"

$models = @(
  "hf.co/AdvancedDataIntelligence/adi-qwen3.5-4b-glm5.2-general-GGUF:Q4_K_M",
  "hf.co/AdvancedDataIntelligence/adi-qwen3.5-9b-glm5.2-general-GGUF",
  "hf.co/AdvancedDataIntelligence/adi-qwen3-8b-glm5.2-general-GGUF:Q4_K_M",
  "hf.co/AdvancedDataIntelligence/adi-qwen2.5-coder-7b-kimi2.7-code-GGUF:Q4_K_M"
)

foreach ($model in $models) {
  Write-Host "Pulling $model"
  ollama pull $model
}

ollama list

