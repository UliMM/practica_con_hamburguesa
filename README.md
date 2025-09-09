# 🎯 Sistema de Registro - Flutter

Una aplicación de registro de usuarios desarrollada en Flutter con validaciones completas y interfaz intuitiva.

## 📋 Descripción

Este proyecto implementa una pantalla de registro con validaciones robustas que permite a los usuarios crear una cuenta con las siguientes características:

- **Validación en tiempo real** de todos los campos
- **Interfaz responsive** y moderna
- **Manejo de foco** entre campos
- **Confirmación de contraseña**
- **Aceptación de términos y condiciones**
- **Feedback visual** con SnackBars

## ✨ Características

### 🎨 Interfaz de Usuario
- **Design Material**: Sigue las guidelines de Material Design
- **Scroll automático**: SingleChildScrollView para evitar overflow
- **Iconos intuitivos**: Cada campo tiene iconos representativos
- **Bordes redondeados**: Estética moderna con borderRadius de 12.0

### ✅ Validaciones
- **Nombre**: Requerido y mínimo 3 caracteres
- **Email**: Formato válido de email con regex
- **Contraseña**: Mínimo 6 caracteres
- **Confirmación**: Coincidencia exacta con la contraseña
- **Términos**: Obligatoriedad de aceptación

### 🔄 Funcionalidades
- **Toggle de visibilidad**: Mostrar/ocultar contraseña
- **Navegación por teclado**: Movimiento entre campos con "next"
- **Submit automático**: Envío al presionar "done" en el último campo
- **Limpieza de formulario**: Botón para resetear todos los campos

## 🛠️ Tecnologías Utilizadas

- **Flutter 3.0+**
- **Dart 3.0+**
- **Material Design**
- **Widgets de Formulario**
- **Validadores Personalizados**

## 🚀 Cómo Ejecutar

### Prerrequisitos
- Flutter SDK instalado
- Dispositivo o emulador configurado

### Pasos de Instalación
```bash
# Clonar el repositorio
git clone <url-del-repositorio>

# Navegar al directorio
cd <nombre-del-proyecto>

# Instalar dependencias
flutter pub get

# Ejecutar la aplicación
flutter run