Actividad 2 – Unidad 1 – Documento de formulación del proyecto. 

Alexander Patiño Londoño - 1054992551 David Stiven Merchan Bustos - 1023925771 Laura Valentina Rodriguez Olmos – 1027521432 Roxxana Hoyos Anacona - 1084262003 Breynner Alexander Pérez Álvarez - 1062014199 

Nombre del docente: Tatiana Cabrera 

Materia: Proyecto de software 23022026_C12_202631 

Ingeniería de software 2026 

## 1 introducción 

EDU-ESTRATEGY es una aplicación web de autogestión académica diseñada para centralizar y visualizar de forma integrada los datos dispersos del rendimiento estudiantil. A través de un panel visual estratégico, los estudiantes podrán relacionar sus notas con el tiempo invertido por asignatura, facilitando la toma de decisiones consciente sobre su proceso académico. 

En el contexto actual de la educación superior, el estudiante interactúa con múltiples plataformas digitales para consultar calificaciones, horarios y actividades. Sin embargo, estas herramientas operan de manera aislada, impidiendo una visión integral del desempeño académico. El presente documento formula el proyecto de software que aborda esta brecha, desde la identificación del problema hasta la definición de requisitos y metodología de desarrollo. 

## **2. Necesidad y Problema del Proyecto** 

## **2.1** Descripción del Problema 

Los estudiantes de las instituciones educativas acceden a su información académica de manera aislada o fraccionada: 

- Las notas están distribuidas dentro de cada asignatura y solo describen la actividad, unidad y ponderado correspondiente. 

- El tiempo dedicado a cada actividad, unidad de estudio o asignatura es desconocido. Aunque algunas plataformas reportan un tiempo de dedicación, este se limita al tiempo en que el estudiante permanece activo en la plataforma. 

En consecuencia, no existe una integración que permita al estudiante correlacionar el tiempo invertido con sus resultados académicos. Esto impide una reacción rápida y consciente frente a las distintas dimensiones de su gestión (Teams para horarios, campus virtual para notas, y una visión global de su desempeño académico). 

## **2.2 Contexto del Problema** 

La autonomía del estudiante en la actualidad requiere herramientas que lo alineen con la realidad del entorno profesional y laboral. Instrumentos como los KPIs o el Balanced Scorecard, ampliamente utilizados en el mundo empresarial, son referentes de gestión estratégica que 

permiten medir y controlar resultados frente a objetivos planteados. EDU-ESTRATEGY traslada este paradigma al contexto académico, habilitando al estudiante para gestionar su rendimiento con criterios estratégicos y datos concretos. 

## **2.3 Población Afectada** 

La población directamente afectada por esta problemática son los estudiantes de pregrado de instituciones de educación superior. Este grupo poblacional se encuentra en un proceso de alineación con las exigencias del mundo laboral, donde la capacidad de autogestión, análisis de indicadores y toma de decisiones basada en datos constituyen competencias esenciales y diferenciadoras. 

## **2.4 Justificación de la Solución Tecnológica** 

La solución propuesta es una aplicación web de autogestión académica que centraliza y transforma los datos dispersos en indicadores gráficos accionables. La plataforma se sustenta en una base de datos relacional que garantiza el registro íntegro e instantáneo de la información, alimentando un panel visual estratégico orientado a la toma de decisiones del usuario. 

La elección de una solución web responde a criterios de accesibilidad universal (disponible desde cualquier navegador), independencia del sistema operativo y facilidad de despliegue y mantenimiento. La arquitectura basada en API REST y JWT garantiza seguridad, escalabilidad e interoperabilidad con futuros sistemas institucionales. 

## **3. Objetivos del Proyecto** 

## **3.1** Objetivo General 

Desarrollar una aplicación web con una interfaz visual unificada y un panel integrado para la autogestión estratégica académica, que permita al estudiante analizar en tiempo real el conglomerado de las asignaturas cursadas, mostrando un balance entre las calificaciones obtenidas y el tiempo invertido en cada una. 

## **3.2 Objetivos Específicos** 

1. Implementar un sistema de autenticación de usuarios mediante JSON Web Token (JWT) que garantice el acceso seguro y personalizado a la plataforma. 

2. Desarrollar una interfaz visual tipo dashboard con gráficos de barras que relacionen las asignaturas, las notas y el tiempo invertido por el estudiante. 

3. Construir un módulo operativo integrado en la misma interfaz visual, que permita el registro y gestión de asignaturas, hitos y calificaciones de forma intuitiva. 

## **4. Alcance del Proyecto** 

- **4.1** Alcance Funcional del Sistema 

   - El sistema EDU-ESTRATEGY comprende el diseño, desarrollo y despliegue de una aplicación web full-stack orientada a la autogestión académica del estudiante. El alcance funcional abarca desde la autenticación del usuario hasta la visualización analítica de su rendimiento académico, integrando el registro de asignaturas, hitos y calificaciones en una única interfaz. 

## **4.2 Qué Incluirá el Proyecto** 

- Sistema de Login – Interfaz de autenticación con registro de usuario (identificación, nombre completo, carrera, semestre, fecha de ingreso). 

- Dashboard del semestre – Interfaz visual con gráficos de barras que relacionan tiempo invertido y nota por asignatura. (Interfaz 2, parte superior) 

- Módulo operativo – Panel de gestión donde las materias se registran en filas y las funcionalidades (CRUD) se acceden mediante botones organizados en columnas. (Interfaz 2, parte inferior) 

- Backend API REST – Servidor con lógica de negocio, operaciones CRUD y autenticación JWT. 

- Base de datos relacional – Persistencia de datos con PostgreSQL para registro íntegro de asignaturas, hitos y calificaciones. 

- Despliegue en producción – Implementación de pipeline CI/CD y publicación del sistema en entorno productivo. 

## **4.3 Aspectos Fuera del Alcance** 

- Sincronización automática con bases de datos institucionales o agendas externas del usuario. 

- Implementación de algoritmos de inteligencia artificial o aprendizaje automático. 

- Sistema de notificaciones, anuncios o alarmas programadas. 

- Aplicaciones móviles nativas (iOS / Android). 

## **4.4 Beneficios Esperados del Sistema** 

- Visibilidad consolidada: todas las asignaturas del semestre representadas en un único gráfico comparativo. 

- Autoanálisis del estudiante: al visualizar asignaturas, notas, tiempo invertido y docentes, el usuario puede identificar qué materias requieren mayor atención, en cuáles es más eficiente, y si existe correlación entre el docente y el rendimiento académico. 

- Toma de decisiones consciente: el estudiante dispone de indicadores claros para ajustar su estrategia de estudio de forma proactiva. 

- Reducción de la dispersión informativa: centralización de datos que actualmente se consultan en múltiples plataformas. 

## **5. Metodología de Desarrollo** 

## **5.1** Descripción General de Scrum 

El proyecto adoptará el marco ágil Scrum como metodología de desarrollo. Scrum es un framework iterativo e incremental que organiza el trabajo en ciclos cortos denominados Sprints, cada uno con un objetivo definido y entregables concretos. Esta metodología favorece la adaptación continua a cambios, la colaboración entre roles y la entrega temprana de valor al usuario. 

## **5.2 Roles del Equipo de Trabajo** 

- Product Owner – David: Define las prioridades del dashboard, los criterios de aceptación de cada funcionalidad y la visión del producto. 

- Scrum Master – Roxana: Asegura que el equipo cumpla los tiempos de entrega, facilita las ceremonias Scrum y elimina impedimentos. 

- Equipo de Desarrollo – Breiner, Alexander, Laura (3 personas): Responsables del desarrollo de backend y frontend, incluyendo la integración y el despliegue del sistema. 

- Todos los integrantes del equipo participan activamente en el desarrollo del sistema, colaborando en tareas de frontend, backend e integración. 

## **5.3 Organización del Trabajo mediante Sprints** 

El proyecto se estructura en tres Sprints de cuatro semanas cada uno, comprendidos entre los meses de abril, mayo y junio: 

- Sprint 1 – Estructuración del Backend: Diseño e implementación de la base de datos relacional PostgreSQL y desarrollo de la API REST para el módulo de inicio de sesión y autenticación mediante JSON Web Token (JWT). 

