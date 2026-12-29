\# SeguiPOS · Documento Maestro del Proyecto



\*\*Versión:\*\* 1.0

\*\*Fecha:\*\* 2026-12-29

\*\*Autor:\*\* Equipo SeguiPOS (Auditoría y Diseño)

\*\*Estado:\*\* Fase 0 cerrada al 100% · Fase 1 por arrancar



\---



\## 1. Contexto



SeguiPOS es un sistema de Punto de Venta (POS) para restaurantes que lleva \*\*20 años en producción\*\*. Está desarrollado en ASP Classic (VBScript) con algunos módulos en .NET Framework 3.5 (WebForms), y base de datos SQL Server 2019 Express. El objetivo es \*\*modernizarlo\*\* con tecnología actual: Flutter Web (frontend) + .NET 10 (backend) + SQL Server (base de datos), con arquitectura de instalación independiente por restaurante.



\### 1.1 Objetivo del proyecto



\- \*\*Migrar SeguiPOS\*\* de ASP Classic a .NET 10 + Flutter Web

\- \*\*Preservar\*\* la funcionalidad de negocio (POS, inventario, facturación, reportes, etc.)

\- \*\*Mejorar\*\* lo que tiene limitaciones (sin FKs, sin cierre de caja formal, sin facturación electrónica, sin KDS, sin kiosko)

\- \*\*Agregar\*\* funcionalidades nuevas (KDS, kiosko de comensales, dashboard en tiempo real, facturación electrónica CFDI 4.0)

\- \*\*Vender\*\* a restaurantes nuevos (empezando por "Restaurante Taqueiros") y migrar un cliente piloto



\### 1.2 Alcance



\- \*\*Fase 0\*\* (cerrada): Auditoría y diseño

\- \*\*Fase 1\*\* (por arrancar): Implementación

\- \*\*Fase 2\*\*: Migración del cliente piloto

\- \*\*Fase 3\*\*: Evolución continua



\---



\## 2. Decisiones tomadas



\### 2.1 Stack técnico



| Componente | Tecnología | Versión | Notas |

|---|---|---|---|

| \*\*Backend\*\* | .NET | 10 | SDK 10.0.301 instalado |

| \*\*API\*\* | ASP.NET Core Web API | 10 | REST |

| \*\*Base de datos\*\* | SQL Server | 2019 Express | Migrar a Standard si crece |

| \*\*ORM\*\* | Entity Framework Core | 10 | |

| \*\*Autenticación\*\* | PIN + JWT | - | PIN único por usuario |

| \*\*Hash de PIN\*\* | BCrypt | `BCrypt.Net-Next` | |

| \*\*Tiempo real\*\* | SignalR | 10 | Para KDS y dashboard |

| \*\*Frontend\*\* | Flutter Web | 3.44.5 | Todos los dispositivos |

| \*\*Estado en Flutter\*\* | Riverpod | - | |

| \*\*Navegación\*\* | go\_router | - | |

| \*\*HTTP\*\* | Dio | - | |

| \*\*Impresión\*\* | ESC/POS directo | - | Térmicas 80mm |

| \*\*Pagos\*\* | Openpay | - | Test ahora, producción después |

| \*\*Facturación\*\* | Solución Factible | - | SOAP, CFDI 4.0 |

| \*\*CI/CD\*\* | GitHub Actions | - | |



\### 2.2 Despliegue



\*\*Modelo:\*\* Instalación independiente por restaurante.



\- \*\*Backend .NET\*\* corre en el \*\*servidor del restaurante\*\* (PC o servidor físico)

\- \*\*SQL Server\*\* corre en el mismo servidor (o en VPS, configurable)

\- \*\*Flutter Web\*\* es servido por el backend

\- \*\*Impresoras\*\* están en la red local (cola de Windows o IP)

\- \*\*Openpay\*\* y \*\*Solución Factible\*\* se acceden por internet

\- \*\*El servidor siempre tiene internet\*\*



\### 2.3 Repositorios y directorios



| Repo GIT | Directorio local | Propósito |

|---|---|---|

| `github.com/rfvaldezv/SeguiPOS-API` | `C:\\Aplica\\SeguiPOS\_API` | Backend .NET 10 |

| `github.com/rfvaldezv/SeguiPOS-App` | `C:\\Aplica\\SeguiPOS\_App` | Frontend Flutter Web (meseros, caja) |

| `github.com/rfvaldezv/SeguiPOS-Kiosko` | `C:\\Aplica\\SeguiPOS\_Kiosko` | Kiosko de comensales (Flutter Web) |



\### 2.4 Base de datos de desarrollo



\- \*\*Nombre:\*\* `sgpapi\_taquei`

\- \*\*Restaurante:\*\* Restaurante Taqueiros

\- \*\*Ubicación:\*\* SQL Server 2019 Express en el servidor de desarrollo

\- \*\*Estado:\*\* ya generada



\### 2.5 Idioma



\- \*\*Todos los mensajes, validaciones, errores y textos de UI en español México\*\*

\- \*\*Código (nombres de variables, clases, métodos) en inglés\*\* (estándar de la industria)

\- \*\*Comentarios en español México\*\*



\---



\## 3. Cliente piloto: Restaurante Taqueiros



\### 3.1 Datos del cliente



| Dato | Valor |

|---|---|

| \*\*Turnos/día\*\* | 2 (1-3) |

| \*\*Ventas/día (normal)\*\* | 250 |

| \*\*Ventas/día (alto)\*\* | 500 |

| \*\*Usuarios promedio\*\* | 6 |

| \*\*Terminales\*\* | 1 PC (caja) + 15 iPads (comanderas) + 3 impresoras (caja, caliente, bar) |

| \*\*Platos\*\* | 100 |

| \*\*Inventario\*\* | Parcial (bebidas), sin recetas por ahora |

| \*\*Facturación\*\* | Solución Factible (SOAP, CFDI 4.0) |

| \*\*Hardware\*\* | PC con suficiente RAM, SSD, red |

| \*\*Red\*\* | WiFi + Gigabit Ethernet, eficiente |

| \*\*Internet\*\* | Sí |

| \*\*Volumen anual\*\* | \~1,000,000-2,500,000 filas |



\### 3.2 Funcionalidades del cliente piloto



\*\*Se preservan:\*\*

\- POS (mesas, cuenta, cobro)

\- Propinas

\- División de cuenta (partes iguales, por producto, mixta)

\- Agrupación de mesas (unión de mesas)

\- Mesas virtuales (para dividir, para kiosko, para llevar)

\- Paquetes/combos

\- Descuentos con autorización

\- Impresión a cocina (comanda)

\- Cierre de venta (transaccional)

\- Inventario (descuento por receta, parcial)

\- Facturación (por cargo, parcial, con cliente)

\- CxC (clientes con crédito)

\- Reportes

\- Comensales (con cabecera de arranque, marca de origen)

\- Retiros de caja

\- Abrir cajón (con PIN)

\- Bitácora (accesos, acciones)



\*\*Se agregan:\*\*

\- Facturación electrónica (CFDI 4.0, Solución Factible)

\- Cancelación electrónica

\- Facturación al público en general

\- Facturación global (un CFDI con N cheques)

\- Apertura de caja (fondo inicial, turno)

\- Cierre de caja (conteo, conciliación, corte Z)

\- Entrega de turno

\- KDS (Kitchen Display System, opcional)

\- Kiosko de comensales (fase 7-8)

