# PgVector Solution

## Project Structure

- **PgVector.Articles** — Minimal API (ASP.NET Core, net10.0). Entry point for the web service.
- **PgVector.Articles.AppHost** — .NET Aspire AppHost. Orchestrates all projects during development.
- **PgVector.Articles.ServiceDefaults** — Aspire ServiceDefaults class library. Shared OpenTelemetry, health checks, and service discovery config applied to all services.

## Dependency Graph

```
AppHost → Articles
AppHost → ServiceDefaults
Articles → ServiceDefaults
```

## Build & Run

```bash
# Build entire solution
dotnet build

# Run via Aspire (starts all services + dashboard)
dotnet run --project PgVector.Articles.AppHost
```

## Prerequisites

- .NET 10 SDK
- Docker or Podman (required at runtime for Aspire resource containers)

## Conventions

- All projects target `net10.0`
- Minimal APIs only (no MVC controllers)
- `ServiceDefaults` applies OpenTelemetry traces/metrics and standard health check endpoints — call `builder.AddServiceDefaults()` in each service's `Program.cs`