- Sprint 2 – Estructuración del Frontend: Desarrollo del panel operativo de usuario y del dashboard analítico utilizando la librería Chart.js para los gráficos de barras. 

- Sprint 3 – Ensamble y Despliegue: Integración de los módulos backend y frontend, implementación del pipeline de CI/CD y despliegue del sistema a entorno de producción. 

## **5.4 Herramientas de Gestión del Proyecto** 

- Gestión de tareas y tablero Scrum: Trello, Jira o Linear (a definir por el equipo). 

- Control de versiones: Git con repositorios en GitHub, con políticas de permisos, pull requests y code review. 

- Integración y entrega continua: GitHub Actions para el pipeline de CI/CD. 

- Comunicación del equipo: Microsoft Teams. 

## **6. Requisitos del Sistema** 

## **6.1** Requisitos Funcionales 

|ID|Nombre|Descripción|Prioridad|
|---|---|---|---|
|||||
|RF001|Registro<br>de<br>Usuario<br>(Login)|<br>El sistema debe permitir crear un registro de usuario<br>(estudiante) con los campos: identificación, nombre<br>completo, correo electrónico, contraseña, carrera, semestre<br>y fecha de ingreso.|Alta|
|RF002|Dashboard del|<br>El usuario debe poder visualizar una sección de semestre|Alta|
||Semestre|que incluya todas las asignaturas registradas para ese||
|||periodo académico.||
|||||
|RF003|CRUD<br>Asignatura|El usuario debe poder crear una asignatura con: nombre,<br>instructor asignado, actividades que la componen y<br>semestre. También debe poder editarla y eliminarla.|Alta|
|RF004|CRUD Hito|El usuario debe poder asignar, editar y eliminar hitos en|Alta|
|||cada asignatura, con los campos: día de inicio, día de||
|||cierre, tiempo dedicado (horas), tipo de actividad y nota.||
|||||
|RF005|Gestión<br>de<br>calificación|<br>El usuario debe poder asignar y modificar la calificación<br>correspondiente a cada hito registrado.|Alta|
|RF006|Validación de|<br>El sistema debe rechazar la creación de un hito cuando|Alta|
||Hito|falten campos obligatorios, evitando valores nulos que||
|||afecten la integridad de los gráficos.||
|RF007|Lógica<br>de<br>Negocio|<br>El backend debe ejecutar las operaciones lógicas<br>necesarias para contabilizar el tiempo total dedicado a cada<br>actividad y el consolidado de actividades por asignatura<br>junto a su nota|Alta|



|ID|Nombre|Descripción|Prioridad|
|---|---|---|---|
|RF008|Dashboard Analítico|El sistema debe generar gráficos de barras<br>que relacionen cada asignatura con su<br>instructor asignado, el tiempo invertido y la<br>nota obtenida.|Alta|
|RF009|Interfaz Unificada|El frontend debe mostrar en la parte superior<br>el gráfico del semestre con las asignaturas<br>relacionadas, y en la parte inferior el panel<br>de operaciones CRUD, todo en una interfaz<br>sencilla e intuitiva.|Alta|



Figura 1. Estructura de la aplicación (Reglas de Negocio) 

## **6.2** Requisitos No Funcionales 

|ID|Nombre|Descripción|
|---|---|---|
||||
|RNF010|Interoperabilidad (Alta)|El backend debe exponer una API REST usando<br>JSON para requests y responses. Los errores deben<br>retornar el código HTTP correspondiente. El<br>consumo de endpoints requiere token de acceso<br>JWT válido; si está ausente o expirado, el sistema<br>debe desloguear al usuario.|
|RNF011|Persistencia (Alta)|El backend debe persistir los datos en una base de|
|||datos relacional (PostgreSQL o compatible con el|
|||estándar del proyecto).|
||||
|RNF012|Seguridad (Alta)|Deben usarse consultas parametrizadas en todas las<br>operaciones de lectura/escritura para mitigar<br>ataques de inyección SQL.|
|RNF013|Conectividad (Media)|El servidor debe permitir llamadas desde el|
|||navegador<br>en<br>origen<br>diferente,<br>mediante|
|||configuración CORS acorde al entorno de|
|||desarrollo.|
||||
|RNF014|Confiabilidad (Alta)|Ante errores de base de datos u operaciones<br>inválidas, el servidor debe responder con códigos<br>HTTP apropiados: 400 (validación), 404 (no<br>encontrado), 500 (error interno).|



|ID|Nombre|Descripción|
|---|---|---|
||||
|RNF015|Rendimiento (Media)|El tiempo de respuesta de las operaciones CRUD|
|||típicas en entorno local debe ser menor a 2|
|||segundos para garantizar uso interactivo fluido.|
||||
|RNF016|Mantenibilidad (Media)|El código debe estar organizado en capas<br>reconocibles (servidor, acceso a datos, cliente) para<br>facilitar el mantenimiento y futuras extensiones.|
|RNF017|Portabilidad (Media)|La solución debe poder ejecutarse en entornos de|
|||laboratorio (Windows/Linux) con Node.js y el|
|||motor SQL según la documentación del repositorio.|
||||
|RNF018|Versionamiento (Alta)|Cada proyecto (backend y frontend) debe estar en<br>un repositorio independiente en GitHub, con<br>permisos específicos por rol (clonar, pull request,<br>code review), y con GitHub Actions configurado<br>para CI/CD.|



**7.** Identificación de Stakeholders y Usuarios Finales 

- **7.1** Stakeholders 

|ID|Nombre|Descripción||
|---|---|---|---|
|||||
|ST01|Institución<br>Educativa|Organización cuya población estudiantil se beneficia del sistema.<br>Interesada en la mejora del rendimiento y retención académica.|<br>|
|ST02|Equipo<br>de|Responsable del diseño, implementación y mantenimiento de la||
||Desarrollo|plataforma. Rol técnico y operativo del proyecto.||
|||||



|ID|Nombre|Descripción|
|---|---|---|
||||
|ST03|Docentes|Actores indirectamente relacionados, dado que sus datos (nombre,<br>metodología) son referenciados en el sistema como variables de<br>análisis del estudiante.|
|ST04|Administrador|Responsable de gestionar las cuentas de estudiantes, los repositorios,|
||del Sistema|accesos y permisos dentro de la plataforma.|
||||
|ST05|Soporte<br>Técnico|Encargado de atender y solucionar errores reportados por los usuarios<br>durante la operación del sistema.|



## **7.2** Usuarios Finales 

|ID|Nombre|Descripción|
|---|---|---|
||||
|UF01|Estudiante de<br>Pregrado|Usuario primario del sistema. Accede a la plataforma para registrar<br>y visualizar su gestión académica: asignaturas, hitos, tiempo<br>invertido y calificaciones. Su objetivo es tomar decisiones<br>estratégicas sobre su desempeño.|
|UF02|Administrador|Usuario con permisos extendidos para gestionar estudiantes,|
|||cuentas y configuraciones del sistema. No interactúa con el|
|||dashboard académico.|
||||



Nota: Los docentes y la institución educativa no son usuarios directos de la plataforma en esta versión del sistema. Su presencia se limita a ser datos referenciados dentro de las asignaturas registradas por el estudiante. 

## **8. Historias de usuario** 

HU-01 — Registro e inicio de sesión Prioridad (Alta) 

Como estudiante, quiero registrarme e iniciar sesión en la plataforma, para acceder de forma segura a mi información académica. 

Criterios de aceptación: 

- ✓ La contraseña debe tener mínimo 6 caracteres alfanuméricos. 

- ✓ El sistema debe validar que el usuario sea creado con un correo electrónico. 

- ✓ Si el inicio de sesión falla por credenciales inválidas, debe mostrar mensaje de error y solo 3 intentos permitidos. 

HU-02 — Registro y gestión de asignaturas – Prioridad (Alta) 

Como estudiante, quiero crear, editar y eliminar asignaturas, para organizar mi información académica. 

Criterios de aceptación: 

- ✓ El estudiante debe poder registrar el nombre del tutor y de la asignatura. 

- ✓ El sistema debe permitir editar nombre, docente y semestre de la asignatura 

- ✓ Para realizar cualquier eliminación, asignaturas, hitos, tutor, el sistema debe pedir confirmación. 

HU-03 — Validación de integridad de datos en hitos (Según tipo de actividad) - Prioridad (Alta) 