\- Dashboard del dueño (tiempo real)

\- Editor de planos (fase posterior)

\- Hostess / cola de espera (fase posterior)

\- Secciones temporales (fin de semana, eventos)

\- Tipos de destino (caliente, fría, bar, caja, postres)

\- Pago con Openpay (tokenización + cargo)

\- Portal de autofacturación (cliente)



\*\*Se descartan:\*\*

\- Hotel (interfaz\_hotel, room\_service, exige\_huesped, cve\_corp, cve\_hote, intencasa\_pos, intpos)

\- Payworks (reemplazado por Openpay)

\- Promociones (no se usan hoy)

\- Días especiales de impresión (SPECIAL\_DAYS)

\- Comensales individuales (SHOW\_COMMENSAL = N)

\- Pagos con tarjeta separados (ac\_pagos.asp es retiros de caja, no pagos con tarjeta)



\---



\## 4. Modelo de datos



\### 4.1 Sistema viejo (referencia)



\*\*85 tablas, \~60 con datos.\*\*



\*\*Tablas activas principales:\*\*

\- `usuarios`, `niveles`, `accesos`, `programas`, `menu` (seguridad)

\- `planos`, `mesas`, `tipmod`, `tipest` (mesas)

\- `platos`, `categorias`, `categoriasrep`, `gplato`, `modificadores`, `impuestos`, `monedas`, `unidades`, `conversiones` (catálogo)

\- `platoingr` (ingredientes)

\- `paquetesgral`, `paquetesdeta` (paquetes/combos)

\- `configgral`, `configpos`, `configimpr`, `configchk`, `folios` (configuración)

\- `fpago`, `cargos`, `descuentos`, `cancela`, `documentos`, `causas` (catálogos de negocio)

\- `recetas`, `recetasgral`, `productos`, `almacenes`, `catprod`, `tiposmovs`, `tipomovs`, `tiponat` (inventario)

\- `clientes`, `empresas2`, `empresa`, `region`, `subregion` (clientes)

\- `venta\_hoy`, `orden\_hoy`, `ingresos\_hoy`, `divcta\_hoy` (operación diaria)

\- `venta`, `orden`, `ingresos`, `divcta` (histórico)

\- `transacc\_alma`, `mov\_alma` (inventario)

\- `accbita` (auditoría)



\*\*Tablas vacías (no se usan):\*\*

\- `factgral`, `factgral2`, `factdeta`, `factdeta2`, `factdatos` (facturación manual)

\- `venta\_huesped`, `rel\_front`, `venta\_rc` (hotel)

\- `promocion`, `promociongral` (promociones)

\- `proveedores` (no se usa)

\- `opercaja` (no se usa — se usa `caja\_movimientos` en el nuevo)

\- `tcambio`, `titnobi`, `idioma`, `usumesa`, `grupo`, `causas`, `empresaf`, `empresas` (no se usan)



\*\*No hay foreign keys.\*\* La integridad se mantiene en el código. \*\*En el nuevo sistema: agregar FKs.\*\*



\*\*Stored procedures:\*\* 7 (5 de diagramas, `spGet\_divcta\_hoy`, 4 de stock).

\*\*Triggers:\*\* 1 (`Tgr\_Ins\_Accesos\_From\_Programas`).

\*\*Functions:\*\* 1 (`fn\_diagramobjects` — de diagramas).



\### 4.2 Sistema nuevo (propuesta)



\*\*Cambios principales:\*\*



\- \*\*Agregar FKs\*\* (integridad referencial)

\- \*\*Renombrar tablas `\*\_hoy`\*\* → mantener el patrón, pero con mejores nombres

\- \*\*Agregar tablas nuevas:\*\*

&#x20; - `cajas`, `caja\_movimientos`, `cortes\_z` (cierre de caja formal)

&#x20; - `facturas`, `factura\_ventas`, `factura\_conceptos`, `factura\_concepto\_detalle`, `venta\_facturas` (facturación electrónica)

&#x20; - `destinos`, `impresoras`, `pantallas`, `tipos\_destino` (impresión/KDS)

&#x20; - `secciones` (zonas con vigencia)

&#x20; - `venta\_detalle\_ingredientes` (ingredientes por plato)

&#x20; - `bitacora` (auditoría)

\- \*\*Renombrar/actualizar:\*\*

&#x20; - `planos` → `secciones`

&#x20; - `configimpr` → `impresoras`

&#x20; - `platos.cve\_impr` → `platos.tipo\_destino\_id` (apunta a `tipos\_destino`)

&#x20; - `platos.media` → `platos.permite\_media`

&#x20; - `platos.paquete` → `platos.es\_paquete`

&#x20; - `platos.inventario` → `platos.descuenta\_inventario`

&#x20; - `platos.imprime` → `platos.imprime\_en\_cocina`

&#x20; - `platos.estatus` → `platos.estado` (enum: activo, deshabilitado, agotado)

&#x20; - `orden\_hoy.impreso` → `orden\_hoy.enviado` (a destino)

&#x20; - `orden\_hoy.stat\_prep` → `orden\_hoy.estado\_preparacion` (enum: PENDIENTE, LISTO, ENTREGADO)

&#x20; - `orden\_hoy.desc\_plato` → `orden\_hoy.descripcion\_plato` (snapshot)

&#x20; - `orden\_hoy.comensal` → `orden\_hoy.numero\_comensal`

&#x20; - `orden\_hoy.comensal\_marca` → `orden\_hoy.marca\_comensal` (para mesas unidas)

&#x20; - `orden\_hoy.lista\_ingr` → `orden\_hoy.lista\_ingredientes`

&#x20; - `orden\_hoy.lista\_modi` → `orden\_hoy.lista\_modificadores`

&#x20; - `orden\_hoy.group\_order` → `orden\_hoy.grupo\_orden`

\- \*\*Agregar campos:\*\*

&#x20; - `venta\_hoy.seccion\_id` (antes `cve\_plan`)

&#x20; - `venta\_hoy.origen` (`MESERO`, `KIOSKO`, `WEB`)

&#x20; - `venta\_hoy.webid` (token del QR)

&#x20; - `venta\_hoy.comensal\_inicio` (cabecera de arranque)

&#x20; - `venta\_hoy.reagrupado`, `fecha\_reagrupacion`, `usu\_reagrupacion`

&#x20; - `venta\_hoy.absorbida\_por\_venta\_id`, `fecha\_absorcion`, `usu\_absorcion`

&#x20; - `venta\_hoy.facturado`, `facturado\_total`

&#x20; - `mesas.es\_virtual`, `mesa\_origen\_id`, `orden\_virtual`, `nombre\_virtual`, `mesa\_unida\_a\_id`

&#x20; - `orden\_hoy.destino\_id`, `fecha\_comanda`, `fecha\_listo`, `usu\_listo`, `fecha\_entregado`, `usu\_entregado`, `tiempo\_prep\_real`, `tiempo\_servicio`, `tiempo\_en\_pase`

&#x20; - `orden\_hoy.movido\_de\_venta\_id`, `mesa\_origen\_id`, `fecha\_movimiento`, `usu\_movimiento`



\*\*Ver el Documento de Modelo de Datos (sección 5) para el detalle completo.\*\*



\---



\## 5. Modelo de datos nuevo (detalle)



\### 5.1 Tablas de seguridad



