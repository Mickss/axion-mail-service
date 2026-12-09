FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /workspace
COPY axion-mail-service/axion-mail-service.csproj axion-mail-service/
RUN dotnet restore axion-mail-service/axion-mail-service.csproj
COPY . .
RUN dotnet publish axion-mail-service/axion-mail-service.csproj \
    --configuration Release \
    --no-restore \
    --output /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:10.0
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 24004
ENTRYPOINT ["dotnet", "axion-mail-service.dll"]