Como estudiante, quiero registrar y gestionar hitos académicos, para llevar control de mis actividades y evaluaciones. 

Criterios de aceptación: 

- ✓ El software debe permitir seleccionar el tipo de actividad desde una lista (Catálogo): taller, test, etc. 

- ✓ Para registro de notas, el ponderado será entre 0.0 hasta 0.5. También Registrar el tiempo que ha invertido en horas en cada hito. 

- ✓ Cada semestre debe tener asignada las asignaturas, estas los hitos y los hitos las actividades. 

HU-04 — Visualización del semestre activo – Prioridad media. 

Como estudiante, quiero visualizar un dashboard con mis asignaturas, tiempo invertido y calificaciones, para analizar mi rendimiento académico. 

Criterios de aceptación: 

- ✓ El dashboard debe mostrar los ponderados de todas las asignaturas del semestre. 

- ✓ Cada asignatura debe tener relacionada el tiempo invertido y la nota. 

- ✓ La información debe ser creciente, al agregar hitos, automáticamente deben alimentar los gráficos. 

HU-05 — Respuesta del sistema ante errores de operación - Prioridad media. 

Como estudiante, quiero recibir mensajes claros cuando ocurra un error, para corregir la información ingresada. 

Criterios de aceptación: 

- ✓ Los campos vacíos y obligatorios deben estar resaltados en color rojo. 

- ✓ Los mensajes que muestre el sistema, deben poder explicar cómo dar solución o reporte al administrador. 

HU-06 — Trazabilidad y coherencia al crear un semestre - Prioridad media. 

Como estudiante quiero dar un lapso de tiempo a cada semestre, que este tenga un inicio y un fin (Fechas) 

Criterios de aceptación: 

- ✓ Cuando se asignen: asignaturas, hitos o actividades a un semestre, deben estar con lapsos de tiempo coherentes con el mínimo y máximo del semestre. 

- ✓ El sistema solo puede mostrar el dashboard del semestre actual en el que se trabaja. 

## **9. Flujo de solución** 

## **9.1.** Diagrama de flujo del sistema 

El sistema inicia cuando el usuario accede a la plataforma y se registra o inicia sesión. Tras validar sus credenciales, accede al dashboard, donde puede visualizar y gestionar sus asignaturas, hitos, tiempo invertido y calificaciones. Cada acción realizada actualiza la base de datos y se refleja en tiempo real en la interfaz. 

Link:https://lucid.app/lucidchart/9a8b8085-3800-4723- 

882d74e13dbc92e1/edit?viewport_loc=-699%2C- 

47%2C2048%2C861%2Cjr4XjDDtQLtju&invitationId=inv_8e5ed1cc-82fb-49a5-bcd4- 

8cb4793c6bcb 

## **9.2. Flujo de interacción del usuario** 

El usuario ingresa sus credenciales en la interfaz y selecciona la acción a realizar (crear, editar o eliminar). El sistema procesa la solicitud, valida los datos, actualiza la información en la base de datos y refleja los cambios en el dashboard. 

Link: https://lucid.app/lucidchart/c9fd8346-b462-4218-87e6- 

d0614aa307ec/edit?viewport_loc=-867%2C- 

27%2C3063%2C1288%2CIjmk7Uk72Y5gb&invitationId=inv_3c8abf49-b9c3-4013-971709b1175843c9 

**==> picture [465 x 144] intentionally omitted <==**

**----- Start of picture text -----**<br>
CwDS >|( gree credence J Selcclonaraccn:  (CRUD) C/ >)7<br>|\\/<br>||:\\\ / /<br>- ‘ _—_ - | /<br>Vadar [credenciles] | <Oacrccano wander me+ Carger dashboard \\ //<br>j { -|\No’Sy f 1| _7 L/<br>| SS<br>L |\J| . T| ‘ *<br>\| \ ||<br>}\ i]<br>\ |<br>. ’ . rf<br>| conte te scutes me<br>**----- End of picture text -----**<br>


## **10. Solución tecnológica a implementar** 

## **10.1** Descripción general del sistema 

La solución tecnológica propuesta para EDU-ESTRATEGY consiste en el desarrollo de una aplicación web orientada a la autogestión académica del estudiante, cuyo propósito es integrar, organizar y analizar la información relacionada con su desempeño académico en un solo entorno. El sistema permitirá al usuario registrar y gestionar sus asignaturas, actividades académicas (hitos), tiempos de dedicación y calificaciones, consolidando esta información en un panel visual tipo dashboard. A partir de esta integración, el estudiante podrá observar de manera clara la relación entre el tiempo invertido y los resultados obtenidos, facilitando un análisis más consciente de su rendimiento. 

A diferencia de las plataformas académicas tradicionales, que presentan la información de forma fragmentada, EDU-ESTRATEGY propone una visión unificada que no solo muestra datos, sino que los convierte en indicadores útiles para la toma de decisiones. Esto transforma la experiencia del estudiante, pasando de un rol pasivo de consulta a uno activo de gestión y análisis de su proceso académico. 

## **10.2 Arquitectura general de la solución** 

Linkhttps://lucid.app/lucidchart/dfde53df-d0d9-4d3e-aabe-af2b620c2520/edit?viewport_loc=2384%2C-743%2C2973%2C1365%2C0_0&invitationId=inv_2876fa4c-d273-4052-aa0494757614315c 

La arquitectura del sistema se basa en un modelo cliente-servidor de tipo full-stack, estructurado en tres capas principales: presentación (frontend), lógica de negocio (backend) y persistencia de datos (base de datos). 

En la capa de presentación, el sistema ofrece una interfaz web interactiva que permite al usuario registrar información y visualizar su desempeño mediante gráficos y tablas organizadas en un dashboard. Esta capa está diseñada para ser intuitiva, facilitando la navegación y el uso continuo del sistema. 

La capa de lógica de negocio, implementada a través de una API REST, se encarga de procesar las solicitudes del usuario, aplicar las reglas del sistema (como validaciones y cálculos de tiempo y notas) y gestionar la autenticación mediante tokens seguros. Esta capa actúa como intermediaria entre la interfaz y los datos. 

Por último, la capa de persistencia almacena toda la información del sistema en una base de datos relacional, garantizando integridad, consistencia y disponibilidad de los datos a lo largo del tiempo. La comunicación entre las capas se realiza mediante solicitudes HTTP en formato JSON, lo que permite una interacción eficiente y desacoplada entre los componentes. Esta arquitectura facilita la escalabilidad del sistema y su posible integración futura con otros servicios académicos. 

## **10.3 Tecnologías a utilizar** 

Para el desarrollo de la solución se emplearán tecnologías modernas que permiten construir un sistema robusto, mantenible y alineado con buenas prácticas de ingeniería de software. 

En el frontend se utilizará React, como librería principal para la construcción de interfaces dinámicas, junto con herramientas de desarrollo como Vite. Para la visualización de datos se implementará Chart.js, permitiendo representar gráficamente la relación entre tiempo invertido y calificaciones. 

En el backend se utilizará Node.js con el framework Express, lo que permitirá desarrollar una API REST eficiente para la gestión de la lógica del sistema. La autenticación se realizará mediante JSON Web Token (JWT), garantizando el acceso seguro a la plataforma. 

Para la persistencia de datos se empleará una base de datos relacional como PostgreSQL, adecuada para manejar estructuras organizadas como usuarios, asignaturas, hitos y semestres. 

Adicionalmente, se utilizarán herramientas como Git y GitHub para el control de versiones, así como GitHub Actions para la automatización de procesos de integración y despliegue continuo (CI/CD). Estas herramientas permiten mantener la calidad del código y facilitar el trabajo colaborativo del equipo. 

## **10.4 Beneficios esperados del sistema** 

La implementación de EDU-ESTRATEGY aportará beneficios significativos en la forma en que el estudiante gestiona su proceso académico. 

En primer lugar, permitirá una centralización de la información, evitando la dispersión de datos en múltiples plataformas y facilitando su consulta en un solo lugar. 

Asimismo, el sistema promoverá el análisis del rendimiento académico, ya que el estudiante podrá identificar patrones entre el tiempo dedicado y los resultados obtenidos, lo que le permitirá reconocer fortalezas y debilidades en su proceso de aprendizaje. 

