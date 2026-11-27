# Sistema de Gestión de Imprenta

> **Configura tu propio Firebase antes de ejecutar.** Consulta [Android y web](docs/FIREBASE_SETUP.md) y [los límites de seguridad](docs/SECURITY.md). No se incluye una instancia compartida.


Aplicación desarrollada en **Flutter** para la gestión integral de las operaciones de una imprenta. El sistema permite administrar trabajadores, órdenes de trabajo, inventario, asistencia y notificaciones, incorporando autenticación, control de acceso por roles y auditoría de acciones.

## Descripción general

El sistema está orientado a facilitar la gestión de las principales operaciones de una imprenta mediante una aplicación centralizada.

### Funcionalidades principales

* Autenticación de usuarios.
* Control de acceso basado en roles (RBAC).
* Gestión de trabajadores y perfiles.
* Gestión de órdenes de trabajo.
* Administración de insumos e inventario.
* Gestión de bodega y proveedores.
* Registro de asistencia.
* Sistema de notificaciones internas.
* Auditoría de acciones.
* Bloqueo automático ante múltiples intentos de acceso fallidos.

---

## Tecnologías utilizadas

| Tecnología                  | Uso                                         |
| --------------------------- | ------------------------------------------- |
| **Flutter**                 | Desarrollo de la aplicación multiplataforma |
| **Dart**                    | Lenguaje de programación                    |
| **Firebase Authentication** | Autenticación de usuarios                   |
| **Cloud Firestore**         | Almacenamiento y sincronización de datos    |
| **Provider**                | Gestión de estado                           |
| **Shared Preferences**      | Persistencia de preferencias locales        |

### Dependencias principales

| Librería             |  Versión | Propósito                           |
| -------------------- | -------: | ----------------------------------- |
| `firebase_core`      |   ^4.9.0 | Inicialización de Firebase          |
| `firebase_auth`      |   ^6.5.1 | Autenticación y gestión de usuarios |
| `cloud_firestore`    |   ^6.4.1 | Base de datos NoSQL                 |
| `provider`           | ^6.1.5+1 | Gestión de estado                   |
| `cupertino_icons`    |   ^1.0.8 | Iconografía                         |
| `intl`               |  ^0.20.2 | Formateo e internacionalización     |
| `shared_preferences` |   ^2.5.5 | Almacenamiento local                |
| `rut_validator`      |    Local | Validación de RUT                   |

### Dependencias de desarrollo

| Librería        | Versión | Propósito                   |
| --------------- | ------: | --------------------------- |
| `flutter_test`  |     SDK | Pruebas automatizadas       |
| `flutter_lints` |  ^6.0.0 | Análisis estático de código |

---

## Requisitos

Para ejecutar el proyecto se requiere:

* Flutter SDK compatible con Dart 3.11.1.
* Dart SDK 3.11.1 o superior.
* Android API 21 o superior para ejecución en Android.
* Navegador compatible para ejecución web.
* Conexión a Internet para utilizar los servicios de Firebase.

---

## Instalación

### 1. Clonar el repositorio

```bash
git clone https://github.com/Mikrr0/Imprenta.git
cd Imprenta
```

### 2. Instalar las dependencias

```bash
flutter pub get
```

### 3. Configurar una instancia propia de Firebase

Sigue [la guía de configuración](docs/FIREBASE_SETUP.md). Android requiere tu
`android/app/google-services.json` local; web requiere completar
`config/firebase.local.json` a partir del ejemplo versionado.

### 4. Ejecutar la aplicación

```bash
flutter run -d chrome --dart-define-from-file=config/firebase.local.json
# Android, con el archivo local de tu proyecto:
flutter run -d <ID_DEL_DISPOSITIVO_ANDROID>
```

---

## Firebase

El sistema utiliza Firebase como backend principal.

### Servicios utilizados

#### Firebase Authentication

Se utiliza para:

* Autenticación de usuarios.
* Gestión de sesiones.
* Recuperación de contraseñas.
* Control de acceso a la aplicación.

#### Cloud Firestore

Se utiliza para almacenar y sincronizar la información del sistema.

