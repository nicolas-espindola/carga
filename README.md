# Carga · registro de gym (PWA)

App de un solo archivo como Rastro: funciona offline, se instala en el celu y opcionalmente sincroniza con Supabase.

## Deploy en Netlify
1. Subí esta carpeta (index.html, manifest.webmanifest, sw.js, icon.svg) a Netlify (drag & drop o repo).
2. Abrila en el celu → "Agregar a pantalla de inicio".

## Sincronización
La URL y la anon key del proyecto Supabase "carga" ya vienen cargadas en index.html (tablas ya creadas con `schema.sql`).
Al abrir la app pide ingresar o crear cuenta (email + contraseña). Después se elige una rutina de la lista o se escribe/pega una propia.

Los datos viven primero en el teléfono (localStorage) y se suben/bajan con "última modificación gana".
La vista `gym_progreso` te deja consultar el kg máximo y volumen por ejercicio y fecha directo en SQL.
