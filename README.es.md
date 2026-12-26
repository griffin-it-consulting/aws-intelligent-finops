<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS Intelligent FinOps &amp; Terraform Optimizer" width="100%"></a>

# AWS Intelligent FinOps & Terraform Optimizer

**Revisa si un cambio para gastar menos en AWS vale la pena, con sus supuestos a la vista, antes de aplicarlo.**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

[Pruébala](#pruébala) &nbsp;·&nbsp; [Arquitectura](#arquitectura) &nbsp;·&nbsp; [Alcance](#alcance) &nbsp;·&nbsp; [Contacto](#contacto) &nbsp;·&nbsp; [English](README.md)

</div>

## El problema

La factura de AWS sube y alguien propone usar un servidor más pequeño. Antes de aprobarlo, finanzas y tecnología necesitan responder:

- ¿Cuánto cuesta hoy y de dónde sale esa cifra?
- ¿Cuánto podría bajar, después de descontar lo que cuesta hacer el cambio?
- ¿Qué costos no se conocen todavía?
- ¿Qué línea del código cambiaría exactamente?

Sin esas respuestas, el ahorro prometido es solo una opinión.

## Qué entrega esta demostración

Es un ejemplo completo, con datos ficticios, de cómo convertir una idea de ahorro en una propuesta que finanzas y tecnología puedan revisar juntas.

| Pregunta | Qué puedes revisar |
| --- | --- |
| ¿De dónde sale el costo? | Un informe que muestra el precio y el uso supuestos, y marca lo que se desconoce |
| ¿Vale la pena el cambio? | Escenarios con costos recurrentes, costo de implementación y retorno de la inversión |
| ¿Hay evidencia suficiente? | Recomendaciones que piden investigar más cuando faltan métricas |
| ¿Qué cambiaría? | Una propuesta aparte con la diferencia exacta en Terraform, sin tocar el archivo original |
| ¿Cómo se reparte un costo compartido? | Un reparto entre equipos que conserva el total hasta el último centavo |

![Panel local con datos ficticios](assets/dashboard.png)

<div align="center"><sub>Panel propio de la demostración, con datos ficticios. No es la consola de AWS.</sub></div>

## Pruébala

Todo esto se ejecuta en tu computador. Necesitas Git, Python 3.10 o posterior, Node.js y npm. No hace falta una cuenta de AWS y no se crea nada en AWS.

**Windows (PowerShell)**

```powershell
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
.\scripts\install.ps1
.\.venv\Scripts\python.exe -m finops_platform dashboard
```

Si PowerShell bloquea el instalador, usa `powershell -ExecutionPolicy Bypass -File .\scripts\install.ps1`. Se aplica solo a ese comando.

**Linux (Bash)**

```bash
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
bash scripts/install.sh
.venv/bin/python -m finops_platform dashboard
```

Abre `http://127.0.0.1:8790` y detén el panel con Ctrl+C. El informe y la propuesta de cambio quedan en `.local/demo`.

El ejemplo compara un servidor ficticio con una alternativa más pequeña:

| Escenario ficticio | USD al mes |
| --- | ---: |
| Costo estimado actual (USD 0,20 por hora × 730 horas) | 146 |
| Reducción bruta posible | 73 |
| Costos recurrentes del cambio | 5 |
| Reducción neta posible | 68 |

El escenario supone además USD 350 de costos iniciales. **Son precios inventados para mostrar el cálculo.** No son precios oficiales de AWS ni un ahorro obtenido.

## Arquitectura

![Flujo local: entrada, costos, cálculo, propuesta, revisión e informes](architecture/diagrams/local-flow.png)

La herramienta lee archivos de Terraform, aplica los precios y el uso que le indicas, calcula escenarios y exporta una propuesta separada. No se conecta a AWS. El panel solo muestra los resultados.

[Metodología financiera](FINANCIAL-METHODOLOGY.md) · [Decisiones de diseño](ARCHITECTURE-DECISIONS.md) · [Componentes Terraform](terraform/README.md)

<details>
<summary><b>Detalles técnicos</b></summary>

- **Lectura.** Archivos HCL y planes de Terraform en JSON que tú aportas. No ejecuta proveedores ni módulos.
- **Precios.** Por región, unidad y moneda, con antigüedad visible. La matriz relaciona 17 tipos de recursos con 18 categorías de servicio.
- **Cálculo.** Aritmética decimal, reparto de costos, compromisos con demanda constante, anomalías por mediana, crecimiento y retorno de la inversión.
- **Propuestas.** Solo ediciones literales permitidas, con comparación estructural, hashes y revisión independiente simulada.
- **Perfiles.** `starter`, `professional` y `enterprise` son etiquetas de configuración. Los tres usan el mismo motor.

Otros comandos, con el entorno virtual activo:

```bash
python -m finops_platform configure --profile professional --output platform.local.yaml
python -m finops_platform validate --config platform.local.yaml
python -m finops_platform analyze . --root examples/terraform
python -m finops_platform roi --baseline 1000 --optimized 700 --recurring 50 --implementation 1000 --acquisition 500
python -m pytest -q
```

[Esquema de configuración](config/schema.json) · [Dependencias](docs/DEPENDENCIES.md)

| Carpeta | Contenido |
| --- | --- |
| [finops_platform](finops_platform/) | Análisis, cálculos, propuestas, línea de comandos y servidor local |
| [dashboard/frontend](dashboard/frontend/) | Panel en React y TypeScript |
| [terraform](terraform/) | Siete componentes de infraestructura con pruebas simuladas |
| [examples](examples/) / [tests](tests/) | Datos ficticios y pruebas |

</details>

## Alcance

**Esto es una demostración con datos ficticios.** Los recursos, precios y resultados son ejemplos. No provienen de un cliente y este repositorio no presenta ahorros obtenidos.

**Qué se validó.** El 25 de diciembre de 2026, GitHub Actions aprobó:

- [47 pruebas de Python y siete de Terraform](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879722), estas últimas con un proveedor AWS simulado, y la demostración completa.
- La instalación en Linux con `install.sh`, hasta comprobar que el panel responde.
- [El análisis de secretos y de vulnerabilidades](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879742) en las dependencias.

Las mismas comprobaciones se ejecutan en cada cambio.

**Qué sigue pendiente.** Checkov, un analizador de seguridad para Terraform, registra 100 comprobaciones aprobadas y [20 fallidas](docs/SCAN-FINDINGS.md), explicadas una por una. La comprobación automática las muestra todas y falla si aparece otra.

**Qué no se ha desplegado ni probado en AWS.** La herramienta nunca se ha conectado a una cuenta de AWS ni a una factura real. Los siete componentes de Terraform no forman todavía una aplicación que se pueda desplegar.

**Otros límites**

- Los costos cubiertos no equivalen a una factura completa. Revisa la [matriz de cobertura](docs/RESOURCE-COVERAGE.md).
- No importa archivos de facturación de AWS (CUR o Parquet) ni incluye un catálogo completo de precios.
- Las aprobaciones y los nombres de revisores son simulados. No hay inicio de sesión ni roles reales.
- El panel es de solo lectura.

**Costos y seguridad.** Ejecutarla en tu computador no genera cargos de AWS, y las operaciones en la nube están bloqueadas. Trata los archivos y propuestas como confidenciales: el filtro oculta valores por el nombre del campo y puede pasar por alto un secreto. Ningún cálculo garantiza un ahorro. Un cambio real exige revisar rendimiento, seguridad y riesgo de reemplazo. [Seguridad](SECURITY.md)

[Registro completo de validación](VALIDATION.md)

## Contacto

**Siguiente paso: una revisión de tus costos en AWS.** Puede empezar con un solo cambio. El resultado puede ser una lista de supuestos, la comparación de escenarios y una propuesta concreta para decidir. [Contacta a Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) e indica qué gasto te preocupa, qué datos de costos tienes y quién toma la decisión.

Alcance, precio y soporte se acuerdan por separado. Este repositorio no incluye un servicio gestionado ni un acuerdo de nivel de servicio (SLA). El proyecto es independiente y no está afiliado a AWS ni avalado por AWS.

[Piloto propuesto](COMMERCIAL-BRIEF.es.md) · [Comparar las demostraciones AWS](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md) · [Versión 0.1.0 (preliminar)](https://github.com/griffin-it-consulting/aws-intelligent-finops/releases/tag/v0.1.0-development)

**Licencia.** [Solo evaluación](LICENSE). Puedes leer el código y probarlo para evaluarlo. El uso comercial, el uso en producción y la redistribución requieren un acuerdo escrito con el autor. No es una licencia de código abierto.

## Autor

**Emanuel González Michea** &nbsp;·&nbsp; [GitHub](https://github.com/griffin-it-consulting) &nbsp;·&nbsp; [LinkedIn](https://www.linkedin.com/in/emanuel-gonzalez-michea/)

<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" height="40" alt="AWS Certified Developer – Associate" title="AWS Certified Developer – Associate"></a> &nbsp; <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" height="40" alt="CompTIA Security+ ce" title="CompTIA Security+ ce"></a>

<div align="center">

Más demostraciones: [Cloud Security](https://github.com/griffin-it-consulting/aws-cloud-security-platform/blob/main/README.es.md) &nbsp;·&nbsp; [Container Platform](https://github.com/griffin-it-consulting/aws-container-platform/blob/main/README.es.md) &nbsp;·&nbsp; [Ver todas](https://github.com/griffin-it-consulting)

</div>