```sql

CREATE TABLE usuarios (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(20) NOT NULL UNIQUE,   -- 'CVE\_USU' del sistema viejo

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   pin\_hash            VARCHAR(255) NOT NULL,          -- BCrypt

&#x20;   nivel\_id            INT NOT NULL,

&#x20;   activo              BIT NOT NULL DEFAULT 1,

&#x20;   permite\_abrir\_cajon BIT NOT NULL DEFAULT 0,         -- 'cajon' del sistema viejo

&#x20;   cve\_xref            VARCHAR(254),

&#x20;   fecha\_creacion      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_creacion    VARCHAR(20),

&#x20;   fecha\_modificacion  DATETIME,

&#x20;   usuario\_modificacion VARCHAR(20),

&#x20;   FOREIGN KEY (nivel\_id) REFERENCES niveles(id)

);



CREATE TABLE niveles (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   ver\_credito         BIT NOT NULL DEFAULT 0,         -- 'see\_credit'

&#x20;   ver\_tarifas         BIT NOT NULL DEFAULT 0,         -- 'see\_rate'

&#x20;   ver\_alertas         BIT NOT NULL DEFAULT 0,         -- 'see\_alert'

&#x20;   ver\_sus\_ventas      BIT NOT NULL DEFAULT 0,         -- 'see\_their\_sales'

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE programas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(20) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   tabla               VARCHAR(50),

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE permisos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   nivel\_id            INT NOT NULL,

&#x20;   programa\_id         INT NOT NULL,

&#x20;   acceso              BIT NOT NULL DEFAULT 0,

&#x20;   alta                BIT NOT NULL DEFAULT 0,

&#x20;   cambio              BIT NOT NULL DEFAULT 0,

&#x20;   baja                BIT NOT NULL DEFAULT 0,

&#x20;   FOREIGN KEY (nivel\_id) REFERENCES niveles(id),

&#x20;   FOREIGN KEY (programa\_id) REFERENCES programas(id)

);



CREATE TABLE bitacora (

&#x20;   id                  BIGINT IDENTITY PRIMARY KEY,

&#x20;   fecha               DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_id          INT,

&#x20;   accion              VARCHAR(50) NOT NULL,

&#x20;   detalle             VARCHAR(500),

&#x20;   ip                  VARCHAR(50),

&#x20;   FOREIGN KEY (usuario\_id) REFERENCES usuarios(id)

);

```



\### 5.2 Tablas de mesas y secciones



```sql

CREATE TABLE secciones (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   descripcion         VARCHAR(500),

&#x20;   tipo                VARCHAR(20) NOT NULL DEFAULT 'PERMANENTE',  -- 'PERMANENTE' | 'TEMPORAL'

&#x20;   fecha\_inicio        DATE,

&#x20;   fecha\_fin           DATE,

&#x20;   lunes               BIT NOT NULL DEFAULT 1,

&#x20;   martes              BIT NOT NULL DEFAULT 1,

&#x20;   miercoles           BIT NOT NULL DEFAULT 1,

&#x20;   jueves              BIT NOT NULL DEFAULT 1,

&#x20;   viernes             BIT NOT NULL DEFAULT 1,

&#x20;   sabado              BIT NOT NULL DEFAULT 1,

&#x20;   domingo             BIT NOT NULL DEFAULT 1,

&#x20;   hora\_inicio         TIME,

&#x20;   hora\_fin            TIME,

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   color               VARCHAR(10),

&#x20;   orden               INT NOT NULL DEFAULT 0

);



CREATE TABLE mesas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   descripcion         VARCHAR(50) NOT NULL,

&#x20;   seccion\_id          INT NOT NULL,

&#x20;   pos\_x               DECIMAL(5,2),

&#x20;   pos\_y               DECIMAL(5,2),

&#x20;   ancho               INT NOT NULL DEFAULT 1,

&#x20;   alto                INT NOT NULL DEFAULT 1,

&#x20;   forma               VARCHAR(20),                    -- 'CUADRADA', 'REDONDA', 'RECTANGULAR', 'OVALADA'

&#x20;   capacidad           INT,

&#x20;   es\_virtual          BIT NOT NULL DEFAULT 0,

&#x20;   mesa\_origen\_id      INT,

&#x20;   orden\_virtual       VARCHAR(10),

&#x20;   nombre\_virtual      VARCHAR(50),

&#x20;   mesa\_unida\_a\_id     INT,

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   FOREIGN KEY (seccion\_id) REFERENCES secciones(id),

&#x20;   FOREIGN KEY (mesa\_origen\_id) REFERENCES mesas(id),

&#x20;   FOREIGN KEY (mesa\_unida\_a\_id) REFERENCES mesas(id)

);

```



\### 5.3 Tablas de catálogo



```sql

CREATE TABLE categorias (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   categoria\_padre\_id  INT,

&#x20;   imagen\_url          VARCHAR(254),

&#x20;   orden               INT NOT NULL DEFAULT 0,

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   FOREIGN KEY (categoria\_padre\_id) REFERENCES categorias(id)

);



CREATE TABLE categorias\_reporte (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   categoria\_padre\_id  INT,

&#x20;   imagen\_url          VARCHAR(254),

&#x20;   orden               INT NOT NULL DEFAULT 0,

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   FOREIGN KEY (categoria\_padre\_id) REFERENCES categorias\_reporte(id)

);



CREATE TABLE grupos\_plato (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE impuestos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   tasa                DECIMAL(5,4) NOT NULL,          -- 0.16 = 16%

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE monedas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE tipos\_destino (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,    -- 'CALIENTE', 'FRIA', 'BAR', 'CAJA', 'POSTRES'

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   descripcion         VARCHAR(500),

&#x20;   activo              BIT NOT NULL DEFAULT 1,

&#x20;   orden               INT NOT NULL DEFAULT 0

);



CREATE TABLE platos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   nombre\_corto        VARCHAR(20) NOT NULL,

&#x20;   categoria\_id        INT,

&#x20;   subcategoria\_id     INT,

&#x20;   grupo\_plato\_id      INT,

&#x20;   descripcion         VARCHAR(500),

&#x20;   precio              DECIMAL(18,2) NOT NULL,

&#x20;   precio\_media        DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   precio\_paquete      DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   permite\_media       BIT NOT NULL DEFAULT 0,

&#x20;   es\_paquete          BIT NOT NULL DEFAULT 0,

&#x20;   tiempo\_preparacion  INT NOT NULL DEFAULT 0,         -- segundos

&#x20;   imagen\_url          VARCHAR(254),

&#x20;   descuenta\_inventario BIT NOT NULL DEFAULT 0,

&#x20;   imprime\_en\_cocina   BIT NOT NULL DEFAULT 1,

&#x20;   tipo\_destino\_id     INT,                            -- destino (caliente, fría, bar, caja)

&#x20;   estado              VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',  -- 'ACTIVO' | 'DESHABILITADO' | 'AGOTADO'

&#x20;   moneda\_id           INT,

&#x20;   impuesto\_1\_id       INT,

&#x20;   impuesto\_2\_id       INT,

&#x20;   impuesto\_3\_id       INT,

&#x20;   imprimir\_negrita    BIT NOT NULL DEFAULT 0,

&#x20;   imprimir\_al\_final   BIT NOT NULL DEFAULT 0,

&#x20;   imprimir\_desde\_mesa BIT NOT NULL DEFAULT 0,

&#x20;   estado\_mesa\_siguiente VARCHAR(10),                  -- 'cve\_modo' del sistema viejo

&#x20;   categoria\_reporte\_id INT,

&#x20;   subcategoria\_reporte\_id INT,

&#x20;   orden               INT NOT NULL DEFAULT 0,

&#x20;   orden\_reporte       INT NOT NULL DEFAULT 0,

&#x20;   cve\_xref            VARCHAR(254),

&#x20;   fecha\_creacion      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_creacion    VARCHAR(20),

&#x20;   fecha\_modificacion  DATETIME,

&#x20;   usuario\_modificacion VARCHAR(20),

&#x20;   FOREIGN KEY (categoria\_id) REFERENCES categorias(id),

&#x20;   FOREIGN KEY (subcategoria\_id) REFERENCES categorias(id),

&#x20;   FOREIGN KEY (grupo\_plato\_id) REFERENCES grupos\_plato(id),

&#x20;   FOREIGN KEY (tipo\_destino\_id) REFERENCES tipos\_destino(id),

&#x20;   FOREIGN KEY (moneda\_id) REFERENCES monedas(id),

&#x20;   FOREIGN KEY (impuesto\_1\_id) REFERENCES impuestos(id),

&#x20;   FOREIGN KEY (impuesto\_2\_id) REFERENCES impuestos(id),

&#x20;   FOREIGN KEY (impuesto\_3\_id) REFERENCES impuestos(id),

&#x20;   FOREIGN KEY (categoria\_reporte\_id) REFERENCES categorias\_reporte(id),

&#x20;   FOREIGN KEY (subcategoria\_reporte\_id) REFERENCES categorias\_reporte(id)

);



CREATE TABLE ingredientes (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   precio              DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE plato\_ingredientes (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   plato\_id            INT NOT NULL,

&#x20;   ingrediente\_id      INT NOT NULL,

&#x20;   precio              DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   es\_default          BIT NOT NULL DEFAULT 0,

&#x20;   FOREIGN KEY (plato\_id) REFERENCES platos(id),

&#x20;   FOREIGN KEY (ingrediente\_id) REFERENCES ingredientes(id)

);



CREATE TABLE paquetes (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   precio              DECIMAL(18,2) NOT NULL,

&#x20;   tipo                VARCHAR(10),

&#x20;   activo              BIT NOT NULL DEFAULT 1

);



CREATE TABLE paquete\_platos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   paquete\_id          INT NOT NULL,

&#x20;   plato\_id            INT NOT NULL,

&#x20;   porcentaje          DECIMAL(5,2) NOT NULL,

&#x20;   FOREIGN KEY (paquete\_id) REFERENCES paquetes(id),

&#x20;   FOREIGN KEY (plato\_id) REFERENCES platos(id)

);

```