Otro beneficio relevante es la toma de decisiones informada, dado que el usuario contará con indicadores claros que le permitirán ajustar su estrategia de estudio, priorizar asignaturas y optimizar su tiempo. 

De igual manera, el sistema contribuye al desarrollo de habilidades como la autogestión, el pensamiento analítico y la planificación, competencias fundamentales en el contexto académico y profesional. 

Finalmente, al tratarse de una solución web accesible desde cualquier navegador, el sistema ofrece disponibilidad y flexibilidad, permitiendo su uso en diferentes entornos sin requerimientos técnicos complejos. 

En conjunto, estos beneficios posicionan a EDU-ESTRATEGY como una herramienta que no solo apoya el seguimiento académico, sino que también fortalece la capacidad del estudiante para gestionar su propio proceso formativo. 

## **11. Modelamiento del sistema** 

## **11.1** Diagramas estructurales 

Los diagramas estructurales permiten representar la organización interna del sistema, mostrando sus componentes principales, la relación entre ellos y la forma en que se estructura la información. En el caso del sistema EDU-ESTRATEGY, estos diagramas son fundamentales para comprender cómo se modelan los datos y cómo se distribuyen los elementos que conforman la solución tecnológica. 

Dentro de este tipo de diagramas se incluyen el diagrama de clases y el diagrama de componentes, los cuales permiten abordar el sistema desde dos perspectivas complementarias. Por un lado, el diagrama de clases describe la estructura lógica del sistema, identificando las entidades principales como usuario, semestre, asignatura, hito y tipo de actividad, así como las relaciones entre ellas. Este diagrama facilita la comprensión de cómo se organiza la información académica del estudiante y sirve como base para el diseño de la base de datos. 

Por otro lado, el diagrama de componentes representa la estructura técnica del sistema, mostrando la división en módulos como el frontend, el backend, la base de datos y los servicios de autenticación. Este diagrama permite entender cómo interactúan las diferentes partes del sistema y cómo se comunican entre sí para garantizar su funcionamiento. 

## **11.2 Diagrama de clases** 

https://drive.google.com/file/d/1XCj-MYXXfeAKpuSkPTcP9U0waacNxzb4/view?usp=sharing 

Este diagrama permite entender cómo se organiza la información del sistema desde el punto de vista lógico. Además, facilita la transición hacia el diseño de la base de datos, ya que las clases identificadas pueden mapearse de manera directa a tablas relacionales, conservando relaciones de uno a muchos entre usuario-semestre, semestre-asignatura y asignatura-hito. De igual forma, el uso de una clase específica para tipo de actividad fortalece la consistencia del sistema y evita registros ambiguos o duplicados al momento de categorizar las actividades académicas. 

## **11.3 Diagrama de componentes** 

link https://drive.google.com/file/d/1yzkF3crJUxCUo1ohgAbMUE8s9IyhnofD/view?usp=drive_ 

El diagrama de componentes de EDU-ESTRATEGY muestra la arquitectura general del sistema y la interacción entre sus principales módulos. El usuario accede a la aplicación a través del frontend, desde donde realiza las operaciones del sistema. 

El frontend se comunica con el backend mediante solicitudes HTTP/JSON, donde se procesa la lógica del negocio y las validaciones. A su vez, el backend se apoya en un componente de autenticación para gestionar el acceso seguro mediante tokens JWT y se conecta con la base de datos para almacenar y consultar la información. 

Este modelo refleja una arquitectura organizada por capas, facilitando la claridad, el mantenimiento y la escalabilidad del sistema. 

## **11.4. Diagrama de comportamiento** 

El sistema inicia con la autenticación del usuario. Una vez validadas las credenciales, se le da acceso y se habilita el entorno de trabajo, donde puede registrar y gestionar asignaturas e hitos. 

Cada acción pasa por un proceso de validación y persistencia en la base de datos, generando como resultado la actualización de la información mostrada en el dashboard. 

Link:https://lucid.app/lucidchart/8df2e153-39ab-45b1-b986- 

de35160899b7/edit?invitationId=inv_d8a9fca6-32db-40a0-997c-d2c1a8b3be42 

## **11.5 Diagrama de casos de uso** 

El estudiante accede al sistema e inicia sesión. Posteriormente, puede gestionar asignaturas e hitos, así como visualizar su rendimiento en el dashboard. Cada acción realizada es procesada por el sistema y la información se actualiza en tiempo real. Link: https://lucid.app/lucidchart/3b1f3a24-2092-4df6-a16bbe263d3b8616/edit?viewport_loc=99%2C240%2C969%2C607%2CU8vAGJhI2U 

9QP&invitationId=inv_10dd10d6-a6ec-4dd2-b042-d9438fe8af49 

**==> picture [267 x 264] intentionally omitted <==**

**----- Start of picture text -----**<br>
Sistema EDU-ESTRATEGY.<br>Iniciar sesi6n / Registro<br>C ) Gestionar asignaturas<br>a<br>ae Gestionar hitos<br>Estudiante<br>Visualizar dashboard<br>**----- End of picture text -----**<br>


**==> picture [34 x 73] intentionally omitted <==**

**----- Start of picture text -----**<br>
O<br>Estudiante<br>**----- End of picture text -----**<br>


## **11.6 Diagrama Entidad Relación (ER)** 

https://dbdiagram.io/d/Edu-Estrategy-69cf61f3808962968410c97d 

## **11.7 Descripción general de las entidades principales del sistema** 

- Usuario: Es la representación del estudiante. Contiene sus datos básicos de perfil (identificación, nombre completo, carrera, semestre activo, fecha de ingreso) junto con 

sus credenciales de acceso. Actúa como la entidad principal del sistema ya que todos los demás datos le pertenecen directamente y son de acceso privado. 

- Semestre: Organiza las asignaturas correspondientes a un mismo periodo académico. Contiene un nombre (por ejemplo "2026-1") y una fecha de inicio y fin. Un usuario puede tener varios semestres registrados a lo largo del tiempo, pero el dashboard visualiza el semestre activo. 

- Asignatura: Representa cada materia cursada dentro de un semestre. Almacena el nombre de la materia, el nombre del docente y la relación con el semestre al que pertenece. Desde esta entidad se calculan las métricas del dashboard: tiempo total invertido y la nota. 

- Hito: Es la entidad más detallada. Corresponde a cada actividad evaluativa dentro de una asignatura (quiz, parcial, proyecto, taller, etc.). Registra las fechas de inicio y cierre, el tiempo dedicado en horas, el tipo de actividad y la nota que se obtuvo. Para garantizar que esta información sea mostrada correctamente en el dashboard, el sistema no permite omitir los campos obligatorios. 

- Tipo de actividad: Funciona como una entidad catálogo que estandariza la clasificación de los hitos. Le facilita al estudiante analizar y comparar su desempeño según el tipo de evaluación, permitiendo identificar, por ejemplo, en qué tipo de actividades obtiene mejores resultados. 

## **Conclusiones:** 

- La definición del alcance funcional y los requisitos del sistema nos permitió delimitar el producto a construir: una aplicación web full-stack que integra autenticación JWT, operaciones CRUD sobre asignaturas e hitos, y un dashboard analítico con gráficos de barras. Esta delimitación explícita —incluyendo los aspectos fuera del alcance como notificaciones, IA o aplicaciones móviles nativas— garantiza un desarrollo enfocado, sostenible dentro del tiempo disponible y alineado con los objetivos académicos del proyecto. 

- La adopción de Scrum como metodología de desarrollo, estructurada en tres sprints de cuatro semanas, nos brinda un marco de trabajo iterativo que nos favorece en la entrega incremental de valor y la adaptación ante imprevistos. La distribución de roles —Product 

Owner, Scrum Master y equipo de desarrollo— junto con herramientas como Jira, GitHub y GitHub Actions, establece una base profesional que replica las dinámicas reales del entorno laboral, fortaleciendo nuestras competencias en gestión ágil de proyectos de software. 

• El modelamiento del sistema —mediante diagramas de clases, componentes, comportamiento, casos de uso y entidad-relación— nos permite validar la coherencia arquitectónica de la solución antes de iniciar su implementación. La arquitectura en tres capas (frontend, backend, base de datos) garantiza separación de responsabilidades, mantenibilidad y escalabilidad, sentando las bases para que futuras versiones del sistema puedan incorporar integraciones institucionales u otras funcionalidades sin comprometer la integridad del núcleo actual permitiéndonos respetar el principio de Single Responsibility de los principios SOLID. 

