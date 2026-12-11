# Recordatorio de pagos

App para el celu (se instala desde el navegador) para recordar pagos en tres pestañas: **Casa**, **Edificio** (pagar la luz de los inquilinos y pasarle el comprobante a papá) y **Para papá** (pasarle los PDF del colegio y las expensas, o anotar si se venció y lo pagaste vos).

Los datos y los PDFs se guardan en Supabase, con reglas para que cada cuenta vea solo lo suyo. Este repositorio no tiene datos personales.

## Puesta en marcha

1. Crear un proyecto gratis en Supabase.
2. En **SQL Editor**, pegar y correr `supabase-setup.sql`.
3. Copiar la **Project URL** y la clave pública (**anon / publishable**) en `config.js`.
4. En **Authentication > URL Configuration**, poner la dirección de la app como *Site URL*.
5. Publicar con GitHub Pages (rama `main`, carpeta raíz).

`vendor/supabase.js` es supabase-js 2.119.2 (licencia MIT, ver `vendor/supabase-LICENSE.txt`).