\### 5.4 Tablas de ventas y pagos



```sql

CREATE TABLE ventas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   folio               VARCHAR(20) NOT NULL UNIQUE,

&#x20;   mesa\_id             INT,

&#x20;   seccion\_id          INT NOT NULL,

&#x20;   mesero\_id           INT,

&#x20;   num\_personas        INT NOT NULL DEFAULT 1,

&#x20;   estado              VARCHAR(20) NOT NULL,           -- 'ABIERTA' | 'COMIENDO' | 'ESPERANDO' | 'CERRANDO' | 'CERRADA' | 'CANCELADA' | 'RESERVADA'

&#x20;   subtotal            DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   impuesto            DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   descuento           DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   total               DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   propina             DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   tipo\_propina        VARCHAR(10),

&#x20;   forma\_pago\_propina  INT,

&#x20;   observaciones       VARCHAR(500),

&#x20;   folio\_cliente       VARCHAR(20),

&#x20;   nombre\_cliente      VARCHAR(50),

&#x20;   comensal\_inicio     INT NOT NULL DEFAULT 1,

&#x20;   reagrupado          BIT NOT NULL DEFAULT 0,

&#x20;   fecha\_reagrupacion  DATETIME,

&#x20;   usuario\_reagrupacion VARCHAR(20),

&#x20;   absorbida\_por\_venta\_id INT,

&#x20;   fecha\_absorcion     DATETIME,

&#x20;   usuario\_absorcion   VARCHAR(20),

&#x20;   facturado           BIT NOT NULL DEFAULT 0,

&#x20;   facturado\_total     DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   origen              VARCHAR(20) NOT NULL DEFAULT 'MESERO',   -- 'MESERO' | 'KIOSKO' | 'WEB'

&#x20;   webid               VARCHAR(20),

&#x20;   impresa\_count       INT NOT NULL DEFAULT 0,

&#x20;   fecha\_apertura      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   fecha\_cierre        DATETIME,

&#x20;   usuario\_creacion    VARCHAR(20),

&#x20;   fecha\_creacion      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_modificacion VARCHAR(20),

&#x20;   fecha\_modificacion  DATETIME,

&#x20;   cve\_xref            VARCHAR(254),

&#x20;   FOREIGN KEY (mesa\_id) REFERENCES mesas(id),

&#x20;   FOREIGN KEY (seccion\_id) REFERENCES secciones(id),

&#x20;   FOREIGN KEY (mesero\_id) REFERENCES usuarios(id),

&#x20;   FOREIGN KEY (absorbida\_por\_venta\_id) REFERENCES ventas(id)

);



CREATE TABLE venta\_detalle (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   venta\_id            INT NOT NULL,

&#x20;   num\_orden           INT NOT NULL,

&#x20;   categoria\_id        INT,

&#x20;   subcategoria\_id     INT,

&#x20;   plato\_id            INT,

&#x20;   descripcion\_plato   VARCHAR(255) NOT NULL,          -- snapshot al momento de ordenar

&#x20;   cantidad            DECIMAL(10,4) NOT NULL DEFAULT 1,

&#x20;   precio\_unitario     DECIMAL(18,2) NOT NULL,

&#x20;   subtotal            DECIMAL(18,2) NOT NULL,

&#x20;   impuesto\_1          DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   impuesto\_2          DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   impuesto\_3          DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   total               DECIMAL(18,2) NOT NULL,

&#x20;   descuento           DECIMAL(5,2) NOT NULL DEFAULT 0,

&#x20;   observaciones       VARCHAR(254),

&#x20;   paquete\_id          INT,

&#x20;   num\_paquete         INT,

&#x20;   cancelado           BIT NOT NULL DEFAULT 0,

&#x20;   observaciones\_cancelacion VARCHAR(500),

&#x20;   usuario\_cancelacion VARCHAR(20),

&#x20;   fecha\_cancelacion   DATETIME,

&#x20;   media               BIT NOT NULL DEFAULT 0,

&#x20;   lista\_ingredientes  VARCHAR(50),

&#x20;   lista\_modificadores VARCHAR(50),

&#x20;   grupo\_orden         INT,

&#x20;   numero\_comensal     INT,

&#x20;   marca\_comensal      VARCHAR(5),                     -- '\*' para mesa unida

&#x20;   destino\_id          INT,

&#x20;   tipo\_destino        VARCHAR(20),                    -- 'IMPRESORA' | 'PANTALLA' (denormalizado)

&#x20;   enviado             BIT NOT NULL DEFAULT 0,

&#x20;   estado\_preparacion  VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',  -- 'PENDIENTE' | 'LISTO' | 'ENTREGADO'

&#x20;   fecha\_comanda       DATETIME,

&#x20;   fecha\_listo         DATETIME,

&#x20;   usuario\_listo       VARCHAR(20),

&#x20;   fecha\_entregado     DATETIME,

&#x20;   usuario\_entregado   VARCHAR(20),

&#x20;   tiempo\_preparacion\_real INT,

&#x20;   tiempo\_servicio     INT,

&#x20;   tiempo\_en\_pase      INT,

&#x20;   movido\_de\_venta\_id  INT,

&#x20;   mesa\_origen\_id      INT,

&#x20;   fecha\_movimiento    DATETIME,

&#x20;   usuario\_movimiento  VARCHAR(20),

&#x20;   usuario\_creacion    VARCHAR(20),

&#x20;   fecha\_creacion      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_modificacion VARCHAR(20),

&#x20;   fecha\_modificacion  DATETIME,

&#x20;   cve\_xref            VARCHAR(254),

&#x20;   FOREIGN KEY (venta\_id) REFERENCES ventas(id),

&#x20;   FOREIGN KEY (plato\_id) REFERENCES platos(id),

&#x20;   FOREIGN KEY (destino\_id) REFERENCES destinos(id)

);



CREATE TABLE venta\_pagos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   venta\_id            INT NOT NULL,

&#x20;   folio\_ingreso       VARCHAR(20) NOT NULL,

&#x20;   forma\_pago\_id       INT NOT NULL,

&#x20;   importe             DECIMAL(18,2) NOT NULL,

&#x20;   fecha               DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_id          INT,

&#x20;   referencia          VARCHAR(100),                   -- últimos 4 de tarjeta, auth code, etc.

&#x20;   proveedor\_pago      VARCHAR(20),                    -- 'OPENPAY' | 'EFECTIVO' | etc.

&#x20;   transaccion\_externa VARCHAR(100),                   -- ID de transacción en Openpay

&#x20;   FOREIGN KEY (venta\_id) REFERENCES ventas(id),

&#x20;   FOREIGN KEY (forma\_pago\_id) REFERENCES formas\_pago(id)

);



CREATE TABLE división\_cuenta (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   venta\_id            INT NOT NULL,

&#x20;   num\_orden           INT NOT NULL,

&#x20;   divide              INT NOT NULL,                   -- número de sub-cuenta (1, 2, 3...)

&#x20;   cve\_plato           VARCHAR(10),

&#x20;   cve\_paq             VARCHAR(10),

&#x20;   num\_paq             INT,

&#x20;   porcentaje          DECIMAL(5,2) NOT NULL,

&#x20;   imprimio            BIT NOT NULL DEFAULT 0,

&#x20;   cantidad            DECIMAL(10,4) NOT NULL DEFAULT 1,

&#x20;   min\_order           INT,

&#x20;   FOREIGN KEY (venta\_id) REFERENCES ventas(id)

);

```