## **SEGUNDA ENTREGA** 

**Actividad 4 Diseño de prototipo** 

**Proyecto:** EDU-STRATEGY 

**Asignatura:** Proyecto de Software 

**Docente:** Tatiana Cabrera 

## **Equipo de trabajo:** 

Alexander Patiño Londoño David Stiven Merchan Bustos Laura Valentina Rodríguez Olmos Roxxana Hoyos Anacona Breynner Alexander Pérez Álvarez 

**Fecha:** mayo de 2026 

A partir de esta hoja se presentan los elementos nuevos desarrollados para la segunda entrega del proyecto, de acuerdo con los ajustes realizados a partir de la retroalimentación recibida. 

## **1. Actualización del MVP** 

## **1.1 Historias de Usuario y Criterios de Aceptación:** 

## **HU-01 — Registro e inicio de sesión - Prioridad (Alta)** 

- **Como:** Estudiante, quiero registrarme e iniciar sesión en la plataforma, para acceder de forma segura a mi información académica. 

- **Criterios de aceptación:** 

   - La contraseña debe tener mínimo 6 caracteres alfanuméricos. 

   - El sistema debe validar que el usuario sea creado con un correo electrónico. 

   - Si el inicio de sesión falla por credenciales inválidas, debe mostrar mensaje de error y solo permitir 3 intentos. 

## **HU-02 — Registro y gestión de asignaturas – Prioridad (Alta)** 

- **Como:** Estudiante, quiero crear, editar y eliminar asignaturas, para organizar mi información académica. 

- **Criterios de aceptación:** 

   - El estudiante debe poder registrar el nombre del tutor y de la asignatura. 

   - El sistema debe poder permitir realizar correcciones. 

   - Para realizar cualquier eliminación (asignaturas, hitos, tutor), el sistema debe pedir confirmación. 

## **HU-03 — Validación de integridad de datos en hitos (Según tipo de actividad) - Prioridad** 

## **(Alta)** 

- **Como:** Estudiante, quiero registrar y gestionar hitos académicos, para llevar control de mis actividades y evaluaciones. 

- **Criterios de aceptación:** 

   - El software debe permitir seleccionar el tipo de actividad desde una lista (Catálogo): taller, test, etc. 

- Para registro de notas, el ponderado será entre 0.0 hasta 0.5. 

- También se debe registrar el tiempo que ha invertido en horas en cada hito. 

- Cada semestre debe tener asignadas las asignaturas, estas los hitos y los hitos las actividades. 

## **HU-04 — Visualización del semestre activo – Prioridad (Media)** 

- **Como:** Estudiante, quiero visualizar un dashboard con mis asignaturas, tiempo invertido y calificaciones, para analizar mi rendimiento académico. 

- **Criterios de aceptación:** 

   - El dashboard debe mostrar los ponderados de todas las asignaturas del semestre. 

   - Cada asignatura debe tener relacionada el tiempo invertido y la nota. 

   - La información debe ser creciente; al agregar hitos, automáticamente deben alimentar los gráficos. 

## **HU-05 — Respuesta del sistema ante errores de operación - Prioridad (Media)** 

- **Como:** Estudiante, quiero recibir mensajes claros cuando ocurra un error, para corregir la información ingresada. 

- **Criterios de aceptación:** 

   - Los campos vacíos y obligatorios deben estar resaltados en color rojo. 

   - Los mensajes que muestre el sistema deben poder explicar cómo dar solución o reporte al administrador. 

## **HU-06 — Trazabilidad y coherencia al crear un semestre - Prioridad (Media)** 

- **Como:** Estudiante, quiero dar un lapso de tiempo a cada semestre, que este tenga un inicio y un fin (Fechas). 

- **Criterios de aceptación:** 

   - Cuando se asignen: asignaturas, hitos o actividades a un semestre, deben estar con lapsos de tiempo coherentes con el mínimo y máximo del semestre. 

   - El sistema solo puede mostrar el dashboard del semestre actual en el que se trabaja. 

## **2. Ajuste en el diagrama de casos de uso** 

## _**Figura Diagrama de clases Edu-Strategy**_ 

se incluye recuadro que representa el sistema. 

https://drive.google.com/file/d/1XCj-MYXXfeAKpuSkPTcP9U0waacNxzb4/view 

_**.2 Diagrama de casos de uso general de Edu-Strategy**_ 

Creación del diagrama de arquitectura general. = https://excalidraw.com/?element 5nOihpfcRDJMOYBHpKq96 

- **.3 Diagrama de arquitectura** 

## **2. Prototipo funcional del sistema** 

## **2.1 Descripción del prototipo** 

El prototipo funcional del sistema EDU-STRATEGY fue diseñado con una arquitectura clienteservidor. Tiene un frontend interactivo que se conecta a un backend construido con Node.js y Express, todo respaldado por una base de datos PostgreSQL. El sistema facilita que los usuarios inicien sesión usando sus credenciales institucionales y también les permite gestionar la información de su perfil estudiantil. La comunicación entre el frontend y el backend se hace a través de una API REST, lo que asegura que la interacción sea fluida y eficiente. 

Para la seguridad del sistema, se implementó el uso de JSON Web Tokens (JWT), lo cual permite proteger los endpoints y asegurar que únicamente los usuarios autenticados puedan acceder a la información. 

Link video explicativo: 

https://drive.google.com/file/d/1c2f5gkTx03MEODg0wKK4GdlmoWlZa1Nm/view?usp=dri vesdk 

## **2.2 Interfaz alineada con Figma** 

El diseño de la interfaz de usuario fue desarrollado en la herramienta Figma, donde se definieron los componentes visuales, la navegación y la experiencia de usuario del sistema. 

El desarrollo del frontend se realizó respetando este diseño, garantizando coherencia entre el prototipo de alta fidelidad y la implementación funcional. 

Enlace Figma: https://www.figma.com/design/6uhH7uqoVycriPgkTujNyf/EDU-STRATEGY-%E2%80%94Prototipo-UI 

## **2.3 Interfaces implementadas** 

## **2.3.1 Interfaz de autenticación** 

_**Figura 1. Interfaz de inicio de sesión del sistema EDU-STRATEGY.**_ 

Se implementó una interfaz de inicio de sesión desarrollada en React, la cual permite al usuario ingresar su correo institucional y contraseña. 

Esta interfaz se conecta al backend mediante una API REST, validando las credenciales y permitiendo el acceso al sistema. Además, incluye navegación hacia el registro de usuario y el dashboard principal 

## **2.3.2 Interfaz de registro** 

_**Figura 2. Interfaz de registro de usuario.**_ 

El sistema permite el registro de estudiantes mediante un formulario que solicita información como identificación, nombre, correo, carrera, semestre, fecha de ingreso y contraseña. 

Estos datos son enviados al backend, donde se almacenan en la base de datos PostgreSQL, garantizando el cifrado de contraseñas mediante bcrypt. 

## **2.3.3  Dashboard** 

## _**Figura 3. Dashboard principal del sistema.**_ 

Se desarrolló una interfaz principal tipo dashboard que permite visualizar información relevante del estudiante, incluyendo estadísticas académicas, asignaturas registradas y rendimiento general. 

Esta vista incluye elementos como tarjetas informativas, tablas dinámicas, búsqueda en tiempo real y gráficos, facilitando la interpretación de la información. 

## **2.3.4  Implementación del backend** 

_**Figura 4. Ejecución del servidor backend.**_ 

La imagen muestra cómo se ejecuta el servidor backend del sistema EDU-STRATEGY, además de la estructura del proyecto y cómo se consume el endpoint de autenticación. 

Se puede observar la organización del código en carpetas como rutas, controladores, servicios y configuración, lo cual evidencia una arquitectura por capas lo que hace más sencillo mantener el sistema y adaptarlo a nuevas necesidades 

Asimismo, se presenta una solicitud de tipo POST al endpoint /api/autenticacion/login, donde se envían las credenciales del usuario y el sistema responde con un estado 200 OK, generando un token JWT y retornando la información del usuario autenticado. 

