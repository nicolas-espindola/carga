# Carga · registro de gym (PWA)

App web progresiva para registrar entrenamientos de gimnasio: series, repeticiones y kilos por ejercicio, con rutinas por etapas y seguimiento de la semana en curso. Funciona **offline**, se instala en el celular como una app y, de forma opcional, **sincroniza entre dispositivos con Supabase**.

<p>
<img src="docs/inicio.png" width="45%"> <img src="docs/entrenamiento.png" width="45%">
</p>

**Stack:** HTML + CSS + JavaScript (sin frameworks, un solo archivo) · Service Worker · localStorage · Supabase (Auth + PostgreSQL con Row Level Security)

## Funcionalidades
- **Rutinas por etapas** (por ejemplo, semanas 1–4 y 5–8). La app calcula en qué semana y etapa estás y qué día te toca.
- **Carga de rutinas en texto libre:** pegás tu rutina ("Press de pecho 3×12", "Plancha 3×30 seg") y la app la interpreta.
- **Registro de series** con repeticiones y kilos, historial y progreso por ejercicio.
- **Offline first:** los datos viven en el dispositivo y se sincronizan cuando hay conexión ("última modificación gana").
- **Copia de seguridad** exportable e importable en JSON.
- **Multiusuario seguro:** con Supabase, cada usuario ve solo sus datos gracias a políticas de Row Level Security.

## Cómo usarla
### Modo local (sin configuración)
Abrí `index.html` desde cualquier servidor estático (por ejemplo `python -m http.server`) o publicá la carpeta en Netlify. Sin `config.js`, la app funciona 100% en el dispositivo.

### Con sincronización (Supabase)
1. Creá un proyecto en [Supabase](https://supabase.com) y corré `schema.sql` en el SQL Editor (crea las tablas, las políticas RLS y la vista `gym_progreso`).
2. Copiá `config.example.js` como `config.js` y completá la URL y la *anon key* del proyecto. `config.js` está en `.gitignore`.
3. Al abrir la app, creá una cuenta con email y contraseña.

La vista `gym_progreso` permite consultar desde SQL el peso máximo y el volumen por ejercicio y fecha.

## Estructura
```
index.html             la app completa (UI, lógica, sincronización)
sw.js                  service worker: cachea la app para uso offline
manifest.webmanifest   metadata para instalarla como app
schema.sql             tablas, políticas RLS y vista de progreso en Supabase
config.example.js      plantilla de configuración de Supabase
```
