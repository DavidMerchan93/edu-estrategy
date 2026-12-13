# Diccionario de datos — EDU-ESTRATEGY

Recuperado por ingeniería inversa del esquema físico en PostgreSQL 16.

| Atributo | Valor |
|---|---|
| Origen del esquema | `docs/db-script.db`, cargado en el contenedor local `edu-db` (`postgres:16-alpine`) |
| Fuente de metadatos | `information_schema.columns`, `information_schema.table_constraints`, `information_schema.key_column_usage` y `pg_constraint` |
| DDL recuperado | [`ddl-edustrategy.sql`](ddl-edustrategy.sql), generado con `pg_dump --schema-only` |
| Diagrama | [`der-edustrategy.png`](der-edustrategy.png), exportado desde DBeaver Community |
| Esquema | `public` |
| Tablas | 7 |
| Columnas | 36 en el script, más 2 que agrega el backend al arrancar (ver sección 3) |

Convenciones: **PK** llave primaria, **FK** llave foránea, **UQ** valor único, **CK** restricción CHECK, **NN** no admite nulos. Todas las PK son `INTEGER GENERATED ALWAYS AS IDENTITY`.

---

## 1. Modelo y cardinalidades

```
credencial 1 ──── 0..1 estudiante 1 ──── N semestre 1 ──── N asignatura 1 ──── N hito N ──── 1 tipo_actividad
credencial 1 ──── 0..1 administrador
```

| Relación | Cardinalidad | FK | Regla de borrado |
|---|---|---|---|
| credencial → estudiante | 1 : 0..1 | `estudiante.id_credencial` (UQ) | `ON DELETE CASCADE` |
| credencial → administrador | 1 : 0..1 | `administrador.id_credencial` (UQ) | `ON DELETE CASCADE` |
| estudiante → semestre | 1 : N | `semestre.id_estudiante` | `ON DELETE CASCADE` |
| semestre → asignatura | 1 : N | `asignatura.id_semestre` | `ON DELETE CASCADE` |
| asignatura → hito | 1 : N | `hito.id_asignatura` | `ON DELETE CASCADE` |
| tipo_actividad → hito | 1 : N | `hito.id_tipo_actividad` | `ON DELETE RESTRICT` |

`credencial` es un supertipo de autenticación: la columna `rol` y las FK únicas implementan una especialización 1:1 hacia `estudiante` o `administrador`.

---

## 2. Tablas

### 2.1 `tipo_actividad`
Catálogo que clasifica los hitos (parcial, taller, quiz, proyecto, etc.).

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_tipo | integer | NO | IDENTITY | PK | Identificador del tipo |
| nombre | varchar(50) | NO | — | UQ `tipo_actividad_nombre_key` | Nombre del tipo de actividad |
| descripcion | varchar(200) | SÍ | — | — | Descripción opcional |

Filas de ejemplo en el script: 6.

### 2.2 `credencial`
Datos de acceso y control de seguridad del login (bcrypt y bloqueo tras 3 intentos fallidos).

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_credencial | integer | NO | IDENTITY | PK | Identificador de la credencial |
| email | varchar(100) | NO | — | UQ `credencial_email_key` | Correo con el que se inicia sesión |
| password_hash | varchar(255) | NO | — | — | Hash bcrypt de la contraseña (costo 10) |
| rol | varchar(20) | NO | — | CK `credencial_rol_check`: `'estudiante'` o `'administrador'` | Rol del usuario |
| intentos_login | integer | NO | `0` | — | Intentos fallidos consecutivos |
| bloqueado | boolean | NO | `false` | — | `true` al llegar a 3 intentos fallidos |
| verificado ⚠️ | boolean | SÍ | `false` | — | **No está en `db-script.db`.** La agrega `servidor.js` al arrancar (ver sección 3) |

Filas de ejemplo en el script: 3.

### 2.3 `estudiante`
Perfil académico del usuario con rol estudiante. Es la raíz de los datos académicos.

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_estudiante | integer | NO | IDENTITY | PK | Identificador del estudiante |
| id_credencial | integer | NO | — | FK → `credencial(id_credencial)` CASCADE; UQ | Credencial asociada (1:1) |
| identificacion | varchar(20) | NO | — | UQ `estudiante_identificacion_key` | Documento de identidad |
| nombre_completo | varchar(100) | NO | — | — | Nombre del estudiante |
| carrera | varchar(100) | NO | — | — | Programa académico |
| semestre_actual | integer | NO | — | CK entre 1 y 12 | Semestre que cursa |
| fecha_ingreso | date | NO | — | — | Fecha de ingreso a la universidad |
| foto_url ⚠️ | varchar(500) | SÍ | — | — | **No está en `db-script.db`.** La agrega `servidor.js` al arrancar (ver sección 3) |

Filas de ejemplo en el script: 2.

