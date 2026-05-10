# Use the official Ollama base image
FROM ollama/ollama:latest AS model-downloader

FROM ollama-serve & \
     sleep 10 && \
     ollama pull qwen2.5:3b && \
     pkill ollama || true

FROM ollama/ollama:latest

COPY --from=model-downloader /root/.ollama /root/.ollama

# Expose the default port
EXPOSE 7860

HEALTHCHECK --interval=30s --timeout=10s --start-period=60s \
    CMD curl -f https://localhost:11434/api/tags || exit 1

CMD ollama serve & \
    sleep 5 && \
    tail -f /dev/null
