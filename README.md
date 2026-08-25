# UserMaster

Aplicación desarrollada en **Flutter** como proyecto académico, enfocada en la construcción de una interfaz gráfica (UI), navegación y manejo básico de autenticación mediante datos simulados.

## 🎯 Objetivo del proyecto

Desarrollar la interfaz gráfica (UI) y la navegación de una aplicación móvil en **Flutter** llamada **UserMaster**, aplicando los principios básicos de **Clean Architecture**, principalmente en la capa de presentación.

El proyecto busca implementar una estructura organizada y reutilizable para las diferentes funcionalidades de la aplicación, manteniendo separadas las responsabilidades de cada módulo.

## 🔐 Autenticación simulada

La autenticación se encuentra simulada mediante estados locales. No se utiliza una base de datos ni un servicio de autenticación externo.

Para realizar una prueba de inicio de sesión se pueden utilizar las siguientes credenciales:

**Correo:**

```text
usuario@gmail.com
```

**Contraseña:**

```text
contraseña123
```

Después de ingresar correctamente las credenciales, la aplicación redirige al Dashboard.

## 🏗️ Arquitectura del proyecto

El proyecto utiliza una estructura basada en los principios básicos de **Clean Architecture**, enfocándose principalmente en la capa de presentación.

La estructura está organizada por funcionalidades (`features`) y componentes globales (`core`).

```text
lib/
├── core/
│   ├── theme/
│   │   └── app_colors.dart
│   │
│   └── routes/
│       └── app_routes.dart
│
├── features/
│   ├── auth/
│   │   └── presentation/
│   │       ├── page/
│   │       │   ├── login_page.dart
│   │       │   ├── register_page.dart
│   │       │   └── forgot_password_page.dart
│   │       │
│   │       └── widgets/
│   │           ├── auth_text_field.dart
│   │           └── auth_button.dart
│   │
│   ├── dashboard/
│   │   └── presentation/
│   │       └── page/
│   │           └── dashboard_page.dart
│   │
│   ├── profile/
│   │   └── presentation/
│   │       └── page/
│   │           └── profile_page.dart
│   │
│   └── splash/
│       └── presentation/
│           └── page/
│               └── splash_page.dart
│
└── main.dart
```

## 🧭 Navegación

La navegación de la aplicación se gestiona mediante rutas nombradas centralizadas en:

```text
core/routes/app_routes.dart
```

Las principales rutas son:

```text
/login
/register
/forgot-password
/dashboard
```

El flujo principal de navegación es:

```text
Splash
   ↓
Login
   ├──→ Registro
   ├──→ Recuperar contraseña
   ↓
Dashboard
   ├──→ Inicio
   └──→ Perfil
             ↓
        Cerrar sesión
             ↓
           Login
```

## ⏳ Simulación de datos

Para simular procesos que normalmente dependerían de un servidor o una base de datos, se utiliza:

```dart
Future.delayed()
```

Por ejemplo, el inicio de sesión simula una espera de dos segundos antes de validar las credenciales y acceder al Dashboard.

De igual manera, el Dashboard utiliza una espera simulada para representar la carga de información.

## 🛠️ Tecnologías utilizadas

* **Flutter**
* **Dart**
* **Material Design**
* **Clean Architecture** (principios básicos)
* **GitHub**

## 📌 Estado del proyecto

Este proyecto corresponde a una implementación académica centrada en la **interfaz gráfica, navegación y lógica simulada** de una aplicación Flutter.

La autenticación y la carga de datos son simuladas localmente y no representan todavía un sistema conectado a una API o base de datos real.

## 👩‍💻 Autora

**Laura Ulloa.**

Proyecto desarrollado como parte del proceso de formación en **Análisis y Desarrollo de Software (ADSO)**.