\### 5.5 Tablas de formas de pago



```sql

CREATE TABLE formas\_pago (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   imagen\_url          VARCHAR(50),

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   orden               INT NOT NULL DEFAULT 0,

&#x20;   permite\_propina     BIT NOT NULL DEFAULT 0,

&#x20;   es\_efectivo         BIT NOT NULL DEFAULT 0,

&#x20;   usa\_pasarela        BIT NOT NULL DEFAULT 0,         -- 'use\_payworks' del sistema viejo

&#x20;   codigo\_sat          VARCHAR(5)                      -- '01' efectivo, '04' tarjeta crédito, etc.

);

```



\### 5.6 Tablas de cierre de caja



```sql

CREATE TABLE cajas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   fecha\_apertura      DATETIME NOT NULL,

&#x20;   fecha\_cierre        DATETIME,

&#x20;   fondo\_inicial       DECIMAL(18,2) NOT NULL DEFAULT 0,

&#x20;   fondo\_final         DECIMAL(18,2),

&#x20;   efectivo\_esperado   DECIMAL(18,2),

&#x20;   efectivo\_real       DECIMAL(18,2),

&#x20;   diferencia          DECIMAL(18,2),

&#x20;   usuario\_apertura\_id INT NOT NULL,

&#x20;   usuario\_cierre\_id   INT,

&#x20;   estatus             VARCHAR(20) NOT NULL DEFAULT 'ABIERTA',  -- 'ABIERTA' | 'CERRADA'

&#x20;   observaciones       VARCHAR(500),

&#x20;   FOREIGN KEY (usuario\_apertura\_id) REFERENCES usuarios(id),

&#x20;   FOREIGN KEY (usuario\_cierre\_id) REFERENCES usuarios(id)

);



CREATE TABLE caja\_movimientos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   caja\_id             INT NOT NULL,

&#x20;   tipo                VARCHAR(20) NOT NULL,           -- 'INGRESO' | 'EGRESO' | 'RETIRO' | 'APERTURA' | 'CIERRE'

&#x20;   forma\_pago\_id       INT,

&#x20;   monto               DECIMAL(18,2) NOT NULL,

&#x20;   descripcion         VARCHAR(500),

&#x20;   fecha               DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_id          INT NOT NULL,

&#x20;   venta\_id            INT,

&#x20;   venta\_pago\_id       INT,

&#x20;   FOREIGN KEY (caja\_id) REFERENCES cajas(id),

&#x20;   FOREIGN KEY (forma\_pago\_id) REFERENCES formas\_pago(id),

&#x20;   FOREIGN KEY (usuario\_id) REFERENCES usuarios(id),

&#x20;   FOREIGN KEY (venta\_id) REFERENCES ventas(id),

&#x20;   FOREIGN KEY (venta\_pago\_id) REFERENCES venta\_pagos(id)

);



CREATE TABLE cortes\_z (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   caja\_id             INT NOT NULL,

&#x20;   forma\_pago\_id       INT NOT NULL,

&#x20;   monto\_sistema       DECIMAL(18,2) NOT NULL,

&#x20;   monto\_real          DECIMAL(18,2) NOT NULL,

&#x20;   diferencia          DECIMAL(18,2) NOT NULL,

&#x20;   FOREIGN KEY (caja\_id) REFERENCES cajas(id),

&#x20;   FOREIGN KEY (forma\_pago\_id) REFERENCES formas\_pago(id)

);



CREATE TABLE log\_abrir\_cajon (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   fecha               DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   usuario\_id          INT NOT NULL,

&#x20;   terminal\_id         INT,

&#x20;   FOREIGN KEY (usuario\_id) REFERENCES usuarios(id)

);

```



\### 5.7 Tablas de impresión y KDS



```sql

CREATE TABLE impresoras (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   tipo\_conexion       VARCHAR(20) NOT NULL,           -- 'RED' | 'USB' | 'COMPARTIDA\_WINDOWS'

&#x20;   direccion           VARCHAR(200) NOT NULL,

&#x20;   ancho\_papel         INT NOT NULL DEFAULT 80,

&#x20;   caracteres\_por\_linea INT NOT NULL DEFAULT 48,

&#x20;   comando\_corte       VARCHAR(50),

&#x20;   activa              BIT NOT NULL DEFAULT 1

);



CREATE TABLE pantallas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   tipo                VARCHAR(20) NOT NULL,           -- 'KDS' | 'BAR' | 'POSTRES'

&#x20;   ip                  VARCHAR(50),

&#x20;   activa              BIT NOT NULL DEFAULT 1

);



CREATE TABLE destinos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(10) NOT NULL UNIQUE,

&#x20;   nombre              VARCHAR(100) NOT NULL,

&#x20;   tipo                VARCHAR(20) NOT NULL,           -- 'IMPRESORA' | 'PANTALLA'

&#x20;   seccion\_id          INT NOT NULL,

&#x20;   tipo\_destino\_id     INT NOT NULL,

&#x20;   impresora\_id        INT,

&#x20;   pantalla\_id         INT,

&#x20;   imprime\_al\_inicio   BIT NOT NULL DEFAULT 1,

&#x20;   imprime\_al\_final    BIT NOT NULL DEFAULT 0,

&#x20;   activo              BIT NOT NULL DEFAULT 1,

&#x20;   orden               INT NOT NULL DEFAULT 0,

&#x20;   FOREIGN KEY (seccion\_id) REFERENCES secciones(id),

&#x20;   FOREIGN KEY (tipo\_destino\_id) REFERENCES tipos\_destino(id),

&#x20;   FOREIGN KEY (impresora\_id) REFERENCES impresoras(id),

&#x20;   FOREIGN KEY (pantalla\_id) REFERENCES pantallas(id),

&#x20;   UNIQUE (seccion\_id, tipo\_destino\_id)

);

```



