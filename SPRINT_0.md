\# Sprint 0 · Fundación (Completado)



\*\*Fecha:\*\* 2026-12-29

\*\*Estado:\*\* ✅ Completado



\## Objetivo



Crear la base del proyecto: solución .NET 10, proyecto Flutter Web, primer endpoint de autenticación con PIN + JWT, y login de punta a punta.



\## Entregables



\### Backend (`SeguiPOS\_API`)



\- ✅ Solución .NET 10 (`SeguiPOS\_API.sln`)

\- ✅ 4 proyectos: `SeguiPOS\_API`, `SeguiPOS\_Application`, `SeguiPOS\_Domain`, `SeguiPOS\_Infrastructure`

\- ✅ EF Core 10 con SQL Server 2019 Express (VPS: `contabo.ciberweb.com.mx`)

\- ✅ Entidades: `Usuario`, `Nivel`

\- ✅ `AuthService` (BCrypt) + `JwtService` (HS256)

\- ✅ Endpoints:

&#x20; - `GET /api/health`

&#x20; - `POST /api/auth/login`

&#x20; - `GET /api/auth/me`

\- ✅ Swagger con "Authorize" (JWT)

\- ✅ Serilog (logs a consola y archivo)

\- ✅ Migración inicial aplicada (`usuarios`, `niveles`)

\- ✅ Usuario de prueba: `ADMIN` / PIN `1234`

\- ✅ Commit y push al repo `SeguiPOS-API`



\### Frontend (`SeguiPOS\_App`)



\- ✅ Proyecto Flutter Web (3.44.5)

\- ✅ Dependencias: `flutter\_riverpod`, `go\_router`, `dio`, `flutter\_secure\_storage`, `intl`

\- ✅ Estructura: `core/`, `features/auth/`, `features/home/`, `shared/`

\- ✅ `DioClient` con interceptor de JWT

\- ✅ `AuthRepository` + `AuthRepositoryImpl`

\- ✅ `AuthNotifier` (Riverpod)

\- ✅ Pantalla de login con PIN keypad + teclado físico

\- ✅ Pantalla de home (placeholder)

\- ✅ Router con `go\_router`

\- ✅ Tema claro/oscuro

\- ✅ Test de widget

\- ✅ Commit y push al repo `SeguiPOS-App`



\### Base de datos



\- ✅ BD `sgpapi\_taquei` creada en el VPS

\- ✅ Tablas `usuarios`, `niveles`, `\_\_EFMigrationsHistory`

\- ✅ Usuario `ADMIN` insertado (PIN `1234` hasheado con BCrypt)



\## Cómo correr



\### Backend



```powershell

cd C:\\Aplica\\SeguiPOS\_API\\SeguiPOS\_API

dotnet run



