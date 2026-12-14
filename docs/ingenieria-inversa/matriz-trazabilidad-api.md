# Matriz de trazabilidad BD – API REST — EDU-ESTRATEGY

Relaciona cada tabla de PostgreSQL con las capas del backend Express 5 que la usan (`backend-edustrategy/src/`). Se obtuvo por inspección estática del código (`rutas` → `controladores` → `servicios` → `consultas`) contrastada con el esquema recuperado en [`diccionario-datos.md`](diccionario-datos.md).

- Todas las rutas, salvo `/api/autenticacion/*` y `/api/salud/*`, pasan por el middleware `validarToken` (JWT).
- Las consultas que leen o modifican datos de un estudiante hacen `JOIN` con `semestre` para comprobar que el recurso le pertenece al usuario del token.

---

## 1. Matriz resumen por tabla

| Tabla | Capa de acceso a datos | Módulo API (`/api/...`) | Operaciones | Impacto ante cambios |
|---|---|---|---|---|
| `tipo_actividad` | `consultas/hitoConsultas.js` | `/hitos` | R (catálogo y `JOIN` en listados) | Medio: un cambio de nombre o borrado afecta la creación de hitos (FK `RESTRICT`) |
| `credencial` | `servicios/autenticacionServicio.js`, `controladores/usuarioControlador.js` | `/autenticacion`, `/usuario` | C R U D | Crítico: login, bloqueo por intentos y emisión del JWT |
| `estudiante` | `servicios/autenticacionServicio.js`, `controladores/usuarioControlador.js` | `/autenticacion`, `/usuario` | C R U D | Crítico: su `id_estudiante` va en el JWT y es la raíz de todos los datos académicos |
| `administrador` | — (ninguna) | — (ninguno) | — | Nulo hoy: tabla sin uso desde la API (hallazgo H-03) |
| `semestre` | `consultas/semestreConsultas.js`, `asignaturaConsultas.js`, `dashboardConsultas.js`, `usuarioConsultas.js`, `hitoConsultas.js` | `/semestres`, `/asignaturas`, `/hitos`, `/dashboard`, `/usuario` | C R U D | Alto: todas las comprobaciones de propiedad pasan por esta tabla |
| `asignatura` | `consultas/asignaturaConsultas.js`, `dashboardConsultas.js`, `usuarioConsultas.js`, `hitoConsultas.js` | `/asignaturas`, `/hitos`, `/dashboard`, `/usuario` | C R U D | Alto: alimenta el tablero y el historial |
| `hito` | `consultas/hitoConsultas.js`, `dashboardConsultas.js`, `usuarioConsultas.js` | `/hitos`, `/dashboard`, `/usuario` | C R U D | Medio–Alto: de aquí salen promedios y horas |

Cobertura: 6 de 7 tablas (86 %) tienen al menos un endpoint. La tabla restante (`administrador`) queda documentada como hallazgo, así que el 100 % de las tablas está trazado.

---

## 2. Matriz detallada por endpoint

C = INSERT, R = SELECT, U = UPDATE, D = DELETE.

| Método y ruta | Controlador → servicio / consulta | tipo_actividad | credencial | estudiante | semestre | asignatura | hito |
|---|---|:-:|:-:|:-:|:-:|:-:|:-:|
| `POST /api/autenticacion/registro` | `registro` → `registrarUsuario` | | R C | C | | | |
| `POST /api/autenticacion/login` | `login` → `iniciarSesion` | | R U | R | | | |
| `GET /api/usuario/perfil` | `obtenerPerfil` (SQL en el controlador) | | R | R | | | |
| `PUT /api/usuario/perfil` | `actualizarPerfil` (SQL en el controlador) | | | U | | | |
| `PUT /api/usuario/foto` | `subirFoto` (multer + SQL en el controlador) | | | U | | | |
| `GET /api/usuario/semestres` | `obtenerHistorialSemestres` → `getHistorialSemestresDB` | | | | R | R | R |
| `DELETE /api/usuario/cuenta` | `eliminarCuenta` (SQL en el controlador) | | D | D | R D | R D | D |
| `POST /api/semestres` | `crearSemestre` → `desactivarSemestresActivosDB`, `crearSemestreDB` | | | | U C | | |
| `POST /api/asignaturas` | `crearAsignatura` → `getSemestreActivoPorEstudiante`, `crearAsignaturaDB` | | | | R | C | |
| `PUT /api/asignaturas/:id` | `actualizarAsignatura` → `actualizarAsignaturaDB` | | | | R | U | |
| `DELETE /api/asignaturas/:id` | `eliminarAsignatura` → `eliminarAsignaturaDB` | | | | R | D | |
| `GET /api/hitos/tipos` | `getTiposActividad` → `listarTiposActividad` | R | | | | | |
| `GET /api/hitos/:idAsignatura` | `listarHitos` → `listarHitosPorAsignatura` | R | | | R | R | R |
| `POST /api/hitos/:idAsignatura` | `crearHito` → `crearHitoDB` | | | | R | R | C |
| `PUT /api/hitos/:idHito` | `actualizarHito` → `actualizarHitoDB` | | | | R | R | U |
| `DELETE /api/hitos/:idHito` | `eliminarHito` → `eliminarHitoDB` | | | | R | R | D |
| `GET /api/dashboard` | `getDashboard` → `getDashboardData` → `getSemestreActivo`, `getAsignaturasPorSemestre` | | | | R | R | R |
| `GET /api/salud` | `verificarServidor` | | | | | | |
| `GET /api/salud/base-datos` | `verificarBaseDatos` (`SELECT NOW()`) | | | | | | |

Arranque del servidor (`servidor.js`): ejecuta `ALTER TABLE` sobre `estudiante` (`foto_url`) y `credencial` (`verificado`). Ver hallazgo H-01 en el diccionario de datos.

---

## 3. Observaciones de arquitectura

| Observación | Detalle |
|---|---|
| Capas no uniformes | Los módulos `asignaturas`, `hitos`, `semestres` y `dashboard` siguen la cadena `rutas → controladores → (servicios) → consultas`. En cambio, `usuarioControlador.js` ejecuta SQL directo con `pool.query` en 4 de sus 5 operaciones, y la autenticación hace el SQL dentro de `autenticacionServicio.js`. |
| Ruta sin base de datos | `GET /api/usuario/prueba` existe en `usuarioRutas.js`, no toca la base de datos y no tiene token. |
| Agregados del tablero | El promedio (`AVG(nota)`) y las horas (`SUM(horas_dedicadas)`) se calculan en SQL, no en JavaScript (`dashboardConsultas.js` y `usuarioConsultas.js`). |