\### 5.8 Tablas de facturación



```sql

CREATE TABLE facturas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   uuid                UNIQUEIDENTIFIER NOT NULL,

&#x20;   rfc\_receptor        VARCHAR(13) NOT NULL,

&#x20;   razon\_social        VARCHAR(300) NOT NULL,

&#x20;   uso\_cfdi            VARCHAR(5) NOT NULL,

&#x20;   forma\_pago          VARCHAR(2) NOT NULL,

&#x20;   metodo\_pago         VARCHAR(3) NOT NULL,

&#x20;   subtotal            DECIMAL(18,2) NOT NULL,

&#x20;   iva                 DECIMAL(18,2) NOT NULL,

&#x20;   total               DECIMAL(18,2) NOT NULL,

&#x20;   fecha\_timbrado      DATETIME NOT NULL,

&#x20;   xml\_path            VARCHAR(500),

&#x20;   pdf\_path            VARCHAR(500),

&#x20;   estatus             VARCHAR(20) NOT NULL,           -- 'TIMBRADA' | 'CANCELADA'

&#x20;   origen              VARCHAR(20) NOT NULL,           -- 'CAJA' | 'PORTAL' | 'MOSTRADOR'

&#x20;   usuario\_id          INT,

&#x20;   fecha\_creacion      DATETIME NOT NULL DEFAULT GETDATE(),

&#x20;   periodo\_inicio      DATE,

&#x20;   periodo\_fin         DATE,

&#x20;   observaciones       VARCHAR(500),

&#x20;   FOREIGN KEY (usuario\_id) REFERENCES usuarios(id)

);



CREATE TABLE factura\_ventas (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   factura\_id          INT NOT NULL,

&#x20;   venta\_id            INT NOT NULL,

&#x20;   folio\_venta         VARCHAR(20) NOT NULL,

&#x20;   monto\_venta         DECIMAL(18,2) NOT NULL,

&#x20;   FOREIGN KEY (factura\_id) REFERENCES facturas(id),

&#x20;   FOREIGN KEY (venta\_id) REFERENCES ventas(id)

);



CREATE TABLE factura\_pagos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   factura\_id          INT NOT NULL,

&#x20;   venta\_pago\_id       INT NOT NULL,

&#x20;   folio\_ingreso       VARCHAR(20) NOT NULL,

&#x20;   forma\_pago\_id       INT NOT NULL,

&#x20;   monto\_facturado     DECIMAL(18,2) NOT NULL,

&#x20;   FOREIGN KEY (factura\_id) REFERENCES facturas(id),

&#x20;   FOREIGN KEY (venta\_pago\_id) REFERENCES venta\_pagos(id)

);



CREATE TABLE factura\_conceptos (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   factura\_id          INT NOT NULL,

&#x20;   clave\_prod\_serv     VARCHAR(20) NOT NULL,

&#x20;   descripcion         VARCHAR(1000) NOT NULL,

&#x20;   descripcion\_original VARCHAR(1000),

&#x20;   cantidad            DECIMAL(18,4) NOT NULL,

&#x20;   unidad              VARCHAR(20) NOT NULL,

&#x20;   unidad\_descripcion  VARCHAR(100) NOT NULL,

&#x20;   valor\_unitario      DECIMAL(18,4) NOT NULL,

&#x20;   importe             DECIMAL(18,2) NOT NULL,

&#x20;   iva\_tasa            DECIMAL(5,4),

&#x20;   iva\_importe         DECIMAL(18,2),

&#x20;   ieps\_tasa           DECIMAL(5,4),

&#x20;   ieps\_importe        DECIMAL(18,2),

&#x20;   modo                VARCHAR(20) NOT NULL,           -- 'DETALLADO' | 'AGRUPADO' | 'AGRUPADO\_CATEGORIA'

&#x20;   categoria\_id        INT,

&#x20;   editado\_por\_usuario\_id INT,

&#x20;   fecha\_edicion       DATETIME,

&#x20;   FOREIGN KEY (factura\_id) REFERENCES facturas(id)

);



CREATE TABLE factura\_concepto\_detalle (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   factura\_concepto\_id INT NOT NULL,

&#x20;   venta\_detalle\_id    INT NOT NULL,

&#x20;   venta\_id            INT NOT NULL,

&#x20;   cantidad            DECIMAL(18,4) NOT NULL,

&#x20;   importe             DECIMAL(18,2) NOT NULL,

&#x20;   FOREIGN KEY (factura\_concepto\_id) REFERENCES factura\_conceptos(id),

&#x20;   FOREIGN KEY (venta\_detalle\_id) REFERENCES venta\_detalle(id)

);

```



\### 5.9 Tablas de configuración



```sql

CREATE TABLE configuracion (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   clave               VARCHAR(50) NOT NULL UNIQUE,

&#x20;   valor               VARCHAR(500),

&#x20;   descripcion         VARCHAR(500)

);



CREATE TABLE terminales (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   nombre              VARCHAR(50) NOT NULL,

&#x20;   ip                  VARCHAR(50),

&#x20;   tipo                VARCHAR(20),                    -- 'CAJA' | 'COMANDERA' | 'KIOSKO'

&#x20;   impresora\_default\_id INT,

&#x20;   seccion\_default\_id  INT,

&#x20;   kds\_habilitado      BIT NOT NULL DEFAULT 0,

&#x20;   activa              BIT NOT NULL DEFAULT 1,

&#x20;   FOREIGN KEY (impresora\_default\_id) REFERENCES impresoras(id),

&#x20;   FOREIGN KEY (seccion\_default\_id) REFERENCES secciones(id)

);



CREATE TABLE folios (

&#x20;   id                  INT IDENTITY PRIMARY KEY,

&#x20;   codigo              VARCHAR(20) NOT NULL UNIQUE,

&#x20;   descripcion         VARCHAR(100),

&#x20;   folio               DECIMAL(18,0) NOT NULL DEFAULT 0,

&#x20;   cve\_xref            VARCHAR(254)

);

```



\### 5.10 Tablas de auditoría



```sql

\-- Ya definida en 5.1

\-- bitacora

```



\---



\## 6. Módulos del sistema



\### 6.1 Módulos existentes (a preservar)



| Módulo | Archivo(s) viejo(s) | Funcionalidad |

|---|---|---|

| \*\*Login\*\* | `ac\_usu.asp` | Login por PIN |

| \*\*Mesas\*\* | `ac\_mesas.asp` | Ver plano, abrir mesa |

