# Informe de Proyecto: Concesionario Premium - Flutter CRUD

## 1. Introducción
El presente informe documenta el desarrollo de una aplicación moderna construida en Flutter para la gestión de un inventario de vehículos. El objetivo de este proyecto es demostrar la correcta implementación de operaciones CRUD (Crear, Leer, Actualizar, Eliminar) mediante la integración de una base de datos local SQLite (`sqflite`), garantizando compatibilidad tanto en plataformas móviles como web.

## 2. Características Implementadas

Durante el desarrollo del proyecto, nos enfocamos en lograr las siguientes características clave:

*   **Gestión Completa de Vehículos (CRUD):** Implementamos un sistema que permite registrar, visualizar, editar y eliminar vehículos de manera eficiente.
*   **Diseño de Interfaz de Usuario (UI/UX):** Desarrollamos una interfaz minimalista aplicando conceptos de *Glassmorphism*, sombras suaves y colores dinámicos para ofrecer una experiencia de usuario premium.
*   **Modo Oscuro / Claro Dinámico:** Incorporamos la funcionalidad para alternar el tema visual en tiempo real, utilizando la clase `ValueNotifier` para optimizar el rendimiento y evitar la recarga completa de la aplicación.
*   **SliverAppBar Interactiva:** Diseñamos un encabezado fluido que responde de manera dinámica al *scroll* del usuario, optimizando el espacio visual en pantalla.
*   **Base de Datos Local:** Establecimos la persistencia de datos utilizando `sqflite`. Para asegurar el funcionamiento en la web, integramos la librería `sqflite_common_ffi_web`.
*   **Población de Datos Inicial (Auto-Seed):** Programamos un algoritmo inicial que, en caso de detectar una base de datos vacía, inserta automáticamente 10 vehículos de ejemplo para facilitar la fase de evaluación y pruebas.

---

## 3. Evidencias de Funcionamiento (Capturas de Pantalla)

A continuación, presentamos las evidencias visuales del correcto funcionamiento de la aplicación:

### 3.1. Pantalla Principal (Modo Claro)
*En la siguiente figura se observa el listado general de vehículos (Dashboard) bajo el tema claro. Se aprecian las tarjetas de información correspondientes a cada registro.*

> **🖼️ [ ESPACIO PARA INSERTAR IMAGEN: Pantalla_Principal_Claro.png ]**
> *(Nota para ti: Inserta aquí la captura de la pantalla inicial al abrir la app en modo claro, donde se vea la lista de autos).*

### 3.2. Pantalla Principal (Modo Oscuro)
*La siguiente figura demuestra el correcto funcionamiento del cambio dinámico al modo oscuro, visualizándose la adaptación completa de la paleta de colores de la interfaz.*

> **🖼️ [ ESPACIO PARA INSERTAR IMAGEN: Pantalla_Principal_Oscuro.png ]**
> *(Nota para ti: Inserta aquí la captura tras presionar el ícono de cambio de tema).*

### 3.3. Creación de un Nuevo Vehículo (Create)
*A continuación se expone la vista del formulario desarrollado para el registro inicial de los datos de un vehículo nuevo (Marca, Modelo, Año, Precio y Kilometraje). Se evidencia la implementación de validaciones en los campos de texto para asegurar la integridad de los datos.*

> **🖼️ [ ESPACIO PARA INSERTAR IMAGEN: Crear_Vehiculo.png ]**
> *(Nota para ti: Inserta aquí la captura del formulario vacío al presionar el botón "Nuevo").*

### 3.4. Edición de un Vehículo Existente (Update)
*La siguiente figura ilustra el proceso de actualización de datos. El formulario recupera automáticamente la información del vehículo seleccionado desde la base de datos, permitiendo su modificación y posterior guardado.*

> **🖼️ [ ESPACIO PARA INSERTAR IMAGEN: Editar_Vehiculo.png ]**
> *(Nota para ti: Inserta aquí la captura del formulario lleno tras hacer clic sobre cualquier vehículo de la lista para editarlo).*

### 3.5. Eliminación de un Vehículo (Delete)
*La figura muestra el cuadro de diálogo implementado como medida de seguridad para prevenir la eliminación accidental de registros en la base de datos (Operación Delete).*

> **🖼️ [ ESPACIO PARA INSERTAR IMAGEN: Eliminar_Vehiculo.png ]**
> *(Nota para ti: Inserta aquí la captura del mensaje emergente al intentar eliminar un vehículo de la lista mediante el botón rojo).*

---

## 4. Arquitectura y Estructura del Código

Para mantener un código limpio y escalable, estructuramos el proyecto aplicando el patrón de separación de responsabilidades:

*   **`lib/main.dart`:** Actúa como punto de entrada de la aplicación. En este módulo configuramos los temas globales (Claro/Oscuro) e inicializamos la conexión a la base de datos.
*   **`lib/models/vehicle.dart`:** Representa el modelo de datos. Nos permite mapear la información extraída de la tabla SQLite hacia objetos estructurados de Dart.
*   **`lib/services/db_helper.dart`:** Módulo de configuración principal de SQLite. En este archivo gestionamos la creación inicial de las tablas y la apertura de la base de datos (`dealership_database.db`).
*   **`lib/services/vehicle_service.dart`:** Capa abstracta de lógica de negocio encargada de gestionar las operaciones SQL directas (`insert`, `query`, `update` y `delete`).
*   **`lib/pages/vehicle_list.dart`:** Interfaz principal encargada de renderizar el inventario utilizando componentes optimizados para rendimiento, como `CustomScrollView` y `SliverList`.
*   **`lib/pages/vehicle_form.dart`:** Interfaz encargada del renderizado del formulario interactivo para el almacenamiento de registros nuevos o la edición de los ya existentes.

## 5. Procedimiento de Compilación y Ejecución

Para poder compilar y evaluar correctamente el proyecto, debemos seguir rigurosamente los siguientes pasos:

1.  **Validación de Entorno:** Debemos asegurarnos de tener el SDK de Flutter correctamente instalado, actualizado y configurado en nuestras variables de entorno.
2.  **Obtención de Dependencias:** Procedemos a descargar e instalar todas las librerías de terceros especificadas en el archivo `pubspec.yaml` ejecutando en la consola:
    ```bash
    flutter pub get
    ```
3.  **Configuración de Entorno Web (Opcional):** Dado que Flutter Web no soporta SQLite nativo por defecto, si la evaluación se realiza en un navegador (como Chrome), debemos compilar previamente los binarios ejecutando el siguiente comando:
    ```bash
    dart run sqflite_common_ffi_web:setup
    ```
4.  **Limpieza del Entorno de Trabajo:** Para evitar posibles conflictos generados por archivos de caché de ejecuciones previas, procedemos a limpiar el proyecto mediante:
    ```bash
    flutter clean
    ```
5.  **Ejecución Final:** Una vez preparado el entorno, procedemos a ejecutar la aplicación seleccionando nuestro emulador preferido o el navegador web:
    ```bash
    flutter run
    ```