### 2.4 `administrador`
Perfil del usuario con rol administrador.

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_administrador | integer | NO | IDENTITY | PK | Identificador del administrador |
| id_credencial | integer | NO | — | FK → `credencial(id_credencial)` CASCADE; UQ | Credencial asociada (1:1) |
| nombre_completo | varchar(100) | NO | — | — | Nombre del administrador |

Filas de ejemplo en el script: 1.

### 2.5 `semestre`
Periodos académicos de cada estudiante. Solo uno puede estar activo a la vez (regla de aplicación, no de base de datos).

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_semestre | integer | NO | IDENTITY | PK | Identificador del semestre |
| id_estudiante | integer | NO | — | FK → `estudiante(id_estudiante)` CASCADE | Dueño del semestre |
| nombre | varchar(30) | NO | — | — | Nombre o periodo (p. ej. "2026-1") |
| fecha_inicio | date | NO | — | CK `chk_fechas_semestre` | Inicio del periodo |
| fecha_fin | date | NO | — | CK `chk_fechas_semestre`: `fecha_fin > fecha_inicio` | Fin del periodo |
| activo | boolean | NO | `false` | — | Semestre en curso |

Filas de ejemplo en el script: 2.

### 2.6 `asignatura`
Materias inscritas en un semestre.

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_asignatura | integer | NO | IDENTITY | PK | Identificador de la asignatura |
| id_semestre | integer | NO | — | FK → `semestre(id_semestre)` CASCADE; UQ compuesta | Semestre al que pertenece |
| nombre | varchar(100) | NO | — | UQ `uq_asignatura_semestre (id_semestre, nombre)` | Nombre de la materia (no se repite dentro del semestre) |
| nombre_docente | varchar(100) | NO | — | — | Docente que la dicta |

Filas de ejemplo en el script: 3.

### 2.7 `hito`
Actividades evaluables de una asignatura, con nota y horas invertidas.

| Columna | Tipo | Nulo | Default | Restricciones | Descripción |
|---|---|---|---|---|---|
| id_hito | integer | NO | IDENTITY | PK | Identificador del hito |
| id_asignatura | integer | NO | — | FK → `asignatura(id_asignatura)` CASCADE | Asignatura evaluada |
| id_tipo_actividad | integer | NO | — | FK → `tipo_actividad(id_tipo)` RESTRICT | Tipo de actividad |
| fecha_inicio | date | NO | — | CK `chk_fechas_hito` | Inicio de la actividad |
| fecha_cierre | date | NO | — | CK `chk_fechas_hito`: `fecha_cierre >= fecha_inicio` | Cierre o entrega |
| horas_dedicadas | numeric(5,2) | NO | — | CK `> 0` | Horas invertidas |
| nota | numeric(4,2) | SÍ | — | CK entre 0.00 y 5.00 | Calificación (nula mientras no se califique) |

Filas de ejemplo en el script: 8.

---

## 3. Hallazgos de la ingeniería inversa (deuda técnica)

Estos hallazgos se documentan sin modificar el código productivo, según el plan de contingencia del riesgo R-02.

| ID | Hallazgo | Evidencia | Impacto | Recomendación |
|---|---|---|---|---|
| H-01 | El esquema real no está completo en el script. `estudiante.foto_url` y `credencial.verificado` no existen en `docs/db-script.db`: los crea el backend al arrancar con `ALTER TABLE ... ADD COLUMN IF NOT EXISTS`. | `backend-edustrategy/servidor.js`, líneas 49–52 | Medio. Si el script se carga sin arrancar el backend, `GET /api/usuario/perfil` y `PUT /api/usuario/foto` fallan. Un DER sacado solo del script no muestra esas columnas. | Pasar ambas columnas al script o a una migración versionada. |
| H-02 | `credencial.verificado` se lee pero nunca se escribe. | Solo aparece en el `SELECT` de `obtenerPerfil` (`usuarioControlador.js`, línea 131) | Bajo. Siempre vale `false`. | Implementar la verificación de correo o retirar la columna. |
| H-03 | `administrador` no tiene endpoints. | Ningún archivo de `src/` la consulta; solo recibe datos del script | Bajo. Tabla sin uso funcional. | Documentarla como funcionalidad futura o retirarla. |
| H-04 | Borrado redundante. `DELETE /api/usuario/cuenta` borra a mano hito, asignatura, semestre, estudiante y credencial, aunque las FK ya tienen `ON DELETE CASCADE`. | `usuarioControlador.js`, líneas 253–295 | Bajo. Más código y más consultas de las necesarias. | Simplificar a un solo `DELETE FROM credencial`. |
| H-05 | La regla de un solo semestre activo por estudiante vive solo en la aplicación. | `desactivarSemestresActivosDB` en `semestreConsultas.js` | Bajo. Una inserción directa en la base de datos puede dejar dos semestres activos. | Índice único parcial: `UNIQUE (id_estudiante) WHERE activo`. |
| H-06 | El README y `docs/descripcion-proyecto.md` remiten a `docs/seed.sql`, que no existe. | README, línea 163 | Bajo. Confunde a nuevos mantenedores. | Corregir la ruta a `docs/db-script.db`. |