| \*\*Cuenta\*\* | `ac\_cuenta.asp` | Agregar platos, ver cuenta, cerrar |

| \*\*Caja\*\* | `ac\_caja.asp` | Cobrar, propina, pagar, cerrar venta |

| \*\*División\*\* | `ac\_split.asp` | Dividir cuenta (partes iguales, por producto) |

| \*\*Resumen\*\* | `ac\_resumen.asp` | Dashboard operativo |

| \*\*Abrir cajón\*\* | `ac\_acaja.asp` | Abrir cajón (con PIN) |

| \*\*Retiros de caja\*\* | `ac\_pagos.asp` | Retiros (`opercaja`) |

| \*\*Facturación\*\* | `ac\_fdet.asp` | Registro de facturas (manual, sin timbrar) |

| \*\*Impresión de cuenta\*\* | `ac\_print\_ticket.aspx.vb` | Imprimir cuenta (GDI) |

| \*\*Catálogo de usuarios\*\* | `mc\_usu.asp` | CRUD usuarios |

| \*\*Catálogo de platos\*\* | `mc\_plato.asp` | CRUD platos |

| \*\*Consola\*\* | `consola.asp` | Menú de administración |

| \*\*Pase a histórico\*\* | `consola.asp` (bloque `cerrar`) | Mover `\*\_hoy` a histórico (manual, con bugs) |



\### 6.2 Módulos nuevos (a crear)



| Módulo | Propósito |

|---|---|

| \*\*Autenticación\*\* | PIN + JWT + roles + permisos |

| \*\*Secciones\*\* | Zonas con vigencia (permanente o temporal) |

| \*\*Mesas\*\* | Físicas y virtuales |

| \*\*KDS\*\* | Kitchen Display System (pantalla de cocina) |

| \*\*Kiosko\*\* | Kiosko de comensales (tablet o QR) |

| \*\*Facturación electrónica\*\* | CFDI 4.0 con Solución Factible |

| \*\*Cierre de caja\*\* | Apertura, movimientos, cierre, corte Z |

| \*\*Dashboard\*\* | Dashboard del dueño en tiempo real |

| \*\*Reportes\*\* | Ventas, productos, meseros, formas de pago, etc. |

| \*\*Editor de planos\*\* | Editor visual de mesas |

| \*\*Hostess\*\* | Cola de espera, asignación de mesas |



\---



\## 7. Bugs y problemas del sistema viejo



\### 7.1 Bugs críticos



\- \*\*SQL injection\*\* en todos lados (concatenación de strings)

\- \*\*PIN en texto plano\*\* (la función `encrypt()` no se usa para autenticar)

\- \*\*Cierre de caja no transaccional\*\* (puede perder datos)

\- \*\*`On Error Resume Next` silencia errores\*\* (difícil de diagnosticar)

\- \*\*Folios concurrentes manuales\*\* (race conditions)

\- \*\*IVA fijo\*\* (15%, no maneja distintas tasas por plato)

\- \*\*Facturación manual\*\* (no timbra, no envía, no cancela)

\- \*\*Sin foreign keys\*\* (integridad en el código, no en la BD)

\- \*\*Sin cierre de caja formal\*\* (no hay conteo, conciliación, corte Z)

\- \*\*Sin apertura de caja\*\* (no hay fondo inicial, turno)

\- \*\*`ac\_acaja.asp` no es apertura de caja\*\* (es abrir cajón con PIN)

\- \*\*`ac\_resumen.asp` no es cierre de caja\*\* (es dashboard operativo)

\- \*\*`ac\_pagos.asp` no es pagos con tarjeta\*\* (es retiros de caja)



\### 7.2 Problemas de diseño



\- \*\*Tablas `\*\_hoy` sin limpieza automática\*\* (crecen indefinidamente)

\- \*\*Sin FKs\*\* (integridad referencial en el código)

\- \*\*Sin stored procedures de negocio\*\* (toda la lógica en ASP)

\- \*\*Sin triggers\*\* (excepto uno de accesos)

\- \*\*Código VBScript de 20 años\*\* (difícil de mantener)

\- \*\*HTML mezclado con lógica\*\* (difícil de mantener)

\- \*\*Sin tests\*\* (no hay tests unitarios)

\- \*\*Sin CI/CD\*\* (deploy manual)

\- \*\*Sin logs estructurados\*\* (errores silenciados)

\- \*\*Sin monitoreo\*\* (no hay alertas)



\### 7.3 Mejoras del sistema nuevo



| Problema | Solución en el nuevo |

|---|---|

| SQL injection | EF Core + parámetros (o Dapper con parámetros) |

| PIN en texto plano | BCrypt (`BCrypt.Net-Next`) |

| Cierre no transaccional | Transacción atómica con `BeginTransaction` |

| `On Error Resume Next` | Logs estructurados + excepciones controladas |

| Folios concurrentes | `SEQUENCE` de SQL Server o `sp\_getapplock` |

| IVA fijo | IVA por plato (impuesto 1, 2, 3) |

| Facturación manual | CFDI 4.0 con Solución Factible (SOAP) |

| Sin FKs | FKs en todas las tablas |

| Sin cierre de caja formal | Apertura, movimientos, cierre, corte Z |

| Sin apertura de caja | Apertura con fondo inicial |

| Tablas `\*\_hoy` sin limpieza | Limpieza automática al cierre de caja |

| Sin tests | Tests unitarios + integración |

| Sin CI/CD | GitHub Actions |

| Sin logs | Serilog |

| Sin monitoreo | Application Insights |



\---



\## 8. Plan de implementación



\### 8.1 Fases



| Fase | Descripción | Duración |

|---|---|---|

| \*\*Fase 0\*\* | Auditoría y diseño | ✅ Cerrada |

| \*\*Fase 1\*\* | Implementación (Sprints 0-14) | 28 semanas (7 meses) |

| \*\*Fase 2\*\* | Migración del cliente piloto | 4 semanas |

| \*\*Fase 3\*\* | Evolución continua | - |



\### 8.2 Sprints



| Sprint | Descripción | Semanas |

|---|---|---|

| \*\*Sprint 0\*\* | Fundación (repo, .NET, Flutter, EF Core, primer endpoint, primer widget) | 1 |

| \*\*Sprint 1\*\* | Autenticación (PIN + JWT + roles + permisos) | 1 |

| \*\*Sprint 2\*\* | Catálogos básicos (usuarios, niveles, secciones, mesas) | 2 |

| \*\*Sprint 3\*\* | Catálogo de platos (categorías, platos, ingredientes, paquetes) | 1 |

| \*\*Sprint 4\*\* | Pantalla de mesas (ver plano, abrir mesa) | 1 |

| \*\*Sprint 5\*\* | Cuenta (agregar platos, ver cuenta, imprimir) | 2 |

| \*\*Sprint 6\*\* | Cobro (pagos, propina, división, unir, mesa virtual) | 2 |

| \*\*Sprint 7\*\* | Cierre de venta (transaccional + stock) | 1 |

| \*\*Sprint 8\*\* | Cierre de caja (apertura, movimientos, cierre, corte Z) | 2 |

| \*\*Sprint 9\*\* | Facturación (Solución Factible, CFDI 4.0) | 2 |

| \*\*Sprint 10\*\* | Reportes y dashboard | 2 |

| \*\*Sprint 11\*\* | KDS (Kitchen Display System) | 2 |

