<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS Intelligent FinOps &amp; Terraform Optimizer" width="100%"></a>

# AWS Intelligent FinOps & Terraform Optimizer

**Compara cambios de Terraform según sus costos, plazos de recuperación y criterios de reparto.**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

Serie de arquitectura AWS 06/07 &nbsp;·&nbsp; Arquitectura V2 &nbsp;·&nbsp; Desarrollo 0.1.0 &nbsp;·&nbsp; Objetivo 1.0.0 &nbsp;·&nbsp; [English](README.md)

[Arquitectura](#arquitectura) &nbsp;·&nbsp; [Vista local](#dashboard-propio--vista-previa-local) &nbsp;·&nbsp; [Inicio rápido](#inicio-rápido) &nbsp;·&nbsp; [Consultas comerciales](#entrega-y-consultas-comerciales)

</div>

Base de análisis local para convertir configuración de infraestructura y evidencia financiera en propuestas de optimización revisables. Inspecciona Terraform, estima dimensiones declaradas de costo, compara escenarios y exporta cambios HCL sin conectarse a AWS.

**Estado de entrega:** demostración local implementada. La especificación comercial completa y la aplicación cloud siguen en desarrollo. [Estado de implementación](IMPLEMENTATION-STATUS.md) · [Validación](VALIDATION.md)

![Dashboard independiente con datos sintéticos calculados localmente](assets/dashboard.png)

<div align="center"><sub>Vista local con datos sintéticos. Interfaz propia del proyecto, no la consola de AWS.</sub></div>

## Inicio rápido

Requiere Python 3.10+, Node.js y npm, desde la raíz del repositorio.

**PowerShell**

```powershell
.\scripts\install.ps1
.\.venv\Scripts\python.exe -m finops_platform dashboard
```

**Bash**

```bash
bash scripts/install.sh
.venv/bin/python -m finops_platform dashboard
```

Abre `http://127.0.0.1:8790` y detén con Ctrl+C. La demo genera reportes JSON/HTML y una propuesta en `.local/demo`. La instalación completa se verificó en Windows; el instalador Linux permanece sin probar.

## Valor para el negocio

Para ingenieros cloud, profesionales FinOps y consultores que revisan la justificación financiera de un cambio de infraestructura.

| Necesidad | Mecanismo incluido | Utilidad para el equipo |
| --- | --- | --- |
| Explicar una estimación | Precios y uso explícitos, con valores desconocidos visibles | Identificar los supuestos que sustentan el subtotal. |
| Comparar escenarios | Reconciliación Decimal, costos recurrentes y ROI con implementación | Revisar la economía del cambio antes de asumirla. |
| Inspeccionar la modificación | Propuestas HCL aisladas, comparación estructural, diff y hashes | Revisar el cambio conservando intacta la fuente original. |

El núcleo funciona sin otros repositorios, cuentas AWS ni APIs de IA de pago. Precios y resultados de la demostración son sintéticos. El ahorro proyectado depende de las entradas y no está garantizado.

**Primer escenario de evaluación:** comparar un cambio de infraestructura con su línea base, revisar las dimensiones de costo cubiertas y examinar el diff HCL exportado antes de decidir si implementar. [Alcance y entregables del piloto](COMMERCIAL-BRIEF.es.md)

### ¿Cómo se concilia el reparto de un costo compartido?

Al repartir USD 0,02 entre cuatro equipos con igual peso, dos reciben un centavo y los otros dos reciben cero. El método del mayor resto conserva el total de la factura e invierte el reparto para un abono. Los empates se resuelven por identificador ascendente.

**Prueba local** · Python 3.10+ con [requirements.lock](requirements.lock) · [Código](finops_platform/finance.py) · [Pruebas](tests/test_financial.py)

```sh
python -m pytest -q tests/test_financial.py -k allocation
```

## Arquitectura

![Flujo local implementado con fondo blanco](architecture/diagrams/local-flow.png)

El motor inspecciona archivos aportados, evalúa supuestos explícitos de precio y uso, calcula escenarios y exporta propuestas HCL aisladas. El dashboard presenta resultados del backend Python. Los componentes Terraform cloud se mantienen separados de la aplicación local.

[Alcance de infraestructura](terraform/README.md) · [Decisiones](ARCHITECTURE-DECISIONS.md) · [Metodología financiera](FINANCIAL-METHODOLOGY.md)

## Capacidades

- Inspección estática de recursos/módulos HCL y Plan JSON aportado, con tratamiento de valores sensibles y desconocidos. No ejecuta proveedores ni módulos.
- Precios por región, unidad y moneda, antigüedad de evidencia y estimaciones incompletas. La matriz mapea 17 tipos de recursos Terraform en 18 categorías; ALB/NLB comparten `aws_lb`.
- Reconciliación Decimal, asignación compartida, escenarios de compromisos con demanda constante, anomalías por mediana, crecimiento y ROI.
- Recomendaciones basadas en evidencia: sin métricas suficientes el resultado requiere investigación; CPU por sí sola no demuestra una oportunidad de ajuste.
- Ediciones literales HCL permitidas, comprobación estructural, archivos separados y revisión independiente simulada.
- CLI, perfiles, reportes, dashboard React, instaladores y empaquetado reproducible.

La cobertura de dimensiones declaradas no equivale a cobertura completa de una factura. [Matriz y límites](docs/RESOURCE-COVERAGE.md)

## Dashboard propio — vista previa local

**Es la interfaz del proyecto, no la AWS Management Console.** El proyecto es independiente y no está afiliado ni avalado por AWS.

Siete vistas cubren resumen, Terraform, oportunidades, proyecciones/anomalías, propuestas, ROI y reportes. Los valores provienen del motor Python. La interfaz actual es una vista previa de solo lectura; CLI y servicios Python admiten otras entradas locales.

## Perfiles e integración

| Perfil | Disponible hoy | Evolución prevista |
| --- | --- | --- |
| Starter | Núcleo local y valores de desarrollo | Revisión individual de infraestructura. |
| Professional | El mismo núcleo local | Optimización y gobierno de costos de equipo. |
| Enterprise | El mismo núcleo local | Asignación organizacional e integración cloud revisada. |

El selector está implementado; los niveles comerciales diferenciados siguen pendientes. Los perfiles comparten restricciones. La inspección de Terraform es independiente; descubrimiento cloud y conectores automáticos con el portafolio no están implementados.

[Esquema](config/schema.json) · [Perfiles](profiles/) · [Cobertura](docs/RESOURCE-COVERAGE.md)

## Configuración y análisis

<details>
<summary><b>Ver los comandos</b></summary>

Con el entorno virtual activo, o usando la ruta a su ejecutable Python:

```bash
python -m finops_platform configure --profile professional --output platform.local.yaml
python -m finops_platform validate --config platform.local.yaml
python -m finops_platform analyze . --root examples/terraform
python -m finops_platform roi --baseline 1000 --optimized 700 --recurring 50 --implementation 1000 --acquisition 500
python -m finops_platform demo
python -m pytest -q
python -m finops_platform package
```

Los comandos de configuración no sobrescriben archivos existentes. Las operaciones cloud y las APIs de pago están bloqueadas.

</details>

## Seguridad y validación

**En cada cambio:** GitHub Actions ejecuta 47 pruebas Python, Ruff, la compilación del dashboard, la demo y planes simulados de siete raíces Terraform. [Ver los resultados](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

Las identidades de revisión local son simuladas y no establecen separación de funciones organizacional. El filtrado por nombre de clave no detecta todos los secretos posibles en HCL; entradas y propuestas deben tratarse como confidenciales.

Pasaron **44 pruebas Python**, Ruff, compilación TypeScript/Vite y navegación de escritorio/móvil. Las **siete raíces Terraform** pasaron validación y planes simulados. Se verificaron instalación Windows limpia y repetida, integridad del archivo y empaquetado reproducible.

Quedan pendientes API/identidad/procesamiento cloud, catálogos completos, optimización avanzada, escáneres y aceptación restante. Estos resultados corresponden al alcance de desarrollo, sin validación AWS real.

[Evidencia](VALIDATION.md) · [Informe de ingeniería](FINAL-ENGINEERING-REPORT.md) · [Seguridad](SECURITY.md) · [Estado de entrega](IMPLEMENTATION-STATUS.md)

## Mapa del repositorio

<details>
<summary><b>Ver las carpetas</b></summary>

| Ruta | Contenido |
| --- | --- |
| [finops_platform](finops_platform/) | Análisis, finanzas, propuestas, CLI y servidor local |
| [dashboard/frontend](dashboard/frontend/) | React, TypeScript y Vite |
| [terraform](terraform/) | Siete raíces de componentes y pruebas simuladas |
| [config](config/) / [profiles](profiles/) | Esquema, presets y mapeo |
| [examples](examples/) / [tests](tests/) | Datos sintéticos y pruebas de comportamiento |
| [scripts](scripts/) / [docs](docs/) | Instalación, comprobaciones y límites |

</details>

## Entrega y consultas comerciales

[Descargar desarrollo 0.1.0](https://github.com/griffin-it-consulting/aws-intelligent-finops/releases/tag/v0.1.0-development) · [Alcance comercial](PRODUCT.md) · [Dependencias](docs/DEPENDENCIES.md)

Para definir un proyecto, [contacta a Emanuel Gonzalez Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) e indica el uso previsto, tu entorno actual y los criterios de aceptación. Licencia, implementación, precio y soporte se acuerdan por separado. El repositorio no incluye un servicio gestionado ni un SLA.

[Comparar con las otras soluciones del portafolio](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md)

<details>
<summary><b>Qué incluye y qué falta acordar</b></summary>

La edición 0.1.0 permite inspeccionar el flujo local y definir una siguiente etapa de ingeniería. No es la versión comercial objetivo 1.0.0.

| Incluido | Implementación adicional |
| --- | --- |
| Análisis Python, dimensiones de costo y escenarios | Catálogos completos, CUR/Parquet y optimización avanzada |
| Propuestas HCL y revisión simulada | Roles autenticados, ciclo completo de aprobación y control de cambios en la fuente |
| Vista React, reportes, CLI e instaladores | Sesiones interactivas y niveles comerciales diferenciados |
| Siete componentes Terraform, pruebas y empaquetado | Aplicación cloud, escáneres e integración real |

**Ruta de evaluación:** ejecutar demo → revisar supuestos, reporte y diff → evaluar entradas locales compatibles → acordar integración y pruebas pendientes.

El ZIP incluye manifiesto SHA-256 y checksum externo; excluye credenciales, datos locales, estado y cachés. El frontend se recompila después de extraerlo. Cada release conserva su versión fija. Los derechos comerciales requieren acuerdo con el propietario; las dependencias mantienen sus licencias.

</details>

## Autor y credenciales

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

← [05 Cloud Security & CSPM](https://github.com/griffin-it-consulting/aws-cloud-security-platform/blob/main/README.es.md) &nbsp;·&nbsp; [Toda la serie](https://github.com/griffin-it-consulting#serie-de-arquitectura-aws) &nbsp;·&nbsp; [07 AI Business Automation](https://github.com/griffin-it-consulting/aws-ai-business-automation/blob/main/README.es.md) →

</div>
