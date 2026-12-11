# Recordatorio de pagos

App para el celu (se instala desde el navegador) para recordar pagos en tres pestañas: **Casa**, **Edificio** (pagar la luz de los inquilinos y pasarle el comprobante a papá) y **Para papá** (pasarle los PDF del colegio y las expensas, o anotar si se venció y lo pagaste vos).

Sin configurar nada, los datos y los PDFs quedan guardados en el celu. Si se conecta Firebase (opcional), se guardan en Firebase (Firestore, plan gratis Spark), con reglas para que cada cuenta vea solo lo suyo. Los PDFs se guardan en partes dentro de Firestore, así no hace falta el plan pago de Storage (máximo 8 MB por archivo). Este repositorio no tiene datos personales.

## Puesta en marcha

1. Crear un proyecto en la consola de Firebase y agregarle una **app web**.
2. **Authentication > Sign-in method**: activar **Correo electrónico/contraseña**.
3. **Firestore Database**: crear la base (modo producción) y en **Reglas** pegar `firestore.rules`.
4. **Authentication > Settings > Authorized domains**: agregar `naye143.github.io`.
5. Copiar la configuración de la app web en `config.js`.
6. Publicar con GitHub Pages (rama `main`, carpeta raíz).

`vendor/` tiene el SDK de Firebase 12.19.0 (licencia Apache-2.0).