Adicionalmente, en la parte inferior se evidencia la ejecución del servidor mediante nodemon, confirmando que el backend se encuentra funcionando correctamente en el entorno local. 

## **2.3.5 Login (backend)** 

**Figura 5. Consumo del endpoint de autenticación.** 

La figura muestra el consumo del endpoint de autenticación del sistema mediante una solicitud HTTP de tipo POST al endpoint /api/autenticacion/login. 

En la solicitud se envían las credenciales del usuario (correo y contraseña) en formato JSON. El servidor valida estos datos contra la base de datos y, en caso de ser correctos, responde con un estado 200 OK, indicando que la autenticación fue exitosa. 

Como resultado, el sistema genera un token de autenticación basado en JSON Web Token (JWT), el cual permite al usuario acceder a los endpoints protegidos. Adicionalmente, se retorna la información básica del usuario autenticado. 

Este proceso garantiza un acceso seguro al sistema, evitando que usuarios no autorizados puedan acceder a la información. 

## **2.3.6  Visualización de perfil (Backend)** 

El sistema permite consultar la información del usuario autenticado mediante un endpoint protegido, el cual retorna datos como nombre, carrera, semestre y correo electrónico. 

El acceso a esta funcionalidad requiere un token JWT válido, garantizando la seguridad de la información. 

_**Figura 6. Consulta del perfil de usuario mediante endpoint protegido.**_ 

## **2.3.7 Gestión de contenido (Actualización de perfil)** 

Se implementó la funcionalidad de actualización de datos del usuario mediante un endpoint de tipo PUT, permitiendo modificar información académica como nombre, carrera y semestre. 

Esta operación representa la gestión de contenido dentro del sistema y refleja los cambios directamente en la base de datos. 

_**Figura 7. Actualización de perfil de usuario mediante endpoint PUT.**_ 

## **2.3.8 Base de datos** 

En el proyecto se definió el uso de **PostgreSQL** como sistema gestor de base de datos, manteniendo coherencia con el requisito no funcional RNF011. Para su implementación, se optó por utilizar la plataforma Supabase, la cual ofrece una instancia de PostgreSQL en la nube de forma gratuita, facilitando el desarrollo sin necesidad de configurar servidores locales. 

Esta decisión fue especialmente útil para el equipo, ya que permitió que todos los integrantes del equipo accedieran a una misma base de datos desde cualquier ubicación, utilizando credenciales compartidas. De esta manera, se evitó la dependencia de configuraciones individuales o del uso de un equipo específico como servidor, mejorando la eficiencia en el desarrollo del proyecto. 

Adicionalmente, Supabase proporciona un panel de administración que incluye un editor SQL integrado, lo cual facilita la ejecución de consultas, la manipulación de datos y la validación de resultados directamente desde el navegador. Esta funcionalidad optimiza los procesos de prueba y seguimiento durante los sprints, sin requerir herramientas externas adicionales. 

Es importante resaltar que esta elección no implica un cambio en la arquitectura definida del sistema, dado que PostgreSQL continúa siendo el motor de base de datos. Supabase actúa únicamente como la infraestructura que soporta su implementación, permitiendo una gestión remota, escalable y accesible. 

En cuanto al diseño, la base de datos se estructura bajo un modelo relacional, donde se organizan las entidades principales del sistema EDU-STRATEGY. Entre ellas se destacan las tablas **credencial** y **estudiante** , las cuales permiten gestionar, respectivamente, la autenticación de los usuarios y el almacenamiento de su información académica. Esta estructura garantiza la integridad referencial, la consistencia de los datos y la escalabilidad del sistema. 

**Estructura de las tablas:** 

## **-Credencial** 

_**Figura 8. Consulta de la tabla credencial en la base de datos PostgreSQL.**_ 

La tabla credencial almacena la información relacionada con la autenticación del usuario. 

Campos principales: 

- id_credencial (clave primaria) 

- email 

- password_hash 

- rol 

- intentos_login 

- bloqueado 

Se destaca el uso del campo password_hash, el cual almacena la contraseña cifrada mediante bcrypt, garantizando la seguridad de las credenciales. 

## **-Tabla Estudiante** 

_**Figura 9. Consulta de la tabla estudiante en la base de datos PostgreSQL.**_ 

La tabla estudiante contiene la información académica del usuario. 

Campos principales: 

- id_estudiante 

- id_credencial 

- identificación 

- nombre_completo 

- carrera 

- semestre_actual 

- fecha_ingreso 

Esta tabla se encuentra relacionada con la tabla credencial mediante la clave foránea id_credencial, permitiendo asociar cada usuario con sus datos académicos. 

## **Relación entre tablas** 

El sistema implementa una relación entre las tablas credencial y estudiante, donde cada registro de estudiante está asociado a una credencial única. 

Esta relación permite separar la lógica de autenticación de la información académica, mejorando la organización de los datos y facilitando la escalabilidad del sistema. 

Además, esta estructura es utilizada en consultas SQL mediante la operación JOIN, permitiendo obtener información completa del usuario en un solo endpoint. 

## **-Estructura de la base de datos en supabase** 

_**Figura 10. Modelo relacional de la base de datos del sistema EDU-STRATEGY en Supabase.**_ 

La figura presenta el modelo relacional de la base de datos del sistema EDU-STRATEGY, diseñado en PostgreSQL mediante la plataforma Supabase. 

En el diagrama se observan las principales tablas del sistema, tales como credencial, estudiante, administrador, asignatura, semestre, tipo_actividad e hito, junto con sus respectivas relaciones. 

Se destaca la relación entre la tabla credencial y estudiante, donde cada estudiante está asociado a una credencial única, permitiendo separar la lógica de autenticación de la información académica. 

Asimismo, se evidencian otras relaciones entre entidades académicas, como asignaturas, semestres y actividades, lo que permite estructurar la información de manera organizada y escalable. 

Este modelo garantiza la integridad referencial mediante el uso de claves primarias y foráneas, permitiendo consultas eficientes y consistentes dentro del sistema. 

## **Seguridad de la información** 

Para garantizar la seguridad de la información, el sistema implementa el cifrado de contraseñas utilizando la librería bcrypt. 

Esto significa que las contraseñas no se almacenan en texto plano, sino como valores cifrados (hash), evitando que puedan ser expuestas en caso de acceso no autorizado a la base de datos. 

Adicionalmente, la autenticación se gestiona mediante tokens JWT, lo que permite proteger el acceso a los datos del sistema. 

2.4. pruebas de usabilidad de los prototipos mínimo 5 usuarios incluir enlace y resultados(métricas) Se realiza encuesta a 9 usuarios, luego de interactuar con el sistema. 

Link de encuesta: https://docs.google.com/spreadsheets/d/1V2QNvwq6YrgFgkb06fnKUfI4EQZHfyVunq7GsVfn-g/edit?gid=1462849921#gid=1462849921 

Las métricas obtenidas: 

## **3. Arquitectura del sistema** 

## **3.1 Nivel 1 (Contexto)** 

_**Figura 11. Diagrama de contexto (C4 Nivel 1) del sistema EDU-STRATEGY**_ . 

Este diagrama nos muestra el sistema de EDU-STRATEGY desde una perspectiva externa, sin entrar en detalles técnicos internos. Representa quiénes interactúan con el sistema y con qué servicios externos se relaciona. 

El Estudiante y el Administrador son los dos actores que acceden a la plataforma a través del navegador web mediante HTTPS. El sistema central, construido sobre React, Node.js y PostgreSQL, se conecta a tres servicios externos: GitHub Actions gestionará el pipeline de integración y despliegue continuo (CI/CD) cada vez que se hace un push al repositorio; Render/Railway aloja el backend de la API REST en producción; y Vercel sirve el frontend React como sitio estático. 

**3.2 Nivel 2 (Contenedores)** 

_**Figura 12. Diagrama de contenedores (C4 Nivel 2) del sistema EDU-STRATEGY.**_ 

Este diagrama nos muestra el sistema de EDU-STRATEGY y sus cuatro contenedores internos, las tecnologías que corren cada uno y cómo se comunican entre sí. 

El Estudiante accede vía HTTPS a la React SPA (Single Page Application), que es el frontend construido con Vite y Chart.js y provee toda la interfaz del dashboard y las operaciones CRUD. 

