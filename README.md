**Evaluación:** PA4 – Proceso de Aprendizaje 4
**Caso:** Gestión de Clientes, Productos y Operaciones para una organización.

## 👥 Integrantes
* **[Victor daniel aguilar de la cruz]** - Rol: Desarrollo de Triggers y Funciones (Actividades 1 y 2) y evidencias.
* **[Erick Joseph Espinoza Arenas]** - Rol: Desarrollo de Cursores, Seguridad y Documentación (Actividades 3 y 4).

## 📖 Descripción del Problema
Una organización requiere administrar eficientemente sus clientes, productos y operaciones mediante Microsoft SQL Server. El reto es automatizar las respuestas ante cambios en los datos, reutilizar lógica de negocio mediante funciones, evaluar críticamente el uso de cursores frente a consultas masivas, y establecer un control de acceso seguro y diferenciado para los usuarios del sistema, garantizando así la integridad y confidencialidad de la información.

## 🎯 Objetivo
Implementar objetos del lado del servidor (desencadenantes, funciones, cursores) y configurar la seguridad (usuarios, roles y permisos) para construir una solución administrable, segura y alineada con los contenidos de las sesiones 11, 12 y 13 del sílabo. El fin es que la base de datos no solo almacene datos, sino que actúe como un sistema proactivo y protegido.

### 📝 Cumplimiento de Indicaciones y Metodología de Trabajo
El presente proyecto fue desarrollado de manera colaborativa por un equipo de **2 integrantes**. Aunque la modalidad sugerida menciona 4, asumimos el 100% de la responsabilidad del resultado de forma equitativa, demostrando dominio total de los temas. Cumplimos con los siguientes lineamientos:
* **Alcance estricto:** La solución se limitó únicamente a los contenidos de las sesiones 11, 12 y 13 (Triggers, Funciones, Cursores y Seguridad).
* **Justificación técnica:** No nos limitamos a presentar resultados finales; cada script y decisión técnica está justificado a continuación.
* **Seguridad:** En estricto cumplimiento de las normas, **no se publicaron contraseñas reales ni datos sensibles** en este repositorio, usando credenciales de prueba académicas.
* **Seguimiento:** Mantuvimos evidencia de asistencia, avances y retroalimentación durante las sesiones del corte.

## 🛠️ Desarrollo y Solución Propuesta
Para resolver la problemática, dividimos el desarrollo en cuatro actividades técnicas principales:

1. **Automatización (Actividad 1): Trigger de Auditoría.** Se creó el trigger `trg_AuditarPrecioProducto` sobre la tabla `Productos`. Utiliza las tablas virtuales `inserted` y `deleted` para registrar en una tabla de auditoría cada actualización de precio. *Justificación:* Se eligió un trigger porque la organización necesitaba que el servidor responda automáticamente sin depender de la aplicación externa. Usamos `inserted` y `deleted` para comparar el valor anterior y el nuevo, garantizando así la trazabilidad histórica.
2. **Funciones (Actividad 2): Escalar y de Tabla.** Se implementaron dos funciones: `fn_CalcularIGV` (escalar, calcula el 18%) y `fn_ProductosBajoStock` (tipo tabla, filtra productos por un límite de stock parametrizado). *Justificación:* La función escalar abstrae un cálculo matemático repetitivo, mientras que la de tabla responde a la necesidad de reutilizar un conjunto de resultados completo. La escalar se usa para cálculos puntuales y la de tabla para consultas que requieren múltiples filas, evitando repetir la misma lógica de negocio.
3. **Cursor (Actividad 3): Recorrido y Análisis Crítico.** Se implementó un cursor para recorrer productos con stock bajo y aplicarles un descuento del 10%. *Justificación:* Aunque el cursor resuelve el requerimiento, **concluimos técnicamente que una operación basada en conjuntos (un `UPDATE` masivo con `JOIN`) es mucho más eficiente** en rendimiento y consumo de recursos. El cursor procesa fila por fila (lento y costoso), mientras que SQL Server está optimizado para operar con conjuntos completos.
4. **Seguridad (Actividad 4): Autenticación y Roles.** Se configuró autenticación SQL, creando el login `usuario_ventas` y el rol `Rol_Ventas` con permisos de lectura/actualización, pero con un `DENY DELETE` explícito. *Justificación:* Aplicamos el principio de menor privilegio. Se validó con `EXECUTE AS USER` comprobando que el sistema bloquea el borrado. Además, el uso de claves y certificados es vital para cifrar datos y proteger los activos ante accesos no autorizados.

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
La implementación de objetos del lado del servidor permite centralizar y automatizar las reglas de negocio, garantizando la integridad de los datos y evitando errores humanos. El análisis crítico del cursor nos demostró que las operaciones basadas en conjuntos son superiores para grandes volúmenes de datos. Finalmente, la correcta configuración de roles, usuarios y permisos garantiza que cada colaborador acceda únicamente a la información que necesita, protegiendo los activos de la organización y entendiendo que la seguridad no es un extra, sino un pilar del diseño de bases de datos.

---


