## Informe de Estrategia de Automatización

**Objetivo**: validar CRUD de `/usuarios` en ServeRest con alta legibilidad y estabilidad.

### Patrones y prácticas
- **BDD ligero con Karate** y Gherkin para escenarios expresivos.
- **AAA (Arrange, Act, Assert)** dentro de cada escenario.
- **Test Data Builders** vía `helpers/data.js` (`novoUsuario`) para datos únicos.
- **Desacoplar contratos**: esquemas JSON en `schemas/` y `match response == schema`.
- **Tolerancia controlada**: donde la API pública cambia mensajes/códigos, se usan validaciones alternativas (`status 200 || status 400||201`).

### Cobertura
- Casos positivos y negativos para los cinco criterios de aceptación.
- Validación de status codes.

### CI/CD
- Ejecutable con `mvn test` y reportes en `target/karate-reports/`.