Este SPA se comunica con la API REST mediante peticiones JSON sobre HTTPS — aquí vive toda la lógica de negocio, las validaciones y el manejo de operaciones. Cuando llega una petición que requiere verificar identidad, la API delega al módulo de Auth JWT, que gestiona los tokens de acceso y las contraseñas. 

Finalmente, la API persiste y consulta todos los datos a través de queries hacia PostgreSQL, la base de datos relacional que almacena las tablas de usuarios, semestres, asignaturas e hitos. 

## **4. Documento ADR** 

Debe justificar decisiones técnicas como: 

## **4.1 ADR-001 — Lenguaje de Programación** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-001**|Lenguaje de programación|Mayo 2026|Aceptado|**JavaScript**|
||||||



## **Contexto** 

EDU-ESTRATEGY es una aplicación web full-stack que requiere desarrollar tanto el frontend (interfaz de usuario) como el backend (API REST). La elección del lenguaje de programación debe satisfacer múltiples criterios: eficiencia en el desarrollo, curva de aprendizaje del equipo, ecosistema disponible, soporte de herramientas modernas y compatibilidad con el entorno de despliegue. 

El equipo de desarrollo está conformado por cinco estudiantes de ingeniería de software con conocimiento previo en tecnologías web. El tiempo disponible para el desarrollo es de tres sprints de cuatro semanas cada uno, lo que limita la posibilidad de adquirir un nuevo lenguaje desde cero. 

## **Decisión** 

Se adopta JavaScript como lenguaje unificado para todo el proyecto, tanto en el frontend como en el backend (Node.js). Esta decisión permite: 

- Compartir estructuras de datos y lógica de validación entre capas sin cambiar de lenguaje 

- Aprovechar el conocimiento previo del equipo, reduciendo el tiempo de adaptación. 

- Unificar el entorno de desarrollo y las herramientas de prueba (Node.js, npm). 

- Utilizar JSON de forma nativa, ya que es el formato de intercambio establecido en los requisitos no funcionales 

## **Consecuencias** 

## **Positivas:** 

- la incorporación futura de TypeScript para mayor robustez tipada. 

## **Negativas / Riesgos:** 

- JavaScript no es tipado estáticamente; pueden surgir errores en tiempo de ejecución si no se implementan validaciones rigurosas. 

## **4.2 ADR-002 — Framework de Frontend** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-002**|Framework de frontend|Mayo 2026|Aceptado|**React + Vite**|
||||||



## **Contexto** 

El frontend de EDU-ESTRATEGY requiere construir una interfaz visual unificada que integre en una sola pantalla el dashboard analítico con gráficos de barras y el módulo operativo de gestión CRUD. La interfaz debe ser reactiva, intuitiva y capaz de actualizar la visualización en tiempo real tras cada operación del usuario 

## **Decisión** 

Se selecciona React como librería principal del frontend, junto con Vite como herramienta de construcción y servidor de desarrollo. Esta combinación ofrece: 

- Componentes funcionales reutilizables para el dashboard, las tablas CRUD y los formularios de gestión académica. 

- Hooks (useState, useEffect) para gestionar el estado reactivo de la interfaz sin necesidad de librerías adicionales. 

- Vite proporciona Hot Module Replacement (HMR) instantáneo, acelerando el ciclo de desarrollo durante los sprints. 

- Compatible de forma nativa con Chart.js 

## **Consecuencias** 

## **Positivas:** 

- Separación clara de responsabilidades mediante componentes: Dashboard, Módulo Operativo, Formularios. 

- Facilidad para actualizar gráficos en tiempo real cuando el usuario registra nuevos hitos o calificaciones. 

## **Negativas / Riesgos:** 

- El Virtual DOM de React puede introducir complejidad innecesaria para operaciones muy simples. 

- Requiere configurar correctamente las rutas y el manejo de estado para la interfaz unificada 

## **4.3 ADR-003 — Framework de Backend** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-003**|Framework de backend|Mayo 2026|Aceptado|**Node.js + Express**|
||||||



## **Contexto** 

El backend de EDU-ESTRATEGY debe exponer una API REST que gestione la lógica de negocio del sistema: autenticación JWT, operaciones CRUD sobre asignaturas, hitos y calificaciones, y cálculo de métricas para el dashboard. El servidor debe responder con los códigos HTTP correctos y soportar consultas parametrizadas para mitigar inyección SQL. 

El requisito RNF017 establece que la solución debe poder ejecutarse en entornos de laboratorio (Windows/Linux) con Node.js, lo que precondiciona la elección del runtime. 

## **Decisión** 

Se adopta Node.js como runtime de backend con Express como framework de aplicación web. Esta elección se justifica por: 

- Cumplimiento directo del RNF017, que establece explícitamente Node.js como entorno de ejecución requerido. 

- Express ofrece una API minimalista y flexible que permite construir los endpoints REST con control granular sobre validaciones, middlewares y manejo de errores. 

- La integración con la librería pg (node-postgres) para PostgreSQL está ampliamente documentada y soporta consultas parametrizadas 

- El mismo lenguaje (JavaScript) en frontend y backend reduce la fragmentación del conocimiento del equipo. 

## **Consecuencias** 

## **Positivas:** 

- Arquitectura de middlewares de Express facilita la implementación del middleware de autenticación JWT de forma transversal a todos los endpoints protegidos 

- El event loop de Node.js maneja eficientemente múltiples solicitudes concurrentes sin bloquear el hilo principal 

## **Negativas / Riesgos:** 

- Express no impone una estructura de carpetas; el equipo debe acordar una arquitectura de capas para garantizar mantenibilidad 

## **4.4 ADR-004 — Tipo de Arquitectura del Sistema** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-**<br>**004**|Tipo de arquitectura|Mayo 2026|Aceptado|**Cliente-Servidor / API REST**|
||||||



## **Contexto** 

EDU-ESTRATEGY requiere una arquitectura que separe claramente la presentación de la lógica de negocio y la persistencia. La solución debe ser accesible desde cualquier navegador, exponer endpoints consumibles por el frontend y permitir escalabilidad futura para integrar servicios académicos externos 

## **Decisión** 

Se adopta una arquitectura cliente-servidor de tipo full-stack organizada en tres capas: 

- Capa de presentación (Frontend React): gestiona la interfaz de usuario, la navegación y la visualización del dashboard 

- Capa de lógica de negocio (Backend Express API REST): procesa solicitudes HTTP, aplica reglas de negocio, gestiona autenticación y expone los endpoints definidos 

- Capa de persistencia (PostgreSQL): almacena y gestiona la integridad relacional de los datos académicos. 

## **Consecuencias** 

## **Positivas:** 

- Desacoplamiento total entre frontend y backend: pueden evolucionar de forma independiente. 

- La API REST puede ser consumida en el futuro por aplicaciones móviles o servicios institucionales sin modificar el backend. 

- Facilita el trabajo paralelo del equipo: desarrolladores de frontend y backend pueden trabajar simultáneamente. 

## **Negativas / Riesgos:** 

- Requiere mayor configuración inicial (CORS, variables de entorno, gestión de tokens) comparado con una arquitectura monolítica. 

## **4.5 ADR-005 — Base de Datos** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-005**|Base de datos|Mayo 2026|Aceptado|**PostgreSQL**|
||||||



## **Contexto** 

EDU-ESTRATEGY gestiona datos relacionales con dependencias entre entidades: Usuario → Semestre → Asignatura → Hito → Tipo de Actividad. Se establece explícitamente la necesidad de una base de datos relacional compatible con el estándar del proyecto. Se exigen consultas 

parametrizadas para mitigar inyección SQL. La integridad referencial es crítica para garantizar que los gráficos del dashboard muestren información correcta y consistente 

## **Decisión** 

Se selecciona PostgreSQL como sistema de gestión de base de datos relacional. Los motivos principales son: 

- Cumplimiento del requerimiento donde se menciona base de datos relacional 

- Soporte robusto de transacciones ACID que garantiza la integridad de los datos cuando el usuario realiza operaciones CRUD concurrentes. 

- Amplia compatibilidad con servicios de despliegue en la nube como Render, Railway y Supabase 

## **Consecuencias** 

## **Positivas:** 

