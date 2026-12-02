# Studium — Plataforma de Búsqueda y Repositorios Académicos

## 📋 ¿Qué es?

**Studium** es una plataforma web interactiva diseñada para facilitar la búsqueda de información académica confiable y la organización de recursos de estudio para alumnos y profesores universitarios (con alcance inicial en **CUAltos**).

El sistema resuelve la dificultad para encontrar fuentes académicas verificadas mediante un buscador especializado con caché de baja latencia ($P99 \le 500\text{ ms}$), comunidades temáticas, publicaciones y repositorios personales públicos o privados.

---

## 🏗️ Arquitectura y Stack Tecnológico

El proyecto sigue una **Arquitectura Cliente-Servidor Web en Capas** respaldada por el **Patrón de Repositorio**, desplegada como un **monolito modular** en la nube más un frontend independiente (SPA):

- **Frontend (SPA):** React + Tailwind CSS (Diseño responsivo Mobile-First).
- **Backend (Monolito Modular / API REST):** Python + JWT.
- **Base de Datos:** PostgreSQL (con soporte _Full-Text Search_ y modelo normalizado en 3FN).
- **Caché:** Redis (almacenamiento temporal de resultados de búsqueda).
- **Autenticación:** Google OAuth 2.0 / OpenID Connect (dominio institucional).
- **Infraestructura y Almacenamiento:** AWS (EC2/Serverless, AWS S3, AWS Backup, CloudTrail, CloudWatch) + NGINX como _reverse proxy_ (TLS 1.3).

---

## 📂 Estructura del Repositorio

```text
├── docs/              # Documentación formal del proyecto (ERS, DDS IEEE 1016 v1.0, actas)
├── uml/               # Diagramas arquitectónicos y de diseño (Clases, Componentes C4, Despliegue, E/R)
├── sql/               # Scripts de base de datos relacional (schema_v1.0.sql)
├── figma-links/       # Enlaces al prototipo navegable UI/UX y guía de estilos
└── README.md          # Guía general de arquitectura, estructura y puesta en marcha
```