| \*\*Sprint 12\*\* | Kiosko de comensales | 3 |

| \*\*Sprint 13\*\* | Editor de planos | 2 |

| \*\*Sprint 14\*\* | Migración del cliente piloto | 4 |

| \*\*Total\*\* | | \*\*28 semanas\*\* |



\### 8.3 Estado actual



\- \*\*Fase 0\*\*: ✅ Cerrada al 100%

\- \*\*Fase 1\*\*: 🚀 Por arrancar (Sprint 0)



\---



\## 9. Convenciones



\### 9.1 Código



\- \*\*Código en inglés\*\* (nombres de variables, clases, métodos)

\- \*\*Comentarios en español México\*\*

\- \*\*Mensajes de UI en español México\*\*



\### 9.2 Base de datos



\- \*\*Nombres de tablas en español\*\* (o inglés, pero consistentes)

\- \*\*Nombres de columnas en snake\_case\*\* (o camelCase, pero consistentes)

\- \*\*PK: `id`\*\* (autoincremental)

\- \*\*FK: `<tabla>\_id`\*\*

\- \*\*Auditoría: `fecha\_creacion`, `usuario\_creacion`, `fecha\_modificacion`, `usuario\_modificacion`\*\*

\- \*\*Soft delete: `activo`\*\* (BIT) en lugar de `DELETE`



\### 9.3 API



\- \*\*REST\*\*

\- \*\*JSON\*\*

\- \*\*JWT\*\* en header `Authorization: Bearer <token>`

\- \*\*Errores\*\*: HTTP status codes + JSON con `{ "error": { "codigo": "...", "mensaje": "..." } }`

\- \*\*Paginación\*\*: `?page=1\&pageSize=20`

\- \*\*Filtros\*\*: query params



\### 9.4 Frontend



\- \*\*Flutter Web\*\* (todos los dispositivos)

\- \*\*Riverpod\*\* para estado

\- \*\*go\_router\*\* para navegación

\- \*\*Dio\*\* para HTTP

\- \*\*Responsive\*\* (mobile, tablet, desktop)

\- \*\*Español México\*\* en todos los textos



\### 9.5 Git



\- \*\*Ramas\*\*: `main` (producción), `develop` (desarrollo), `feature/<nombre>` (features)

\- \*\*Commits\*\*: `feat:`, `fix:`, `docs:`, `refactor:`, `test:`, `chore:`

\- \*\*PRs\*\*: revisión obligatoria

\- \*\*Versionado\*\*: SemVer



\---



\## 10. Próximos pasos



\### 10.1 Sprint 0 (esta semana)



1\. \*\*Clonar los repositorios\*\* en `C:\\Aplica\\SeguiPOS\_API`, `C:\\Aplica\\SeguiPOS\_App`, `C:\\Aplica\\SeguiPOS\_Kiosko`

2\. \*\*Crear la solución .NET 10\*\* en `SeguiPOS\_API`

3\. \*\*Crear el proyecto Flutter Web\*\* en `SeguiPOS\_App`

4\. \*\*Configurar EF Core\*\* con la BD `sgpapi\_taquei`

5\. \*\*Crear el primer endpoint\*\* (`GET /api/health` y `POST /api/auth/login`)

6\. \*\*Crear el primer widget\*\* (pantalla de login con PIN keypad)

7\. \*\*Configurar el pipeline de CI/CD\*\* (GitHub Actions)

8\. \*\*Guardar este Documento Maestro\*\* en `C:\\Aplica\\SeguiPOS\_App\\DOCUMENTO\_MAESTRO.md`



\### 10.2 Después del Sprint 0



\- \*\*Sprint 1\*\*: Autenticación completa

\- \*\*Sprint 2\*\*: Catálogos básicos

\- ... (ver sección 8.2)



\---



\## 11. Glosario



| Término | Significado |

|---|---|

| \*\*POS\*\* | Point of Sale (Punto de Venta) |

| \*\*KDS\*\* | Kitchen Display System (pantalla de cocina) |

| \*\*CFDI\*\* | Comprobante Fiscal Digital por Internet (factura electrónica en México) |

| \*\*PAC\*\* | Proveedor Autorizado de Certificación (Solución Factible) |

| \*\*SAT\*\* | Servicio de Administración Tributaria (México) |

| \*\*CSD\*\* | Certificado de Sello Digital |

| \*\*PIN\*\* | Personal Identification Number (clave de acceso) |

| \*\*JWT\*\* | JSON Web Token |

| \*\*EF Core\*\* | Entity Framework Core |

| \*\*FK\*\* | Foreign Key |

| \*\*PK\*\* | Primary Key |

| \*\*Mesero\*\* | Waiter |

| \*\*Comandera\*\* | iPad para meseros |

| \*\*Kiosko\*\* | Tablet o QR para comensales |

| \*\*Cajero\*\* | Cashier |

| \*\*Turno\*\* | Shift |

| \*\*Corte Z\*\* | End-of-day report (resumen por forma de pago) |

| \*\*CxC\*\* | Cuentas por Cobrar |

| \*\*Mesa virtual\*\* | Sub-cuenta de una mesa física (para dividir o unir) |

| \*\*Mesa unida\*\* | Mesa física que se unió a otra (para pagar juntos) |

| \*\*Comensal\*\* | Diner (persona en la mesa) |

| \*\*Cabecera de arranque\*\* | Comensal 1 (punto de inicio de numeración) |

| \*\*División de cuenta\*\* | Split bill |

| \*\*Propina\*\* | Tip |

| \*\*Descuento\*\* | Discount |

| \*\*Paquete\*\* | Combo |



\---



\## 12. Contacto y responsables



\- \*\*Dueño del producto\*\*: \[pendiente]

\- \*\*Líder de proyecto / desarrollador\*\*: \[pendiente]

\- \*\*Cliente piloto\*\*: Restaurante Taqueiros

\- \*\*Repositorios\*\*:

&#x20; - `https://github.com/rfvaldezv/SeguiPOS-API`

&#x20; - `https://github.com/rfvaldezv/SeguiPOS-App`

&#x20; - `https://github.com/rfvaldezv/SeguiPOS-Kiosko`



\---



\*\*Fin del Documento Maestro\*\*



\### 2.3 Repositorios y directorios



| Repo GIT (guion medio) | Carpeta local (guion bajo) | Propósito |

|---|---|---|

| `github.com/rfvaldezv/SeguiPOS-API` | `C:\\Aplica\\SeguiPOS\_API` | Backend .NET 10 |

| `github.com/rfvaldezv/SeguiPOS-App` | `C:\\Aplica\\SeguiPOS\_App` | Frontend Flutter Web (meseros, caja) |

| `github.com/rfvaldezv/SeguiPOS-Kiosko` | `C:\\Aplica\\SeguiPOS\_Kiosko` | Kiosko de comensales (Flutter Web) |



\*\*Convención\*\*: carpetas locales con guion bajo (`\_`), repositorios GIT con guion medio (`-`). El repo remoto es `SeguiPOS-API`, la carpeta local es `SeguiPOS\_API`.



\*\*Comandos de clonado\*\*:



```powershell

cd C:\\Aplica

git clone https://github.com/rfvaldezv/SeguiPOS-API.git SeguiPOS\_API

git clone https://github.com/rfvaldezv/SeguiPOS-App.git SeguiPOS\_App

git clone https://github.com/rfvaldezv/SeguiPOS-Kiosko.git SeguiPOS\_Kiosko



