# Alcance de seguridad y configuración

La separación de Firebase permite usar una instancia propia. Las claves de
cliente de Firebase identifican una aplicación; no equivalen a una clave
privada, cuenta de servicio ni contraseña administrativa. Las restricciones de
API, Firebase Security Rules, Authentication y App Check deben proteger el
proyecto y sus datos. Retirar la configuración de Git no demuestra que una base
de datos esté protegida.

## Reglas y límites que requieren revisión del propietario

Este repositorio no contiene reglas de Firestore, Storage ni Realtime Database,
ni una configuración de despliegue que permita verificar las reglas existentes.
La auditoría local no consultó Firebase, no probó credenciales ni desplegó reglas.
Antes de usar datos reales, versiona y prueba reglas apropiadas para tu instancia.

Hay límites preexistentes en el cliente que no se resuelven ocultando opciones:

- El inicio de sesión consulta el correo asociado al RUT antes de autenticar.
  Revisa ese flujo en un backend confiable para evitar exponer datos de
  trabajadores mediante lecturas públicas. No abras la colección completa como
  solución a un error de permisos.
- Los roles y controles de interfaz no sustituyen la autorización del servidor.
  Las reglas deben impedir que un usuario se asigne privilegios o altere roles,
  sueldos, perfiles ajenos, auditorías y bloqueos sin autorización.
- El bloqueo por intentos fallidos escrito desde el cliente no garantiza por sí
  mismo una limitación de intentos resistente a manipulación. Revisa controles
  del proveedor y de un backend confiable.
- El registro de usuarios mediante una aplicación Firebase secundaria conserva
  la sesión del operador, pero no concede privilegios administrativos. Su
  autorización y el control de creación de cuentas deben revisarse en servidor.

Configura restricciones de API y aplicación, dominios autorizados y, cuando
corresponda, App Check. Prueba accesos permitidos y denegados con usuarios de
distintos roles en un entorno propio. Las pruebas locales de configuración no
certifican reglas ni permisos de la instancia desplegada.

## Historial y exposición anterior

La limpieza retira la configuración de la instancia original y la contraseña
fija del prototipo de las ramas reescritas, preservando commits, autores y merges.
Si esa contraseña se reutilizó en cualquier servicio o cuenta, cámbiala allí.
No se comprobó su vigencia y ninguna credencial encontrada se utilizó.

Después de publicar una reescritura, los colaboradores deben clonar de nuevo o
sanear sus copias sin volver a fusionar ni publicar el historial anterior.
GitHub puede conservar referencias internas de PR y commits accesibles por SHA;
su purga requiere las medidas que permita GitHub y, si procede, su soporte.
No vuelvas a publicar configuraciones locales, volcados de datos ni documentos
con credenciales o datos personales de usuarios reales.

Las identidades de los autores en Git, los hashes de dependencias y los
identificadores de herramientas no son contraseñas y se conservan.

Documentación: https://firebase.google.com/docs/projects/api-keys
