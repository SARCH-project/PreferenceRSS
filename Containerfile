FROM ghcr.io/astral-sh/uv:python3.12-bookworm-slim

WORKDIR /app

COPY pyproject.toml uv.lock ./

# --frozen ensures the build uses exactly what's in uv.lock.
# --no-install-project lets Docker/Podman cache dependency installation separately from your source code, making rebuilds much faster.
RUN uv sync --frozen --no-install-project

COPY . .
RUN uv sync --frozen

CMD ["uv", "run", "fastapi", "dev", "--host", "0.0.0.0", "--port", "8000"]