### Colecciones principales

| Colección                 | Descripción                                  |
| ------------------------- | -------------------------------------------- |
| `users`                   | Información asociada a usuarios autenticados |
| `trabajadores`            | Datos y perfiles de trabajadores             |
| `ordenes_trabajo`         | Órdenes de producción                        |
| `insumos`                 | Catálogo de insumos y materiales             |
| `movimiento_bodega`       | Movimientos de entrada y salida              |
| `proveedores`             | Información de proveedores                   |
| `asistencia`              | Registros de asistencia                      |
| `notificaciones_internas` | Notificaciones del sistema                   |
| `bloqueos_seguridad`      | Control de bloqueos por intentos fallidos    |
| `auditorias`              | Registro de acciones relevantes              |

Las reglas desplegadas de Firestore no están versionadas en este repositorio. Deben configurarse y verificarse en tu propia instancia; consulta [el alcance de seguridad](docs/SECURITY.md).

---

## Arquitectura del proyecto

El proyecto utiliza una organización modular, separando la lógica común de las funcionalidades específicas de cada módulo.

```text
lib/
├── main.dart
│
├── core/
│   ├── constants/
│   ├── services/
│   ├── models/
│   ├── theme/
│   ├── validators/
│   ├── guards/
│   └── injection.dart
│
├── features/
│   ├── auth/
│   │   ├── presentation/
│   │   ├── domain/
│   │   └── data/
│   │
│   ├── orden_trabajo/
│   │   ├── presentation/
│   │   ├── domain/
│   │   └── data/
│   │
│   ├── insumos/
│   │   ├── presentation/
│   │   ├── domain/
│   │   └── data/
│   │
│   ├── bodega/
│   │   ├── presentation/
│   │   ├── domain/
│   │   └── data/
│   │
│   └── notificaciones/
│       ├── presentation/
│       ├── domain/
│       └── data/
│
├── assets/
│   └── images/
│
└── rut_validator/
```

### Organización por capas

Cada módulo utiliza una separación entre:

* **Presentation:** interfaces, páginas y ViewModels.
* **Domain:** entidades, casos de uso y contratos de repositorios.
* **Data:** fuentes de datos y repositorios.

La carpeta `core` contiene componentes compartidos entre los distintos módulos de la aplicación.

---

# Funcionalidades

## 1. Autenticación

El sistema incorpora un módulo de autenticación para controlar el acceso de los usuarios.

Características:

* Inicio de sesión mediante RUT y contraseña.
* Validación de credenciales.
* Control de intentos fallidos.
* Bloqueo temporal después de múltiples intentos incorrectos.
* Recuperación de contraseña.
* Gestión de sesión.
* Control de acceso según rol.

El sistema contempla un máximo de **5 intentos fallidos**, seguido de un bloqueo temporal de **15 minutos**.

---

## 2. Gestión de trabajadores

Permite administrar la información del personal de la empresa.

Características:

* Creación de trabajadores.
* Edición de información.
* Visualización de perfiles.
* Asignación de cargos.
* Asignación de roles.
* Validación de combinaciones entre cargos y roles.
* Registro de modificaciones mediante auditoría.

---

## 3. Órdenes de trabajo

Permite gestionar las órdenes asociadas a los procesos de producción.

Características:

* Creación de órdenes.
* Edición de órdenes.
* Visualización y seguimiento.
* Asignación de trabajadores.
* Control de estados.
* Actualización de información en tiempo real.

### Estados principales

```text
Pendiente
En Progreso
Completado
```

---

## 4. Gestión de inventario

El sistema permite administrar los insumos utilizados por la imprenta.

Incluye:

* Catálogo de insumos.
* Registro de existencias.
* Entradas de inventario.
* Salidas de inventario.
* Gestión de bodega.
* Gestión de proveedores.
* Historial de movimientos.
* Auditoría de operaciones.

---

## 5. Asistencia

El módulo de asistencia permite registrar la jornada laboral de los trabajadores.

Características:

