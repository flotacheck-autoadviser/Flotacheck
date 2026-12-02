# FlotaCheck
*Tu auto siempre a punto.* Gestión de mantenimiento vehicular y flotas, sin servidor propio: archivos estáticos para GitHub Pages.

## Qué incluye
- Registro del vehículo: placa, modelo, fecha del último mantenimiento y kilometraje (conductor y su correo, opcionales).
- Próximo mantenimiento calculado por fecha y kilometraje (por defecto 5.000 km o 6 meses; se edita en Preventivo).
- Preventivo, reparaciones, repuestos con vida útil, proveedores, historial y reportes en CSV (Excel) y PDF.
- Avisos a conductores dentro de la página, sin WhatsApp. PWA instalable.

## 1. Publicar en GitHub Pages
1. Sube todos los archivos a la raíz de un repositorio.
2. **Settings > Pages**: *Deploy from a branch*, rama `main`, carpeta `/ (root)`.
3. Abre `https://TU-USUARIO.github.io/NOMBRE-DEL-REPO/`. Sin más pasos funciona en **modo local** (sin login).

## 2. Activar login y avisos entre dispositivos (Supabase)
1. Crea un proyecto gratis en supabase.com.
2. **SQL Editor**: pega y ejecuta `supabase/schema.sql`.
3. **Project Settings > API**: copia *Project URL* y *anon key* en `config.js`, y sube el cambio.
4. **Authentication > URL Configuration**: pon tu dirección de GitHub Pages como *Site URL*. Si no quieres confirmar correos, desactiva *Confirm email* en Providers > Email.
5. Cada persona crea su cuenta con correo y contraseña. Los datos de la flota quedan ligados a esa cuenta.
6. Para que un conductor reciba avisos, escribe su correo en el vehículo; el conductor crea su cuenta con ese mismo correo y ve sus avisos en **Mis avisos**.

## Límites actuales
- Una cuenta = una flota (no hay equipos con varios usuarios editando a la vez; gana el último guardado).
- Las notificaciones del navegador funcionan con la página abierta; los avisos se revisan cada 30 s. Notificaciones push con la app cerrada requieren un servicio adicional.
