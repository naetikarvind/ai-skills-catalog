# Backend Frameworks & Architecture Skills

## General backend architecture & API design

| Skill | What it's for |
|---|---|
| `backend-architect`, `backend-dev-guidelines` | Backend architecture decisions + house conventions |
| `api-and-interface-design`, `api-design-principles`, `api-patterns` | REST/API design fundamentals |
| `api-endpoint-builder` | Scaffold a new endpoint |
| `api-rate-limit-handler` | Rate limiting strategy |
| `api-security-best-practices`, `auth-implementation-patterns` | AuthN/AuthZ and API hardening |
| `openapi-spec-generation` | Generate OpenAPI specs from code |
| `graphql-schema` | GraphQL schema design |
| `database-design` | Schema/index/constraint design |
| `architecture-decision-records`, `architecture-patterns`, `software-architecture`, `senior-architect`, `codebase-design` | General architecture process/docs |

## Domain-driven design & distributed patterns

| Skill | What it's for |
|---|---|
| `domain-driven-design`, `ddd-strategic-design`, `ddd-tactical-patterns`, `ddd-context-mapping` | Full DDD toolchain |
| `cqrs-implementation`, `event-sourcing-architect`, `event-store-design`, `saga-orchestration` | Event-driven/CQRS architecture |
| `microservices-patterns` | Service decomposition, communication patterns |

## Language/framework-specific

| Skill | What it's for |
|---|---|
| `java-backend-skills:java-build`, `:java-design`, `:java-implement`, `:java-idiomatic`, `:java-concurrency`, `:java-performance`, `:java-debugging`, `:java-unit-testing` | Java backend lifecycle |
| `java-backend-skills:spring-boot`, `:spring-data`, `:spring-web`, `:spring-security`, `:spring-testing`, `:spring-observability`, `:spring-integrations` | Spring Boot ecosystem |
| `wordpress-devkit:*` (theme-init, plugin-scaffold, gutenberg-block, db-migration, security-audit, wp-debug, hardening-check, doctor, flush, maintain-wordpress) | WordPress/PHP backend |
| `roblox-dev:roblox-architecture`, `:roblox-datastores`, `:roblox-security`, `:luau-strict-typing` | Roblox/Luau backend (DataStores, server auth) |
| `swiftui-macos-skill`, `write-swift` | Swift-side backend-adjacent code |

## Platform / infra-as-backend (serverless, edge, containers)

| Skill | What it's for |
|---|---|
| `vercel:create-a-backend`, `:vercel-functions`, `:vercel-storage`, `:vercel-sandbox`, `:daemons`, `:queues`, `:workflow`, `:vercel-schedules`, `:vercel-services`, `:ai-gateway`, `:vercel-connect` | Vercel as a full backend compute platform |
| `cloudflare:workers-development`, `:workers-best-practices`, `:durable-objects`, `:agents-sdk`, `:nextjs-on-cloudflare`, `:frameworks-on-cloudflare`, `:wrangler` | Cloudflare Workers backend |
| `docker-skills:docker-project-foundations`, `:docker-compose-patterns`, `:docker-build-strategies`, `:docker-agent-deploy`, `:docker-agent-run`, `:docker-sandboxes-*` | Containerized backend deploy |
| `k8s-deploy` (agent-architecture-designer), `agentic-council:deployment-plan` | Kubernetes deployment |

## GH-installable backend framework sources

| Framework | Install | Source |
|---|---|---|
| Express.js | `npm i express` | https://github.com/expressjs/express |
| NestJS | `npx @nestjs/cli new` | https://github.com/nestjs/nest |
| Fastify | `npm i fastify` | https://github.com/fastify/fastify |
| Hono (edge-friendly) | `npm create hono@latest` | https://github.com/honojs/hono |
| FastAPI (Python) | `pip install fastapi` | https://github.com/fastapi/fastapi |
| Spring Boot (Java) | `start.spring.io` initializr, or Spring Boot skills above | https://github.com/spring-projects/spring-boot |
| Next.js official skills | `npx skills add vercel/next.js --skill next-dev-loop` | https://github.com/vercel/next.js |
| Anthropic skills (general agent patterns usable server-side) | clone + copy into `~/.claude/skills/` | https://github.com/anthropics/skills |