- Las relaciones entre entidades (Usuario, Semestre, Asignatura, Hito) se modelan con claves foráneas, garantizando consistencia en los datos que alimentan el dashboard. 

- PostgreSQL soporta índices avanzados que optimizarán las consultas de agrupación por asignatura y semestre para el dashboard analítico. 

## **Negativas / Riesgos:** 

- Requiere configuración de servidor (local o en la nube) y gestión de credenciales de conexión 

- El esquema relacional es menos flexible ante cambios de estructura que una base documental 

## **4.6 ADR-008 — Control de Versiones y CI/CD** 

||||||
|---|---|---|---|---|
|**ADR-ID**|**Título**|**Fecha**|**Estado**|**Decisión**|
||||||
||||||
|**ADR-**<br>**008**|Control de versiones y<br>CI/CD|Mayo<br>2026|Aceptado|**Git + GitHub + GitHub**<br>**Actions**|
||||||



## **Contexto** 

El proyecto cuenta con cinco desarrolladores trabajando de forma paralela en repositorios separados de frontend y backend. Se establece que cada proyecto debe estar en un repositorio independiente en GitHub con permisos específicos por rol (clonar, pull request, code review) y con GitHub Actions configurado para CI/CD 

## **Decisión** 

Se adopta Git como sistema de control de versiones distribuido, GitHub como plataforma de repositorios remotos y GitHub Actions como motor de CI/CD. Esta combinación permite: 

- Repositorios separados para frontend y backend con políticas de permisos diferenciadas por rol (Product Owner, Scrum Master, desarrolladores) 

- Flujo de trabajo basado en feature branches, pull requests y code review antes de hacer merge a la rama principal 

- Integración nativa con las herramientas de gestión de proyecto mencionadas en la sección 5.4 (Jira, Linear) 

## **Consecuencias** 

## **Positivas:** 

- Trazabilidad completa de cambios: cada commit, PR y despliegue queda registrado en GitHub. 

- GitHub Actions permite automatizar pruebas de regresión antes de cada merge, reduciendo errores en integración. 

- El historial de commits sirve como bitácora técnica del proyecto para revisiones académicas. 

## **Negativas / Riesgos:** 

- Requiere que todos los integrantes adopten una disciplina de commits semánticos y nomenclatura de ramas consistente 

## **5. Repositorio del proyecto** 

El proyecto se encuentra alojado en GitHub, en él se han desarrollado diferentes ramas para trabajar en el proyecto, La rama _main_ ha sido destinada al código productivo, mientras que el 

desarrollo se gestiona en la rama _develop_ , cada nueva funcionalidad o feature se desarrolla en una rama Feat. 

Cada integración al proyecto se realiza por medio de Pull Request o Solicitudes de integración a las cuales se les hace su respectivo Code Review ya sea por medio de la propia IA de GitHub o por la revisión de algún compañero. 

- https://github.com/DavidMerchan93/edu estrategy 

## _**6.1 Página principal de GitHub con su ramas principales**_ 

_**Figura 13. Estructura de ramas del repositorio en GitHub.**_ 

En la imagen se observa la estructura de ramas del repositorio del proyecto, donde se evidencia el uso de una rama principal ( **main** ) y varias ramas de desarrollo como **develop** y ramas específicas de funcionalidades ( **feature/dashboard** , **feature/eslint_prettier** ). 

Este enfoque permite trabajar de forma organizada, ya que cada integrante desarrolla nuevas funcionalidades en ramas independientes sin afectar la estabilidad del sistema. Posteriormente, estos cambios son integrados mediante Pull Requests, garantizando un flujo de trabajo colaborativo y controlado. 

_**6.2 Pull request para la integración de features o correcciones**_ 

_**Figura 14. Gestión de Pull Requests en el repositorio del proyecto en GitHub.**_ 

En la imagen se evidencian los Pull Requests del repositorio del proyecto, donde se gestionan las integraciones de nuevas funcionalidades. Cada Pull Request corresponde a una mejora específica, como la integración de herramientas de calidad (ESLint y Prettier) y la creación del dashboard. 

Este mecanismo permite que los cambios sean revisados antes de ser incorporados al sistema principal, garantizando un desarrollo organizado, controlado y colaborativo entre los miembros del equipo. 

## _**6.3 Integración de cambios mediante Pull Request en el repositorio**_ 

## _**Figura 15. Detalle de Pull Request para la integración de cambios en el repositorio.**_ 

El Pull Request realizado tiene como objetivo integrar mejoras en la documentación del proyecto, específicamente en el archivo README, evidenciando el uso de un flujo de trabajo colaborativo. 

Se utilizó una rama independiente ( **feature/login-backend-v3** ) para realizar los cambios, evitando realizar cambios directos sobre la rama principal ( **main** ). Esto permite un mejor control de versiones, facilita la revisión de cambios y mantiene la estabilidad del proyecto. 

## **5.4 Configuración ESLint + Prettier** 

## 5.4.1. Paquetes en frontend/ como devDependencies: 

prettier:  el formateador de código 

eslint-config-prettier:  desactivación reglas de ESLint que chocan con Prettier eslint-plugin-prettier:  hace que Prettier corra como una regla de ESLint 

## 5.4.2. Archivos de configuración dentro de frontend/: 

.eslintrc.json: reglas de ESLint extendiendo react-app + Prettier 

.prettierrc:  estilo de formato (comillas simples, punto y coma, ancho 80) 

.prettierignore:  excluye node_modules, build, public 

## 5.4.3. Scripts al package.json: 

- npm run lint para detectar errores 

- npm run lint:fix corrige automáticamente los errores 

- npm run format que formatea todos los archivos .js/.jsx/.css 

- npm run format:check que solo verifica (sin modificar, para CI) 

5.4.4. GitHub Actions workflow en .github/workflows/lint.yml que se ejecuta automáticamente en cada push o Pull Request hacia main, corriendo ESLint y Prettier. Si falla, el PR queda bloqueado. 

_**Figura 16. Integración de ESLint y Prettier en el flujo de desarrollo del proyecto.**_ 

## **EDU-STRATEGY — Retrospectiva Sprint 1** 

El equipo logró una comunicación fluida y un proceso de desarrollo ágil que permitió cumplir los objetivos del sprint. Se destacó la integración del backend, el control de versiones con GitHub y el trabajo coordinado en paralelo. Como principales dificultades se identificaron retrasos en entregas, problemas técnicos con la base de datos y falta de agilidad en algunas decisiones. Para el siguiente sprint el equipo se compromete a mejorar la planificación, fortalecer el flujo de Git y establecer tiempos claros de entrega. Los accionables concretos incluyen dividir tareas en tickets, trabajar en ramas separadas y mejorar los canales de comunicación. 

Link: https://miro.com/app/liveembed/uXjVHYgHMXI=/?embedMode=view_only_without_ui&moveToViewport=2680%2C-993%2C5300%2C2536&embedId=744767320773 

## **Referencias:** 

- IEBS Business School. (s.f.). _Metodologías ágiles: ¿Qué son y cuáles son más utilizadas?_ IEBS Biztech School. https://www.iebschool.com/hub/que-son-metodologiasagiles-agile-scrum/ 

- IBM. (s.f.). _¿Qué es la arquitectura de tres niveles?_ IBM Think. https://www.ibm.com/es-es/think/topics/three-tier-architecture 

- Blancarte, O. (s.f.). _Arquitectura en capas_ . Reactive Programming. - 

- https://reactiveprogramming.io/blog/es/estilos arquitectonicos/capas 

- Visual Paradigm. (s.f.). _What is use case diagram?_ Visual Paradigm Guide. https://www.visual-paradigm.com/guide/uml-unified-modeling-language/what-is-usecase-diagram/ 

- Fielding, R. T. (2000). _Architectural styles and the design of network-based software architectures_ (Doctoral dissertation, University of California, Irvine). ~ 

- https://www.ics.uci.edu/ fielding/pubs/dissertation/top.htm 

- Jones, M., Bradley, J., & Sakimura, N. (2015). _JSON Web Token (JWT)_ (RFC 7519). Internet Engineering Task Force. https://datatracker.ietf.org/doc/html/rfc7519 

- PostgreSQL Global Development Group. (s.f.). _PostgreSQL documentation_ . 

https://www.postgresql.org/docs/ 

