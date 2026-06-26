# 🔌 Base de Datos - Accesorios Electrónicos

## 📖 Descripción
Este proyecto consiste en el diseño e implementación de una base de datos para la gestión de una tienda de accesorios electrónicos. El sistema permite almacenar, organizar y administrar información relacionada con productos, proveedores, clientes, ventas e inventario.

## 🎯 Objetivos
- Gestionar el inventario de accesorios electrónicos.
- Registrar ventas y compras de productos.
- Mantener control sobre clientes y proveedores.
- Facilitar consultas y reportes de información.

## 🗂 Estructura de la Base de Datos
La base de datos está compuesta por las siguientes tablas principales:

### Productos
Almacena información de los accesorios electrónicos.
- ID Producto
- Nombre
- Categoría
- Precio
- Stock

### Clientes
Guarda los datos de los clientes.
- ID Cliente
- Nombre
- Correo
- Teléfono

### Proveedores
Registra información de los proveedores.
- ID Proveedor
- Nombre
- Empresa
- Contacto

### Ventas
Registra cada venta realizada.
- ID Venta
- Fecha
- Total
- ID Cliente

### Detalle_Ventas
Contiene los productos vendidos por cada venta.
- ID Detalle
- ID Venta
- ID Producto
- Cantidad
- Subtotal

## ⚙ Funcionalidades
- Registrar nuevos productos
- Actualizar inventario
- Consultar stock disponible
- Registrar ventas
- Generar reportes de ventas

## 🔒 Seguridad
El sistema aplica buenas prácticas de seguridad:
- Control de acceso por usuarios
- Respaldo de base de datos
- Validación de datos
- Protección contra accesos no autorizados

## 🚀 Futuras Mejoras
- Implementación de interfaz web
- Reportes gráficos
- Sistema de usuarios y roles
- Notificaciones de bajo inventario

---
⭐ Proyecto académico enfocado en el diseño y gestión de bases de datos.
