<<<<<<< HEAD
# Karate + ServeRest: Suite de Pruebas de Usuarios

Este proyecto automatiza los endpoints **/usuarios** de [ServeRest](https://serverest.dev/) usando **Karate DSL**.

## 🧱 Estructura
```
src/test/java/
  runners/UsuariosRunner.java
  helpers/data.js
src/test/resources/
  karate-config.js
  features/
    usuarios-listar.feature
    usuarios-crear.feature
    usuarios-por-id.feature
    usuarios-actualizar.feature
    usuarios-eliminar.feature
  schemas/
    usuarios-list-schema.json
    usuario-schema.json
```

## 🚀 Requisitos
- Java 17+
- Maven 3.8+

## ▶️ Ejecución
```bash
mvn test
```
Reportes HTML en: `target/karate-reports/karate-summary.html`

## ✅ Cobertura de Casos
- Listar todos usuarios del API con el metodo GET
- Crear usuario (con todos los campos requeridos y un usuario sin correo) usando el metodo POST
- Buscar por ID (existente e inexistente) usando el metodo GET
- Actualizar el correo y password de un usuario con el metodo PUT
- Eliminar usuario (existente e inexistente) con el metodo DELETE
- Validación de esquemas JSON

## 🔧 Datos de prueba
Se generan de forma dinámica con `helpers/data.js

## 🧠 Estrategia
- **AAA (Arrange-Act-Assert)** en cada escenario.
- Tests **idempotentes**: crean sus propios datos y hacen **cleanup**.
- **Esquemas JSON** externos bajo `schemas/`.
- Runners por carpeta para facilitar CI/CD.
```
mvn test -Dtest=UsuariosRunner
```

## 📌 Notas
- La API pública puede variar mensajes exactos; por eso algunos asserts permiten alternativas con `||`.
- Ajusta `baseUrl` en `karate-config.js` si usas un mirror/local.
=======
# Test_Encora
Reto de Automatización QA - BackEnd
>>>>>>> 94301d5b5f239a2c7bf51ae293b1210461ed2c29
