FROM node:22-alpine AS base
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable && corepack prepare pnpm@latest --activate

# ── Install all dependencies ───────────────────────────────────────────────
FROM base AS deps
WORKDIR /app
COPY pnpm-workspace.yaml pnpm-lock.yaml package.json ./
COPY patches/ ./patches/
COPY lib/ ./lib/
COPY artifacts/virtual-keyboard/package.json ./artifacts/virtual-keyboard/
COPY artifacts/api-server/package.json ./artifacts/api-server/
RUN --mount=type=cache,id=pnpm,target=/pnpm/store \
    pnpm install --frozen-lockfile

# ── Build frontend ─────────────────────────────────────────────────────────
FROM deps AS build-frontend
WORKDIR /app
COPY . .
RUN pnpm --filter @workspace/virtual-keyboard run build

# ── Build API server ───────────────────────────────────────────────────────
FROM deps AS build-api
WORKDIR /app
COPY . .
COPY --from=build-frontend /app/artifacts/virtual-keyboard/dist /app/artifacts/virtual-keyboard/dist
RUN pnpm --filter @workspace/api-server run build

# ── Production image ───────────────────────────────────────────────────────
FROM node:22-alpine AS runner
ENV NODE_ENV=production
ENV PNPM_HOME="/pnpm"
ENV PATH="$PNPM_HOME:$PATH"
RUN corepack enable && corepack prepare pnpm@latest --activate

WORKDIR /app

COPY --from=build-api /app/package.json ./
COPY --from=build-api /app/pnpm-workspace.yaml ./
COPY --from=build-api /app/pnpm-lock.yaml ./
COPY --from=build-api /app/lib ./lib
COPY --from=build-api /app/artifacts/api-server/package.json ./artifacts/api-server/
COPY --from=build-api /app/artifacts/api-server/dist ./artifacts/api-server/dist
COPY --from=build-api /app/artifacts/virtual-keyboard/dist ./artifacts/virtual-keyboard/dist

RUN --mount=type=cache,id=pnpm,target=/pnpm/store \
    pnpm install --prod --frozen-lockfile

EXPOSE 8080

CMD ["pnpm", "--filter", "@workspace/api-server", "run", "start"]
