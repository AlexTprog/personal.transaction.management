FROM mcr.microsoft.com/dotnet/sdk:11.0 AS build
WORKDIR /src

COPY src/personal.transaction.management.domain/personal.transaction.management.domain.csproj \
     src/personal.transaction.management.domain/
COPY src/personal.transaction.management.application/personal.transaction.management.application.csproj \
     src/personal.transaction.management.application/
COPY src/personal.transaction.management.infrastructure/personal.transaction.management.infrastructure.csproj \
     src/personal.transaction.management.infrastructure/
COPY src/personal.transaction.management.api/personal.transaction.management.api.csproj \
     src/personal.transaction.management.api/

RUN dotnet restore src/personal.transaction.management.api/personal.transaction.management.api.csproj

COPY . .
RUN dotnet publish src/personal.transaction.management.api/personal.transaction.management.api.csproj \
     -c Release \
     -o /app/publish \
     --no-restore

FROM mcr.microsoft.com/dotnet/aspnet:11.0 AS final
WORKDIR /app

COPY --from=build /app/publish .

EXPOSE 8080
ENTRYPOINT ["dotnet", "personal.transaction.management.api.dll"]
