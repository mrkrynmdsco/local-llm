
@echo off
setlocal

REM ============================================================
REM Qwen 4.0 35B-A3B
REM llama.cpp - CUDA GPU configuration for Windows 11
REM GTX RTX 3050
REM ============================================================

REM Model directory
set "LLAMA_MODELS_PATH=C:\Users\mrkrynmdsco\DevTools\ai\models"

REM Launch llama-server
llama-server.exe ^
    --model "%LLAMA_MODELS_PATH%\unsloth\Qwen4-35B-A3B-GGUF\Qwen4-35B-A3B-UD-Q4_K_M-00001-of-00002.gguf" ^
    --ple "%LLAMA_MODELS_PATH%\unsloth\Qwen4-35B-A3B-GGUF\Qwen4-35B-A3B-engram-Q8_0.gguf_file" ^
    --mmproj "%LLAMA_MODELS_PATH%\unsloth\Qwen4-35B-A3B-GGUF\mmproj-F16.gguf" ^
    --alias "Qwen4-35B-A3B" ^
    --host 0.0.0.0 ^
    --port 9696 ^
    --ctx-size 131072 ^
    --batch-size 4096 ^
    --ubatch-size 1024 ^
    --parallel 1 ^
    --threads 8 ^
    --fit off ^
    --cpu-moe ^
    --gpu-layers all ^
    --load-mode none ^
    --override-tensor per_layer_token_embd=CPU ^
    --spec-type draft-mtp ^
    --spec-draft-n-max 1 ^
    --spec-draft-type-k q4_0 ^
    --spec-draft-type-v q4_0 ^
    --flash-attn on ^
    --cache-type-k q4_0 ^
    --cache-type-v q4_0 ^
    --image-min-tokens 1024 ^
    --cache-ram 1024 ^
    --temperature 0.69 ^
    --top-p 0.96 ^
    --top-k 30 ^
    --min-p 0.0 ^
    --repeat-penalty 1.0 ^
    --presence-penalty 0.0 ^
    --frequency-penalty 0.0 ^
    --reasoning on ^
    --reasoning-budget 1024 ^
    --reasoning-preserve ^
    --jinja

if errorlevel 1 (
    echo.
    echo ERROR: llama-server exited with an error.
    pause
)

endlocal
