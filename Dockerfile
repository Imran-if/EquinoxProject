FROM mcr.microsoft.com/dotnet/sdk:6.0 AS build
WORKDIR /src
COPY . .
RUN dotnet restore "Equinox.sln"
RUN dotnet build "Equinox.sln" --configuration Release
RUN dotnet publish "src/Equinox.UI.Web/Equinox.UI.Web.csproj" --configuration Release --output /app/publish

FROM ://microsoft.com AS launch
ENV ASPNETCORE_ENVIRONMENT=Development
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80
EXPOSE 443
WORKDIR /app
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Equinox.UI.Web.dll"]
