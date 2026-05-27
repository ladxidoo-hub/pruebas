# Voidwatch POS Tracker

Aplicacion web local para rastrear POS, citadels, estructuras vulnerables y timers.

## Desarrollo

```bash
npm install
npm run dev
```

## Build local sin backend

```bash
npm run build
```

El build genera `dist/index.html` como archivo autocontenido. Puede abrirse localmente en el navegador o subirse a cualquier servidor estatico.

## Datos

- Persistencia principal: Supabase, si `VITE_SUPABASE_URL` y `VITE_SUPABASE_ANON_KEY` estan configuradas
- Caché temporal: `localStorage`
- Exportacion: JSON con estructuras, timers, configuracion, idioma, version y fecha
- Importacion: valida formato y pide confirmacion antes de reemplazar datos
- Impuestos: registro mensual local con deudores, pagos, fechas y progreso recaudado

## Supabase

1. Crea un proyecto en Supabase.
2. Ejecuta `supabase-setup.sql` en el SQL Editor.
3. Configura estas variables en Vercel:

```bash
VITE_SUPABASE_URL=
VITE_SUPABASE_ANON_KEY=
```

La version actual usa un estado compartido simple en `app_state` con `id = "global"`.
El SQL deja RLS activo con politicas basicas para ese registro global y el codigo esta separado para agregar login o grupos despues.
