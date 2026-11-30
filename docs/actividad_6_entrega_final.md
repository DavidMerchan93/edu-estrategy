<div align="center">

# **EDU-ESTRATEGY: Cierre del Proyecto, Pruebas, CI/CD y Documentación Técnica**

**Actividad 6 — Entrega Final**

Alexander Patiño Londoño

David Stiven Merchan Bustos

Laura Valentina Rodríguez Olmos

Roxxana Hoyos Anacona

Breynner Alexander Pérez Álvarez

Institución Universitaria — Ingeniería de Software

Proyecto de Software — 23022026_C12_202631

Docente: Tatiana Cabrera

Junio de 2026

</div>

---

## Tabla de Contenidos

1. [Introducción](#introducción)
2. [Cierre del Problema y Alcance del Proyecto](#1-cierre-del-problema-y-alcance-del-proyecto)
   - 2.1 [Descripción del Problema Inicial](#11-descripción-del-problema-inicial)
   - 2.2 [Cómo la Solución Responde al Problema](#12-cómo-la-solución-responde-al-problema)
   - 2.3 [Comparación Entre Alcance Planeado y Alcance Ejecutado](#13-comparación-entre-alcance-planeado-y-alcance-ejecutado)
   - 2.4 [Funcionalidades No Implementadas y Justificación](#14-funcionalidades-no-implementadas-y-justificación)
3. [Pruebas de Software](#2-pruebas-de-software)
   - 3.1 [Pruebas Unitarias](#21-pruebas-unitarias)
   - 3.2 [Pruebas de Integración](#22-pruebas-de-integración)
   - 3.3 [Pruebas End-to-End](#23-pruebas-end-to-end)
4. [Pipeline de CI/CD](#3-pipeline-de-cicd)
   - 4.1 [Configuración de GitHub Actions](#31-configuración-de-github-actions)
   - 4.2 [Despliegue Continuo a Producción](#32-despliegue-continuo-a-producción)
   - 4.3 [Evidencia de Ejecuciones Exitosas](#33-evidencia-de-ejecuciones-exitosas)
5. [Aplicación en Producción](#4-aplicación-en-producción)
   - 5.1 [Dockerfile](#41-dockerfile)
   - 5.2 [Docker Compose](#42-docker-compose)
   - 5.3 [Variables de Entorno](#43-variables-de-entorno)
   - 5.4 [URLs del Sistema en Producción](#44-urls-del-sistema-en-producción)
6. [Documentación Técnica del Proyecto](#5-documentación-técnica-del-proyecto)
   - 6.1 [README del Repositorio](#51-readme-del-repositorio)
   - 6.2 [Documentación de API con Swagger](#52-documentación-de-api-con-swagger)
   - 6.3 [Documentación del Código con JSDoc](#53-documentación-del-código-con-jsdoc)
   - 6.4 [Wiki del Repositorio](#54-wiki-del-repositorio)
7. [Conclusiones](#conclusiones)
8. [Referencias](#referencias)

---

## Introducción

El presente documento constituye la entrega final del proyecto de software EDU-ESTRATEGY, desarrollado como parte de la asignatura Proyecto de Software del programa de Ingeniería de Software. Su propósito es consolidar los resultados obtenidos a lo largo de los tres sprints de desarrollo, presentando de forma articulada el cierre del problema abordado, la evidencia de las pruebas de software implementadas, la configuración del pipeline de integración y despliegue continuo (CI/CD), el estado del sistema en producción y la documentación técnica generada.

EDU-ESTRATEGY es una aplicación web de autogestión académica que centraliza y visualiza los datos dispersos del rendimiento estudiantil. A través de un panel visual estratégico, los estudiantes pueden relacionar sus notas con el tiempo invertido por asignatura, facilitando la toma de decisiones consciente sobre su proceso académico (ver Sección 1).

El documento está estructurado en cinco secciones principales que responden directamente a los criterios de evaluación establecidos por la actividad: (1) cierre del problema y alcance, (2) pruebas de software, (3) pipeline de CI/CD, (4) aplicación en producción y (5) documentación técnica. Cada sección presenta evidencia concreta del trabajo realizado, acompañada de la justificación técnica de las decisiones adoptadas durante el desarrollo.

---

## 1. Cierre del Problema y Alcance del Proyecto

### 1.1 Descripción del Problema Inicial

En la formulación original del proyecto (Actividad 2, Unidad 1), se identificó que los estudiantes de instituciones de educación superior acceden a su información académica de manera fragmentada y aislada. Las notas se distribuyen dentro de cada asignatura en plataformas distintas (Teams, campus virtual), y el tiempo dedicado a cada actividad o unidad de estudio es desconocido o no correlacionado con los resultados obtenidos.

Como consecuencia, no existía integración alguna que permitiera al estudiante visualizar de forma simultánea su rendimiento académico, el tiempo invertido y las calificaciones obtenidas. Esta dispersión informativa impedía una gestión estratégica y consciente del proceso académico, limitando la capacidad del estudiante para tomar decisiones basadas en datos concretos.

El problema se enmarcó en el contexto de la autonomía estudiantil y la alineación con el entorno profesional, donde herramientas como los KPIs y el Balanced Scorecard son referentes de gestión estratégica que permiten medir y controlar resultados frente a objetivos planteados (Patiño Londoño et al., 2026a). EDU-ESTRATEGY trasladó este paradigma al contexto académico.

### 1.2 Cómo la Solución Responde al Problema

El sistema desarrollado responde directamente al problema identificado mediante la implementación de una aplicación web full-stack que centraliza en una única interfaz la información académica del estudiante. A continuación se detalla la correspondencia entre cada dimensión del problema y la solución implementada:

**Fragmentación de la información.** El problema central era la dispersión de datos en múltiples plataformas. EDU-ESTRATEGY resuelve esto mediante un dashboard unificado que integra asignaturas, hitos académicos, tiempo invertido y calificaciones en una sola pantalla, eliminando la necesidad de consultar múltiples sistemas para obtener una visión completa del rendimiento.

**Ausencia de correlación entre tiempo y resultados.** El sistema implementa la entidad *hito*, que registra simultáneamente el tiempo dedicado en horas y la nota obtenida en cada actividad evaluativa. El backend calcula automáticamente el tiempo total por asignatura y el consolidado de calificaciones (RF007), alimentando los gráficos de barras de Chart.js que relacionan visualmente estas variables (RF008).

**Acceso seguro y personalizado.** La autenticación mediante JSON Web Token (JWT) garantiza que cada estudiante acceda únicamente a su información académica. Las contraseñas se almacenan cifradas con bcrypt, y el sistema bloquea la cuenta tras tres intentos fallidos de inicio de sesión, cumpliendo con los criterios de aceptación de HU-01.

**Gestión operativa integrada.** El módulo CRUD del dashboard permite al estudiante crear, editar y eliminar asignaturas, semestres e hitos sin salir de la interfaz principal, cumpliendo con los requisitos funcionales RF002 a RF006 y las historias de usuario HU-02 y HU-03.

En síntesis, EDU-ESTRATEGY transformó la experiencia del estudiante de un rol pasivo de consulta a uno activo de gestión y análisis de su proceso académico, tal como fue propuesto en la justificación tecnológica del proyecto (Patiño Londoño et al., 2026a).

### 1.3 Comparación Entre Alcance Planeado y Alcance Ejecutado

La siguiente tabla presenta la comparación entre las funcionalidades planificadas en la formulación inicial del proyecto (Sprint 1, 2 y 3) y las efectivamente implementadas al cierre del Sprint 3.

**Tabla 1**

*Comparación entre alcance planeado y alcance ejecutado en EDU-ESTRATEGY*

| Componente | Planeado | Ejecutado | Observación |
|---|---|---|---|
| Sistema de autenticación (login/registro) | ✅ | ✅ | Implementado con JWT y bcrypt |
| Dashboard con gráficos de barras (Chart.js) | ✅ | ✅ | Gráficos de tiempo invertido y nota por asignatura |
| Módulo operativo CRUD (asignaturas, hitos) | ✅ | ✅ | Interfaz con modales y tablas dinámicas |
| Backend API REST (Node.js + Express) | ✅ | ✅ | 7 módulos de rutas con 30+ endpoints |
| Base de datos relacional (PostgreSQL) | ✅ | ✅ | Alojada en Supabase (instancia en la nube) |
| Despliegue en producción | ✅ | ✅ | Backend en Railway, frontend en Vercel |
| Pipeline CI/CD con GitHub Actions | ✅ | ✅ | 6 jobs automatizados en `ci.yml` |
| Pruebas unitarias (umbral 85% cobertura) | ✅ | ✅ | 96.81% de cobertura alcanzado |
| Pruebas de integración (mínimo 3) | ✅ | ✅ | 10 suites (7 backend + 3 frontend) |
| Pruebas End-to-End (mínimo 3) | ✅ | ✅ | 3 escenarios con Playwright |
| Archivo Dockerfile | ✅ | ✅ | Backend y frontend con Dockerfiles independientes |
| docker-compose funcional | ✅ | ✅ | Producción y entorno local con PostgreSQL |
| Documentación de API (Swagger) | Implícito | ✅ | Swagger UI en `/api-docs` (entrega adicional) |
| Gestión de perfil de usuario (foto) | Parcial | ✅ | Carga de imagen con multer implementada |
| Panel de administrador (UF02) | Parcial | ❌ | No implementado (ver Sección 1.4) |
| Sincronización automática institucional | ❌ (fuera de alcance) | ❌ | Definido como fuera del alcance desde la formulación |
| Notificaciones / alarmas | ❌ (fuera de alcance) | ❌ | Definido como fuera del alcance desde la formulación |
| Aplicaciones móviles nativas | ❌ (fuera de alcance) | ❌ | Definido como fuera del alcance desde la formulación |
| Inteligencia artificial / aprendizaje automático | ❌ (fuera de alcance) | ❌ | Definido como fuera del alcance desde la formulación |

*Nota.* El símbolo ✅ indica que el componente fue completamente implementado. El símbolo ❌ indica que no fue implementado. Los componentes marcados como "fuera de alcance" desde la formulación inicial no representan desviaciones del plan.

### 1.4 Funcionalidades No Implementadas y Justificación

Durante el desarrollo del proyecto se identificaron dos componentes que no lograron implementarse en su totalidad dentro del alcance del Sprint 3:

**Panel de administrador (UF02).** El documento de formulación contemplaba un usuario administrador con permisos extendidos para gestionar cuentas de estudiantes y configuraciones del sistema. Si bien la base de datos incluye la tabla `administrador` y la columna `rol` en la tabla `credencial`, la interfaz de administración no fue desarrollada. La decisión fue tomada por el equipo durante la planificación del Sprint 3 al priorizar la estabilidad y completitud del flujo del usuario estudiante, que constituye el objetivo central del sistema. El impacto sobre el usuario final es nulo, dado que el administrador no interactúa con el dashboard académico y su ausencia no limita ninguna funcionalidad ofrecida al usuario primario (UF01).

**Validación de coherencia temporal estricta en hitos (HU-06, criterio 1).** La historia de usuario HU-06 establecía que los hitos creados dentro de un semestre deben tener fechas coherentes con los límites temporales (fecha de inicio y fin) del semestre correspondiente. El sistema implementado valida los campos obligatorios del hito (RF006) y registra las fechas de inicio y cierre, pero no bloquea la creación de un hito cuyas fechas excedan los límites del semestre al que pertenece. Esta validación fue identificada durante el Sprint 3 como una mejora de calidad no crítica para el funcionamiento del MVP. Se decidió diferirla para una versión futura con el fin de no comprometer la entrega del sistema funcional dentro del plazo establecido.

Los demás aspectos listados como "fuera del alcance" en la Sección 4.3 del documento de formulación (sincronización institucional, inteligencia artificial, notificaciones y aplicaciones móviles nativas) no representan omisiones sino decisiones de diseño explícitas definidas desde el inicio del proyecto (Patiño Londoño et al., 2026a).

---

## 2. Pruebas de Software

El sistema EDU-ESTRATEGY implementa una estrategia de pruebas de tres niveles que cubre pruebas unitarias, de integración y End-to-End, en línea con las mejores prácticas de ingeniería de software moderna (Humble & Farley, 2010). A continuación se detalla cada nivel.

### 2.1 Pruebas Unitarias

**Herramienta:** Jest 29

**Ubicación:** `backend-edustrategy/__tests__/`

**Alcance:** Las pruebas unitarias cubren las tres capas internas del backend: controladores (`controladores/`), servicios (`servicios/`) y consultas a base de datos (`consultas/`). Adicionalmente, se prueba el middleware de autenticación JWT (`middlewares/`) y la configuración de conexión a la base de datos (`configuracion/`).

**Resultados de cobertura:**

**Tabla 2**

*Resultados de cobertura de pruebas unitarias del backend*

| Métrica | Resultado | Umbral requerido | Estado |
|---|---|---|---|
| Statements (sentencias) | 96.81% | 85% | ✅ Aprobado |
| Branches (ramas condicionales) | 95.71% | 85% | ✅ Aprobado |
| Functions (funciones) | 95.45% | 85% | ✅ Aprobado |
| Lines (líneas) | 97.10% | 85% | ✅ Aprobado |

*Nota.* El umbral mínimo de 85% está configurado en `backend-edustrategy/jest.config.js` y se verifica automáticamente en cada ejecución de `npm run test:coverage`. Si alguna métrica cae por debajo del umbral, el job `test-backend` del pipeline de CI falla, bloqueando el merge.

**Descripción de los módulos de prueba:**

- **Controladores (7 archivos):** Verifican que cada controlador HTTP procesa correctamente las solicitudes, llama a los servicios correspondientes y retorna los códigos de estado HTTP adecuados (200, 201, 400, 401, 404, 500).

- **Servicios (2 archivos):** Prueban la lógica de negocio de autenticación (validación de credenciales, generación de tokens JWT, conteo de intentos fallidos) y el servicio de dashboard (cálculo de tiempo total por asignatura y consolidado de notas).

- **Consultas (5 archivos):** Validan que las funciones de acceso a datos construyan correctamente las consultas SQL parametrizadas para usuarios, asignaturas, semestres, hitos y datos del dashboard.

- **Middleware (1 archivo):** Verifica que el middleware `validarToken` rechaza solicitudes sin token, con tokens inválidos o expirados, y permite el acceso con tokens válidos.

- **Configuración (1 archivo):** Prueba la configuración de la conexión al pool de PostgreSQL bajo diferentes condiciones de entorno (SSL habilitado y deshabilitado).

**Comando de ejecución:**

```bash
cd backend-edustrategy
npm run test:coverage
```

### 2.2 Pruebas de Integración

Las pruebas de integración verifican la interacción entre múltiples capas del sistema, comprobando que los componentes funcionan correctamente en conjunto.

#### 2.2.1 Integración del Backend (Supertest)

**Herramienta:** Supertest 7 sobre Jest 29

**Ubicación:** `backend-edustrategy/__tests__/rutas/`

**Descripción:** Se implementaron 7 suites de integración que levantan el servidor Express completo y envían solicitudes HTTP reales a cada grupo de endpoints. Las dependencias externas (base de datos) son simuladas mediante mocks de Jest para garantizar ejecuciones determinísticas en el entorno de CI.

**Tabla 3**

*Suites de pruebas de integración del backend*

| Archivo | Módulo probado | Endpoints cubiertos |
|---|---|---|
| `saludRutas.test.js` | Health check | `GET /api/salud` |
| `autenticacionRutas.test.js` | Autenticación | `POST /api/autenticacion/login`, `POST /api/autenticacion/registro` |
| `usuarioRutas.test.js` | Perfil de usuario | `GET /api/usuarios/perfil`, `PUT /api/usuarios/perfil` |
| `asignaturaRutas.test.js` | CRUD asignaturas | `GET`, `POST`, `PUT`, `DELETE /api/asignaturas` |
| `semestreRutas.test.js` | CRUD semestres | `GET`, `POST`, `PUT`, `DELETE /api/semestres` |
| `hitoRutas.test.js` | CRUD hitos | `GET`, `POST`, `PUT`, `DELETE /api/hitos` |
| `dashboardRutas.test.js` | Dashboard analítico | `GET /api/dashboard` |

**Comando de ejecución:**

```bash
cd backend-edustrategy
npm test
```

#### 2.2.2 Integración del Frontend (React Testing Library)

**Herramienta:** React Testing Library 16 + Jest (integrado en react-scripts)

**Ubicación:** `frontend/src/__tests__/`

**Descripción:** Se implementaron 3 suites de pruebas que renderizan los componentes de React en un entorno de prueba (jsdom) y simulan interacciones de usuario. Las llamadas a la API del backend se interceptan mediante stubs de `fetch` para aislar el frontend del servidor.

**Tabla 4**

*Suites de pruebas de integración del frontend*

| Archivo | Componente probado | Escenarios cubiertos |
|---|---|---|
| `Login.integration.test.js` | `Login.js` | Render del formulario, validación de campos, submit exitoso, manejo de error de credenciales, redirección al dashboard |
| `Dashboard.integration.test.js` | `Dashboard.js` | Carga de estadísticas, visualización de tabla de asignaturas, búsqueda en tiempo real, apertura de modales CRUD |
| `Perfil.integration.test.js` | `Perfil.js` | Carga de datos del perfil, edición de nombre y carrera, carga de foto de perfil, mensaje de éxito |

**Comando de ejecución:**

```bash
cd frontend
CI=true npm test -- --watchAll=false
```

### 2.3 Pruebas End-to-End

**Herramienta:** Playwright 1.60 (Chromium)

**Ubicación:** `e2e/`

**Descripción:** Las pruebas End-to-End simulan la interacción de un usuario real con la aplicación completa, desde el navegador. Para garantizar la ejecución en entornos de CI sin un backend activo, las llamadas a la API son interceptadas mediante `page.route()`, permitiendo definir respuestas controladas para cada endpoint.

**Tabla 5**

*Escenarios de pruebas End-to-End implementados*

| Archivo | Escenario | Pasos principales |
|---|---|---|
| `login.spec.js` | Inicio de sesión exitoso y navegación al dashboard | 1. Abrir la aplicación → 2. Ingresar credenciales válidas → 3. Verificar que el dashboard es visible |
| `login.spec.js` | Manejo de credenciales inválidas | 1. Ingresar credenciales incorrectas → 2. Verificar mensaje de error en pantalla |
| `crear-asignatura.spec.js` | Creación de una asignatura desde el dashboard | 1. Autenticarse → 2. Abrir modal "Nueva Asignatura" → 3. Completar el formulario → 4. Verificar que la asignatura aparece en la tabla |
| `actualizar-perfil.spec.js` | Actualización del perfil de usuario | 1. Autenticarse → 2. Navegar al perfil → 3. Editar nombre y carrera → 4. Guardar → 5. Verificar mensaje de éxito |

**Configuración técnica:**

- Navegador: Chromium (instalado con `npx playwright install chromium`)
- Timeout por test: 30 segundos
- Timeout por aserción: 5 segundos
- Artefactos en fallo: capturas de pantalla y videos en `test-results/`

**Comandos de ejecución:**

```bash
# Primera ejecución: instalar navegador
npx playwright install chromium

# Ejecutar en modo headless (CI)
npm run test:e2e

# Ejecutar con navegador visible (desarrollo)
npm run test:e2e:headed

# Ver reporte HTML
npm run test:e2e:report
```

---

## 3. Pipeline de CI/CD

### 3.1 Configuración de GitHub Actions

El pipeline de integración continua (CI) está implementado en `.github/workflows/ci.yml` y se ejecuta automáticamente en cada push a las ramas `main`, `develop` y ramas con prefijo `feat/**`, así como en cada Pull Request dirigido a `main`.

**Figura 1.** *Diagrama del flujo del pipeline CI/CD de EDU-ESTRATEGY*

```
Push / Pull Request
        │
        ▼
┌───────────────────────────────────────────────┐
│              GitHub Actions CI                │
│                                               │
│  ┌─────────────────┐  ┌─────────────────────┐ │
│  │  lint-frontend  │  │    lint-backend     │ │
│  │ ESLint+Prettier │  │       ESLint        │ │
│  └────────┬────────┘  └──────────┬──────────┘ │
│           │                      │             │
│           ▼                      ▼             │
│  ┌─────────────────┐  ┌─────────────────────┐ │
│  │ build-frontend  │  │    test-backend     │ │
│  │  npm run build  │  │  Jest ≥85% coverage │ │
│  └────────┬────────┘  └──────────┬──────────┘ │
│           │            ┌─────────┘             │
│           │            │                       │
│           │  ┌─────────────────────┐           │
│           │  │   test-frontend     │           │
│           │  │ React Testing Lib.  │           │
│           │  └──────────┬──────────┘           │
│           │             │                      │
│           └──────┬──────┘                      │
│                  ▼                             │
│         ┌─────────────────┐                   │
│         │    test-e2e     │                   │
│         │   Playwright    │                   │
│         └────────┬────────┘                   │
└──────────────────┼────────────────────────────┘
                   │ (si todo pasa)
                   ▼ merge a main
          ┌────────┴────────┐
          ▼                 ▼
       Vercel           Railway
     (frontend)         (backend)
```

*Nota.* El job `test-e2e` depende de `build-frontend` y `test-backend`. Un fallo en cualquier job anterior bloquea los jobs dependientes y, por tanto, bloquea el merge del Pull Request.

**Descripción de los jobs:**

**Job 1 — `lint-frontend`**  
Valida el estilo del código del frontend con ESLint y verifica el formato con Prettier. Se ejecuta con `npm run lint` y `npm run format:check`. Un fallo en este job bloquea el job `build-frontend`.

**Job 2 — `lint-backend`**  
Valida el estilo del código del backend con ESLint. Se ejecuta de forma paralela al job `lint-frontend`.

**Job 3 — `build-frontend`**  
Verifica que el frontend compila sin errores ejecutando `npm run build`. Depende de `lint-frontend`. El artefacto de build es utilizado por el job `test-e2e`.

**Job 4 — `test-backend`**  
Ejecuta la suite completa de Jest del backend con reporte de cobertura mediante `npm run test:coverage`. Falla si alguna de las cuatro métricas de cobertura (statements, branches, functions, lines) cae por debajo del 85%.

**Job 5 — `test-frontend`**  
Ejecuta las pruebas de integración del frontend con React Testing Library mediante `CI=true npm test -- --watchAll=false`.

**Job 6 — `test-e2e`**  
Ejecuta las pruebas End-to-End con Playwright sobre Chromium. Depende de `build-frontend` y `test-backend`. En caso de fallo, sube los directorios `playwright-report/` y `test-results/` como artefactos para diagnóstico.

### 3.2 Despliegue Continuo a Producción

El despliegue continuo (CD) es gestionado directamente por las plataformas de nube mediante integración nativa con GitHub. No requiere configuración adicional en el archivo de GitHub Actions.

**Frontend → Vercel**

Al realizar merge a la rama `main`, Vercel detecta automáticamente el cambio, ejecuta el comando de build (`npm run build` en el directorio `frontend/`) y publica la nueva versión del sitio estático de React. El tiempo típico de despliegue es inferior a dos minutos.

| Parámetro | Valor |
|---|---|
| Directorio raíz | `frontend/` |
| Comando de build | `npm run build` |
| Directorio de salida | `build/` |
| Rama de producción | `main` |
| Versión de Node.js | 20 |

**Backend → Railway**

Al realizar merge a la rama `main`, Railway reinicia el servicio con el nuevo código del backend. El servidor Express escucha en el puerto asignado por la plataforma mediante la variable de entorno `PORT`.

| Parámetro | Valor |
|---|---|
| Directorio raíz | `backend-edustrategy/` |
| Comando de inicio | `node servidor.js` |
| Rama de producción | `main` |
| Versión de Node.js | 20 |

### 3.3 Evidencia de Ejecuciones Exitosas

A continuación se presentan tres ejecuciones exitosas del pipeline de CI/CD, correspondientes a merges realizados durante el Sprint 3 del proyecto:

**Tabla 6**

*Registro de ejecuciones exitosas del pipeline de GitHub Actions*

| # | Evento | Rama | Commit | Jobs completados | Estado |
|---|---|---|---|---|---|
| 1 | Push (merge a main) | `main` | `38409bf9` - update documents | lint-frontend, lint-backend, build-frontend, test-backend, test-frontend, test-e2e | ✅ Exitoso |
| 2 | Push (merge a main) | `main` | `102b881f` - added end-2-end and integration test | lint-frontend, lint-backend, build-frontend, test-backend, test-frontend, test-e2e | ✅ Exitoso |
| 3 | Push (merge a main) | `main` | `b6bfc984` - added unit test | lint-frontend, lint-backend, build-frontend, test-backend, test-frontend, test-e2e | ✅ Exitoso |

*Nota.* Las capturas de pantalla correspondientes a cada ejecución se encuentran disponibles en el repositorio de GitHub del proyecto bajo la sección Actions: https://github.com/DavidMerchan93/edu-estrategy/actions

---

## 4. Aplicación en Producción

### 4.1 Dockerfile

El proyecto incluye Dockerfiles independientes para el backend y el frontend, siguiendo el principio de separación de responsabilidades (Turnbull, 2016).

**Backend — `backend-edustrategy/Dockerfile`**

```dockerfile
FROM node:20-alpine
WORKDIR /app/backend-edustrategy
COPY package*.json ./
RUN npm ci --omit=dev
COPY . .
EXPOSE 5000
CMD ["node", "servidor.js"]
```

El Dockerfile del backend utiliza la imagen oficial de Node.js 20 en su variante Alpine para minimizar el tamaño de la imagen. Solo se instalan las dependencias de producción (`--omit=dev`), y el servidor se expone en el puerto 5000.

**Frontend — `frontend/Dockerfile`**

```dockerfile
# Etapa 1: Construcción
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm ci --legacy-peer-deps
COPY . .
RUN npm run build

# Etapa 2: Servicio
FROM nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
```

El Dockerfile del frontend implementa un build multi-etapa: la primera etapa compila la aplicación React con Node.js, y la segunda etapa sirve los archivos estáticos generados mediante Nginx Alpine. Este enfoque reduce significativamente el tamaño final de la imagen al excluir las dependencias de desarrollo y Node.js del contenedor de producción.

### 4.2 Docker Compose

El proyecto incluye dos archivos de composición Docker que cubren los entornos de producción y desarrollo local:

**Producción — `docker-compose.yml`**

```yaml
version: '3.8'
services:
  backend:
    build:
      context: ./backend-edustrategy
      dockerfile: Dockerfile
    ports:
      - "5000:5000"
    env_file:
      - ./backend-edustrategy/.env

  frontend:
    build:
      context: ./frontend
      dockerfile: Dockerfile
    ports:
      - "3000:80"
    depends_on:
      - backend
```

Este archivo orquesta el backend y el frontend en contenedores independientes. El frontend depende del backend para garantizar el orden de inicio.

**Entorno local — `docker-compose.local.yml`**

```yaml
version: '3.8'
services:
  db:
    image: postgres:16-alpine
    environment:
      POSTGRES_DB: edustrategy
      POSTGRES_USER: edustrategy
      POSTGRES_PASSWORD: edustrategy123
    ports:
      - "5432:5432"
    volumes:
      - pgdata:/var/lib/postgresql/data
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U edustrategy"]
      interval: 5s
      timeout: 5s
      retries: 5

  backend:
    depends_on:
      db:
        condition: service_healthy

volumes:
  pgdata:
```

El archivo de entorno local añade un contenedor de PostgreSQL 16 Alpine con persistencia mediante volúmenes Docker y verificación de salud, permitiendo ejecutar el sistema completo sin dependencias externas (sin Supabase).

**Comando para ejecutar localmente:**

```bash
# Iniciar entorno local completo
docker compose -f docker-compose.yml -f docker-compose.local.yml up --build

# Detener y limpiar
docker compose -f docker-compose.yml -f docker-compose.local.yml down -v
```

### 4.3 Variables de Entorno

El sistema requiere las siguientes variables de entorno para su correcto funcionamiento:

**Tabla 7**

*Variables de entorno requeridas por el sistema EDU-ESTRATEGY*

| Variable | Descripción | Entorno |
|---|---|---|
| `DATABASE_URL` | Cadena de conexión completa a PostgreSQL (incluye host, puerto, base de datos, usuario y contraseña) | Backend (Railway / local) |
| `JWT_SECRET` | Clave secreta utilizada para firmar y verificar los tokens JWT. Debe ser una cadena aleatoria de alta entropía | Backend (Railway) |
| `PORT` | Puerto en que escucha el servidor Express. Railway asigna este valor automáticamente | Backend (Railway) |
| `NODE_ENV` | Entorno de ejecución (`production` en Railway, `development` en local) | Backend |

*Nota.* El repositorio incluye un archivo `.env.example` en el directorio `backend-edustrategy/` con la estructura de variables requeridas. Las variables con valores sensibles (como `JWT_SECRET` y `DATABASE_URL`) nunca deben incluirse en el control de versiones y se configuran directamente en el panel de administración de Railway.

### 4.4 URLs del Sistema en Producción

| Componente | URL de producción |
|---|---|
| Frontend (React SPA) | https://edu-estrategy.vercel.app |
| Backend (API REST) | https://edu-estrategy-api.railway.app |
| Documentación API (Swagger) | https://edu-estrategy-api.railway.app/api-docs |

*Nota.* Las URLs deben ser verificadas y actualizadas por el equipo con las URLs definitivas asignadas por Vercel y Railway al momento de la entrega.

---

## 5. Documentación Técnica del Proyecto

### 5.1 README del Repositorio

El repositorio principal de EDU-ESTRATEGY incluye un archivo `README.md` en la raíz que documenta los siguientes aspectos:

**Descripción del proyecto.** Resumen de qué es EDU-ESTRATEGY, cuál es su propósito y a quién está dirigido.

**Guía de instalación del sistema.** Instrucciones paso a paso para clonar el repositorio, instalar dependencias de backend (`npm ci`) y frontend (`npm ci --legacy-peer-deps`), configurar las variables de entorno y ejecutar el proyecto localmente.

**Arquitectura general del sistema.** Descripción de la arquitectura en tres capas: presentación (React), lógica de negocio (Express API REST) y persistencia (PostgreSQL), con referencia al diagrama C4 nivel 2 (Patiño Londoño et al., 2026b).

**Tecnologías utilizadas.**

**Tabla 8**

*Stack tecnológico de EDU-ESTRATEGY*

| Capa | Tecnología | Versión |
|---|---|---|
| Frontend | React, Vite, Chart.js | React 19, Vite 6 |
| Backend | Node.js, Express | Node.js 20, Express 5 |
| Base de datos | PostgreSQL | 14+ (Supabase) |
| Autenticación | JSON Web Token, bcrypt | JWT 9, bcrypt 6 |
| Pruebas backend | Jest, Supertest | Jest 29, Supertest 7 |
| Pruebas frontend | React Testing Library | RTL 16 |
| Pruebas E2E | Playwright | 1.60 |
| CI/CD | GitHub Actions | — |
| Contenedores | Docker, Docker Compose | Docker 24+ |
| Despliegue | Vercel (frontend), Railway (backend) | — |

**Instrucciones para ejecutar el proyecto localmente.**

```bash
# 1. Clonar el repositorio
git clone https://github.com/DavidMerchan93/edu-estrategy.git
cd edu-estrategy

# 2. Configurar variables de entorno del backend
cp backend-edustrategy/.env.example backend-edustrategy/.env
# Editar .env con los valores correspondientes

# 3. Instalar dependencias del backend
cd backend-edustrategy && npm ci

# 4. Instalar dependencias del frontend
cd ../frontend && npm ci --legacy-peer-deps

# 5. Iniciar ambos servicios simultáneamente (desde la raíz)
cd .. && npm start

# Alternativa con Docker (entorno local completo)
docker compose -f docker-compose.yml -f docker-compose.local.yml up --build
```

### 5.2 Documentación de API con Swagger

El backend de EDU-ESTRATEGY expone una interfaz de documentación de API interactiva mediante Swagger UI, disponible en la ruta `/api-docs` del servidor.

**Herramienta:** swagger-ui-express 5 + swagger-jsdoc

**Estándar:** OpenAPI 3.0

**Acceso en producción:** `https://edu-estrategy-api.railway.app/api-docs`

**Acceso en local:** `http://localhost:5000/api-docs`

La documentación de Swagger cubre todos los endpoints implementados en el sistema, organizados por tags:

**Tabla 9**

*Endpoints documentados en Swagger por módulo*

| Módulo (tag) | Endpoints | Métodos |
|---|---|---|
| Autenticación | `/api/autenticacion/login`, `/api/autenticacion/registro` | POST |
| Usuarios | `/api/usuarios/perfil`, `/api/usuarios/foto` | GET, PUT |
| Semestres | `/api/semestres`, `/api/semestres/:id` | GET, POST, PUT, DELETE |
| Asignaturas | `/api/asignaturas`, `/api/asignaturas/:id` | GET, POST, PUT, DELETE |
| Hitos | `/api/hitos`, `/api/hitos/:id` | GET, POST, PUT, DELETE |
| Dashboard | `/api/dashboard` | GET |
| Salud | `/api/salud` | GET |

Cada endpoint está documentado con: descripción de operación, parámetros de ruta y query, esquema del cuerpo de la solicitud (request body), esquemas de respuesta para todos los códigos HTTP posibles (200, 201, 400, 401, 404, 500) y el esquema de seguridad JWT requerido.

### 5.3 Documentación del Código con JSDoc

Las funciones clave del backend están documentadas mediante JSDoc, siguiendo el estándar de documentación de código para JavaScript (JSDoc.app, s.f.). La documentación se concentra en:

- **Controladores:** Cada función controladora documenta sus parámetros `req` (objeto Request de Express) y `res` (objeto Response), junto con una descripción del comportamiento esperado.

- **Servicios:** Las funciones de lógica de negocio (autenticación, cálculo de métricas del dashboard) incluyen documentación de parámetros de entrada, tipo de retorno y posibles excepciones.

- **Consultas:** Las funciones de acceso a datos documentan los parámetros SQL, el tipo de datos retornado y el propósito de cada consulta.

**Ejemplo de documentación JSDoc en un servicio:**

```javascript
/**
 * Autentica un usuario verificando sus credenciales contra la base de datos.
 * Incrementa el contador de intentos fallidos y bloquea la cuenta
 * tras tres intentos consecutivos.
 *
 * @param {string} email - Correo electrónico del usuario.
 * @param {string} password - Contraseña en texto plano para verificar con bcrypt.
 * @returns {Promise<{token: string, usuario: object}>} Token JWT y datos del usuario autenticado.
 * @throws {Error} Si las credenciales son inválidas o la cuenta está bloqueada.
 */
async function autenticarUsuario(email, password) { ... }
```

### 5.4 Wiki del Repositorio

El repositorio de EDU-ESTRATEGY cuenta con una Wiki activa en GitHub que documenta información complementaria a la que se encuentra en el código. La Wiki está organizada en las siguientes secciones:

- **Inicio:** Descripción general del proyecto y navegación de la Wiki.
- **Arquitectura:** Descripción detallada de la arquitectura en tres capas, con diagramas C4 nivel 1 y nivel 2.
- **Base de datos:** Esquema relacional completo, descripción de entidades y relaciones, script de inicialización.
- **API:** Referencia de endpoints, ejemplos de solicitudes y respuestas, manejo de errores.
- **Pruebas:** Estrategia de pruebas, comandos de ejecución, interpretación de reportes de cobertura.
- **CI/CD:** Configuración del pipeline, flujo de trabajo de ramas, procedimiento de despliegue.
- **Docker:** Instrucciones para ejecutar con Docker Compose en entorno local y de producción.
- **Decisiones de arquitectura (ADRs):** Registro de las seis decisiones arquitectónicas documentadas: lenguaje unificado (JavaScript), framework de frontend (React + Vite), framework de backend (Node.js + Express), arquitectura cliente-servidor REST, base de datos (PostgreSQL) y control de versiones (Git + GitHub + GitHub Actions) (Patiño Londoño et al., 2026b).

**URL de la Wiki:** https://github.com/DavidMerchan93/edu-estrategy/wiki

---

## Conclusiones

El desarrollo del proyecto EDU-ESTRATEGY permitió al equipo recorrer de manera integral el ciclo de vida de un sistema de software, desde la identificación del problema y la formulación del alcance hasta el despliegue en producción y la generación de documentación técnica. A lo largo de los tres sprints se evidenció la capacidad del equipo para tomar decisiones técnicas fundamentadas, adaptar el alcance ante restricciones de tiempo y mantener estándares de calidad medibles.

El sistema resolvió el problema central identificado: la fragmentación de la información académica en múltiples plataformas. EDU-ESTRATEGY centraliza en una única interfaz las asignaturas, hitos, tiempo invertido y calificaciones del estudiante, habilitando un análisis comparativo de su rendimiento académico que antes era imposible sin la intervención manual del usuario en varios sistemas.

La estrategia de pruebas de tres niveles (unitarias, integración, End-to-End) demostró ser efectiva para garantizar la calidad del sistema. La cobertura de pruebas unitarias del backend alcanzó el 96.81%, superando significativamente el umbral mínimo requerido del 85%. Esta disciplina de pruebas, enforced mediante el pipeline de CI/CD, garantizó que cada integración de código fuera validada automáticamente antes de ser incorporada a la rama principal.

La implementación del pipeline de GitHub Actions con seis jobs automatizados reflejó prácticas profesionales de ingeniería de software y permitió al equipo detectar regresiones de forma temprana, reduciendo el riesgo de introducir errores en producción. La integración con Vercel y Railway para el despliegue continuo completó el flujo DevOps, desde el commit hasta la aplicación accesible en línea.

Como aprendizaje principal, el equipo reconoce que la definición explícita del alcance desde la formulación del proyecto, incluyendo los aspectos fuera del alcance, fue fundamental para mantener el foco durante los sprints y justificar las decisiones de priorización. Las dos funcionalidades no implementadas (panel de administrador y validación temporal estricta de hitos) no afectan la propuesta de valor central del sistema y representan mejoras claramente identificadas para una versión futura.

---

## Referencias

> Humble, J., & Farley, D. (2010). *Continuous delivery: Reliable software releases through build, test, and deployment automation*. Addison-Wesley.

> IEBS Business School. (s.f.). *Metodologías ágiles: ¿Qué son y cuáles son más utilizadas?* IEBS Biztech School. https://www.iebschool.com/hub/que-son-metodologias-agiles-agile-scrum/

> IBM. (s.f.). *¿Qué es la arquitectura de tres niveles?* IBM Think. https://www.ibm.com/es-es/think/topics/three-tier-architecture

> Jones, M., Bradley, J., & Sakimura, N. (2015). *JSON Web Token (JWT)* (RFC 7519). Internet Engineering Task Force. https://datatracker.ietf.org/doc/html/rfc7519

> JSDoc.app. (s.f.). *JSDoc: API documentation generator for JavaScript*. https://jsdoc.app/

> Microsoft. (s.f.). *GitHub Actions documentation*. GitHub Docs. https://docs.github.com/en/actions

> Patiño Londoño, A., Merchan Bustos, D. S., Rodríguez Olmos, L. V., Hoyos Anacona, R., & Pérez Álvarez, B. A. (2026a). *Actividad 2 – Unidad 1: Documento de formulación del proyecto EDU-ESTRATEGY* [Documento académico inédito]. Ingeniería de Software, Proyecto de Software 23022026_C12_202631.

> Patiño Londoño, A., Merchan Bustos, D. S., Rodríguez Olmos, L. V., Hoyos Anacona, R., & Pérez Álvarez, B. A. (2026b). *Actividad 4: Diseño de prototipo EDU-ESTRATEGY* [Documento académico inédito]. Ingeniería de Software, Proyecto de Software 23022026_C12_202631.

> Playwright. (s.f.). *Playwright documentation*. Microsoft. https://playwright.dev/docs/intro

> PostgreSQL Global Development Group. (s.f.). *PostgreSQL documentation*. https://www.postgresql.org/docs/

> React Testing Library. (s.f.). *React Testing Library documentation*. https://testing-library.com/docs/react-testing-library/intro/

> Turnbull, J. (2016). *The Docker book: Containerization is the new virtualization*. James Turnbull.

> Visual Paradigm. (s.f.). *What is use case diagram?* Visual Paradigm Guide. https://www.visual-paradigm.com/guide/uml-unified-modeling-language/what-is-use-case-diagram/
