# PA4BASEDEDATOS
# PA4 - Programación Avanzada de Base de Datos

**Institución:** ISIL
**Curso:** Programación Avanzada de Base de Datos (30627)
**Evaluación:** PA4 — Proceso de Aprendizaje 4
**Caso:** Gestión de Clientes, Productos y Operaciones para una organización.

## 👥 Integrantes
* **[Victor daniel aguilar de la cruz]** - Rol: Desarrollo de Triggers y Funciones (Actividades 1 y 2) y evidencias.
* **[Erick Joseph Espinoza Arenas]** - Rol: Desarrollo de Cursores, Seguridad y Documentación (Actividades 3 y 4).

## 📖 Descripción del Problema
Una organización requiere administrar eficientemente sus clientes, productos y operaciones mediante Microsoft SQL Server. El reto es automatizar las respuestas ante cambios en los datos, reutilizar lógica de negocio mediante funciones, evaluar críticamente el uso de cursores frente a consultas masivas, y establecer un control de acceso seguro y diferenciado para los usuarios del sistema.

## 🎯 Objetivo
Implementar objetos del lado del servidor (desencadenantes, funciones, cursores) y configurar la seguridad (usuarios, roles y permisos) para construir una solución administrable, segura y alineada con los contenidos de las sesiones 11, 12 y 13 del sílabo.

## 🛠️ Desarrollo y Solución Propuesta
El proyecto se dividió en cuatro actividades técnicas principales:

1. **Automatización (Actividad 1):** Se creó el trigger `trg_AuditarPrecioProducto` sobre la tabla `Productos`. Utiliza las tablas virtuales `inserted` y `deleted` para registrar en una tabla de auditoría cada vez que se actualiza un precio, guardando el valor anterior y el nuevo, junto con la fecha del cambio.
2. **Funciones (Actividad 2):** Se implementaron dos funciones. La función escalar `fn_CalcularIGV` abstrae el cálculo del impuesto (18%) para ser reutilizado en cualquier consulta. La función de tabla `fn_ProductosBajoStock` devuelve un conjunto de resultados filtrado por un límite de stock parametrizado.
3. **Cursor (Actividad 3):** Se implementó un cursor para recorrer los productos con stock bajo y aplicarles un descuento del 10%. Se concluye técnicamente que, aunque el cursor resuelve el problema, una operación basada en conjuntos (`UPDATE` masivo) es mucho más eficiente en rendimiento.
4. **Seguridad (Actividad 4):** Se configuró la seguridad mediante autenticación SQL. Se creó el login `usuario_ventas`, el rol `Rol_Ventas` con permisos de lectura y actualización, pero denegando explícitamente el borrado (`DENY DELETE`). Se validó el acceso comprobando que el usuario no puede eliminar registros.

## 🚀 Cómo ejecutar o revisar el proyecto
1. Abrir SQL Server Management Studio (SSMS) y conectarse a su instancia local (ej. `localhost` o `.\SQLEXPRESS`).
2. Abrir una nueva consulta y ejecutar el archivo `script_pa4.sql` (ubicado en la raíz del repositorio). Esto creará la base de datos, tablas, objetos y usuarios.
3. Revisar las pruebas de seguridad abriendo una nueva consulta y ejecutando el bloque `EXECUTE AS USER = 'usuario_ventas'` junto con el `DELETE` para comprobar la denegación de permisos.

## 📸 Evidencias
En el repositorio se adjuntan las capturas de pantalla correspondientes a:
* Ejecución exitosa del Trigger y la tabla de auditoría llena.
* Resultados de las funciones escalar y de tabla.
* Resultados finales del cursor aplicando descuentos.
* Prueba de error (permiso denegado) al intentar borrar un producto con el usuario restringido.

## 📊 Conclusiones
La implementación de objetos del lado del servidor permite centralizar y automatizar las reglas de negocio, garantizando la integridad de los datos. El análisis crítico del cursor demostró que las operaciones basadas en conjuntos son superiores para grandes volúmenes de datos. Finalmente, la correcta configuración de roles, usuarios y permisos (junto con el uso de certificados para encriptación) garantiza que cada colaborador acceda únicamente a la información que necesita, protegiendo los activos de la organización.
