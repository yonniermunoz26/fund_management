# fund_management

A new Flutter project.

## Instrucciones de ejecución 🛠️

Para ejecutar este proyecto necesitarás dos elementos:

1. **Servidor JSON** que sirva los datos de `mock/db.json`.
2. **Aplicación Flutter** (`main.dart`).

### 1. Levantar el servidor JSON

El proyecto incluye un archivo de datos en `mock/db.json`. Puedes utilizar `json-server` para exponerlo en el puerto `3000`.

```bash
# instala json-server si no lo tienes
npm install -g json-server

# desde la raíz del proyecto
json-server --watch mock/db.json --port 3000
```

El servidor quedará accesible en `http://localhost:3000/` y dispondrás de la colección `funds`.

### 2. Ejecución de la aplicación Flutter

Con el servidor corriendo, inicia la aplicación Flutter como de costumbre:

```bash
flutter pub get           # instalar dependencias
flutter run               # ejecutar en el dispositivo/emulador conectado
```

El `main.dart` se encuentra en `lib/main.dart` y la app debería conectarse al servicio JSON para cargar los fondos.

---

¡Listo! Sigue estos pasos cada vez que quieras probar la aplicación.