* Marcaje de entrada.
* Marcaje de salida.
* Consulta del historial.
* Control de tiempo entre marcajes.
* Almacenamiento de registros en Firestore.

---

## 6. Notificaciones

El sistema cuenta con un mecanismo de notificaciones internas.

Permite:

* Generar notificaciones.
* Consultar notificaciones.
* Mostrar cantidad de notificaciones pendientes.
* Mantener un historial.
* Filtrar notificaciones según el rol del usuario.

---

# Seguridad

La aplicación incorpora diferentes mecanismos para proteger el acceso y controlar las operaciones realizadas por los usuarios.

### Control de acceso

Se utiliza un modelo de **RBAC (Role-Based Access Control)** para determinar las funcionalidades disponibles para cada usuario.

### Protección de autenticación

* Control de intentos fallidos.
* Bloqueo temporal.
* Gestión de sesiones.
* Recuperación de contraseña.

### Auditoría

Las acciones relevantes del sistema pueden registrarse mediante el módulo de auditoría, permitiendo mantener un historial de operaciones.

### Validación de permisos

La interfaz contiene controles de permisos. La autorización efectiva debe garantizarse mediante reglas o un backend confiable; no pudo verificarse desde este repositorio.

---

# Roles del sistema

El sistema contempla tres roles principales:

| Rol               | Descripción                  | Principales permisos                                                 |
| ----------------- | ---------------------------- | -------------------------------------------------------------------- |
| **Operario**      | Personal operativo           | Consultar tareas asignadas y registrar asistencia                    |
| **Jefe**          | Supervisión de áreas         | Gestionar órdenes y supervisar operaciones                           |
| **Administrador** | Gestión completa del sistema | Administrar usuarios, inventario, órdenes, auditoría y configuración |

### Cargos

Los cargos disponibles se relacionan con los roles correspondientes.

```text
Operario
├── Operario de Impresión
└── Operario de Corte

Jefe
├── Jefe de Taller
└── Encargado de Bodega

Administrador
├── Administrador
└── Gerente
```

---

# Compilación

## Android

Para generar una versión de producción:

```bash
flutter build apk --release
```

El archivo generado se encontrará en:

```text
build/app/outputs/flutter-apk/app-release.apk
```

## Web

Para generar la versión web:

```bash
flutter build web --release --dart-define-from-file=config/firebase.local.json --base-href "./"
```

Los archivos generados estarán disponibles en:

```text
build/web/
```

---

# Estructura de servicios principales

Dentro de `core/services/` se encuentran servicios compartidos por diferentes módulos:

| Servicio                     | Función                                   |
| ---------------------------- | ----------------------------------------- |
| `security_service.dart`      | Gestión de seguridad y bloqueos           |
| `audit_service.dart`         | Registro de auditoría                     |
| `notificacion_service.dart`  | Gestión de notificaciones                 |
| `logging_service.dart`       | Registro de eventos y logs                |
| `orden_trabajo_service.dart` | Lógica relacionada con órdenes de trabajo |

---

# Validación de RUT

El sistema incorpora un validador de RUT mediante un paquete local ubicado en:

```text
lib/rut_validator/
```

Este componente permite validar el formato y dígito verificador de los RUT utilizados por el sistema.

---

# Credenciales de prueba

Las credenciales de prueba deben ser proporcionadas por el administrador o responsable del proyecto.

Se contemplan usuarios correspondientes a:

* Operario de Impresión.
* Jefe de Taller.
* Administrador.

**No se almacenan contraseñas ni credenciales administrativas directamente en este repositorio.**

---

# Estado del proyecto

Proyecto desarrollado como sistema de gestión empresarial para una imprenta, utilizando Flutter y Firebase como tecnologías principales.

El sistema contempla módulos de:

* Autenticación.
* Gestión de trabajadores.
* Órdenes de trabajo.
* Inventario.
* Bodega.
* Proveedores.
* Asistencia.
* Notificaciones.
* Seguridad.
* Auditoría.

---

# Licencia

Proyecto desarrollado con fines académicos.

El uso, modificación o distribución del código queda sujeto a las condiciones establecidas por los responsables del proyecto.
