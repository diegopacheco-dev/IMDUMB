# IMDUMB

Aplicación iOS de películas desarrollada con UIKit utilizando arquitectura MVP, navegación modular mediante Routers, Firebase Remote Config y principios de Clean Architecture.

---

# Demo

<p align="center">
  <img
    src="screenshots/demo.gif"
    width="300"
  />
</p>

---

# Funcionalidades

- Splash screen con carga de Firebase Remote Config
- Listado de categorías de películas
- Películas por categoría
- Pantalla de detalle de película
- Nested CollectionView + TableView
- Estados de carga (loading states)
- Caché de imágenes con SDWebImage
- Feature flags usando Firebase Remote Config
- Configuración de ambientes mediante xcconfig
- Navegación modular usando Routers
- Caché local en memoria para películas
- Soporte para Dark Mode
- Consumo asíncrono utilizando Swift Concurrency

---

# Capturas

## Home Screen

<p align="center">
  <strong>Light Mode</strong>
</p>

<p align="center">
  <img
      src="screenshots/HomeApp.png"
      width="280"
  />
</p>

<br>

<p align="center">
  <strong>Dark Mode</strong>
</p>

<p align="center">
  <img
      src="screenshots/HomeAppDarkMode.png"
      width="280"
  />
</p>

---

## Detail Screen

<p align="center">
  <img
      src="screenshots/Detail.png"
      width="280"
  />
</p>

---

## Feature Flag - Ratings Enabled

<p align="center">
  <strong>Dark Mode</strong>
</p>

<p align="center">
  <img
      src="screenshots/HomeAppDarkMode.png"
      width="280"
  />
</p>

---

## Feature Flag - Ratings Disabled

<p align="center">
  <strong>Dark Mode</strong>
</p>

<p align="center">
  <img
      src="screenshots/RatingsDisabledDarkMode.png"
      width="280"
  />
</p>

---

## Arquitectura del proyecto

<p align="center">
  <img
      src="screenshots/architecture.png"
      width="700"
  />
</p>

---

# Tech Stack

| Tecnología | Versión |
|---|---|
| Swift | 5+ |
| UIKit | Native |
| Xcode | 16+ |
| Firebase Remote Config | Latest |
| SDWebImage | Latest |
| Alamofire | Latest |

---

# Arquitectura

El proyecto sigue:

- MVP Architecture
- Clean Architecture
- Modular Routers
- Dependency Injection

Capas principales:

```text
Presentation
Domain
Data
Core
```

---

# Instalación

## Clonar repositorio

```bash
git clone https://github.com/diegopacheco-dev/IMDUMB.git
```

---

# Abrir proyecto

```text
Abrir IMDUMB.xcodeproj
```

---

# Requisitos

- Xcode 16+
- iOS 16+
- Swift 5+

---

# Configuración Firebase

Agregar el archivo:

```text
GoogleService-Info.plist
```

en la raíz del proyecto y habilitar el target membership.

---

# Ejecutar proyecto

```text
Build and Run
```

---

# API

La aplicación utiliza la API de TMDB.

Endpoints utilizados:

```text
/genre/movie/list
/discover/movie
```

---

# Configuración de ambientes

El proyecto soporta configuración de ambientes utilizando:

```text
xcconfig
Schemes
```

Ejemplo:

```text
DEV
PROD
```

---

# Principios SOLID aplicados

## 1. Single Responsibility Principle (SRP)

Ejemplo:

```text
HomePresenter
```

Responsable únicamente de manejar lógica de presentación y estado de UI.

```text
MovieRepositoryImpl
```

Responsable únicamente de obtener información de datos.

---

## 2. Dependency Inversion Principle (DIP)

Ejemplo:

```text
HomePresenter
```

depende de abstracciones/protocolos en lugar de implementaciones concretas de UIKit.

Ejemplo:

```swift
protocol HomeViewProtocol
```

---

## 3. Open/Closed Principle (OCP)

La arquitectura permite agregar:
- nuevos data sources
- nuevos routers
- nuevos use cases

sin modificar significativamente módulos existentes.

Ejemplo:

```text
FirebaseRemoteConfigManager
```

puede extenderse con nuevos feature flags sin afectar la lógica de presentación.

---

# Librerías utilizadas

## Alamofire

Manejo de networking.

## SDWebImage

Carga asíncrona y caché de imágenes.

## Firebase Remote Config

Feature flags y configuración remota.

---

# Notas

El proyecto prioriza:
- estructura limpia
- modularidad
- mantenibilidad
- escalabilidad
- legibilidad

Existen mejoras adicionales y refinamientos que podrían continuar desarrollándose en futuras iteraciones.
