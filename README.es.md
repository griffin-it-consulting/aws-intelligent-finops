<div align="center">

<a href="https://github.com/griffin-it-consulting"><img src="assets/banner.es.png" alt="AWS 06/07 · AWS Intelligent FinOps &amp; Terraform Optimizer" width="100%"></a>

# AWS Intelligent FinOps & Terraform Optimizer

**¿Coinciden Athena y DynamoDB al calcular el costo de una misma carga de prueba?**

[![Estado de las pruebas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

[English](README.md) · [Evidencia (6)](#probada-en-aws) · [Arquitectura](#arquitectura) · [Pruébala](#pruébala) · [Alcance](#alcance) · [Contacto](#contacto)

</div>

## Probada en AWS

**Prueba parcial en AWS.** Athena y DynamoDB coincidieron en **USD 146** con los mismos datos ficticios.

26 dic 2026 · AWS CloudShell · `us-east-1` · Código base [`eb73533`](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/eb73533f5aa4aa0df5492d67f8436b4481774e4b)

<p><a href="assets/aws-test/01-despliegue-y-pruebas.png">
  <picture>
    <source media="(max-width: 700px)" srcset="assets/evidence-mobile-es.svg">
    <img src="assets/evidence-es.svg" width="100%" alt="Resumen de la prueba · PRUEBA PARCIAL · 146 USD importe simulado. Amazon Athena 146 USD. DynamoDB 146 USD. Monitor de anomalías Error al crear.">
  </picture>
</a></p>

[Captura original · 1305 × 755](https://raw.githubusercontent.com/griffin-it-consulting/aws-intelligent-finops/main/assets/aws-test/01-despliegue-y-pruebas.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-intelligent-finops) · [Registro de validación](VALIDATION.md#aws-test--2026-12-26)

<details>
<summary><b>Ver las 6 capturas originales</b></summary>

**01 · Consulta de costos y error del monitor**

[![CloudShell muestra el resultado 146 de Athena y DynamoDB y el error al crear el monitor de anomalías.](assets/aws-test/01-despliegue-y-pruebas.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-intelligent-finops/main/assets/aws-test/01-despliegue-y-pruebas.png)

[PNG · 1305 × 755](assets/aws-test/01-despliegue-y-pruebas.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-intelligent-finops)

**02 · Panel de CloudFront con datos ficticios**

[![Panel de CloudFront con datos ficticios](assets/aws-test/02-panel-en-cloudfront.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-intelligent-finops/main/assets/aws-test/02-panel-en-cloudfront.png)

[PNG · 1305 × 755](assets/aws-test/02-panel-en-cloudfront.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-intelligent-finops/2)

**03 · Análisis de prueba en DynamoDB**

[![Análisis de prueba en DynamoDB](assets/aws-test/04-datos-dynamodb.png)](https://raw.githubusercontent.com/griffin-it-consulting/aws-intelligent-finops/main/assets/aws-test/04-datos-dynamodb.png)

[PNG · 1305 × 755](assets/aws-test/04-datos-dynamodb.png) · [Modo cine](https://griffin-it-consulting.github.io/?lang=es#evidence-intelligent-finops/3)

**Otras capturas**

- [Buckets](assets/aws-test/03-buckets.png) · 1305 × 755
- [Distribución de CloudFront](assets/aws-test/05-cloudfront.png) · 1305 × 755
- [Retiro de recursos y comprobaciones finales](assets/aws-test/06-eliminado-y-comprobado.png) · 1305 × 755

</details>

- **Cobertura** · Se probaron 6 de 7 componentes por separado. [Registro](VALIDATION.md#aws-test--2026-12-26)
- **Limpieza** · 36 recursos creados y 36 eliminados con Terraform. [Captura](assets/aws-test/06-eliminado-y-comprobado.png)
- **Seguridad** · Dependencias y Terraform. El informe de referencia documenta 20 comprobaciones fallidas en Checkov. [Análisis](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176491) · [Hallazgos](docs/SCAN-FINDINGS.md)

> **Límite de la prueba.** Falló la creación del monitor de anomalías porque ya existía uno del mismo tipo. No se midió ahorro real. [Alcance](#alcance)

<details>
<summary><b>Resultados y condiciones de la prueba</b></summary>

**Athena devolvió los 146 USD previstos con datos ficticios.** DynamoDB registró el mismo importe. Se probaron seis de los siete componentes por separado. El monitor de anomalías del componente 04 falló porque ya existía uno del mismo tipo. El importe corresponde al ejemplo, no a una factura ni a un ahorro real.

| Qué se probó | Resultado |
| --- | --- |
| Consulta de costos | Athena leyó un archivo de costos ficticio y devolvió los 146 USD esperados |
| Datos y cola | DynamoDB guardó el análisis ficticio y SQS entregó el mensaje |
| Panel | Servido por CloudFront con HTTPS. Abrir el bucket directamente devolvió 403 |
| Alarma | Creada y en estado OK |
| Eliminación | 36 recursos creados y 36 eliminados |

Prueba temporal en la cuenta del autor con datos de demostración. El entorno se retiró el mismo día. El registro de validación detalla los ajustes de la copia de prueba y los recursos eliminados.

La corrección permite reutilizar el monitor existente. Se verificó con pruebas simuladas y sigue pendiente su validación en AWS.

</details>

### Verificación en GitHub Actions

[Pruebas automatizadas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176388) · [Seguridad](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/52077176491) · [490b300](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/490b300a7ba7b02c7d89fc5531040e7a88c2cd6d)

<details>
<summary><b>Ejecución de referencia y metodología</b></summary>

**GitHub Actions** · [Análisis con datos sintéticos y pruebas de Terraform simuladas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51960448827) · [ba60d4a](https://github.com/griffin-it-consulting/aws-intelligent-finops/commit/ba60d4ae73b474475537a575bb322de3de135529)

Estas comprobaciones no despliegan recursos. La captura de CloudShell corresponde a una prueba independiente.

</details>

## Arquitectura

![Consulta de costos · datos ficticios. Amazon S3 → Amazon Athena → Resultado. Panel de prueba · distribución independiente. Navegador → CloudFront → S3 privado.](assets/architecture-es.svg)

**¿Qué representa el importe mostrado?** Los 146 USD proceden de datos sintéticos. La consulta y el panel se probaron por separado. El componente 04 no completó el despliegue del monitor de anomalías.

**Próxima validación.** Validar la reutilización del monitor en una cuenta de prueba y conciliar el total de un conjunto de costos conocido antes de estimar ahorros.

[Vista de arquitectura](assets/architecture-es.svg) · [Código](terraform/stacks/02-financial-data/main.tf) · [Panel](terraform/stacks/05-dashboard/main.tf) · [Ver captura relacionada](assets/aws-test/02-panel-en-cloudfront.png)

La herramienta lee archivos de Terraform, aplica los precios y el uso que le indicas, calcula escenarios y exporta una propuesta separada. No se conecta a AWS. El panel solo muestra los resultados.

[Metodología financiera](FINANCIAL-METHODOLOGY.md) · [Decisiones de diseño](ARCHITECTURE-DECISIONS.md) · [Componentes Terraform](terraform/README.md) · [Vista general](architecture/diagrams/local-flow.png)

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

<details>
<summary><b>Problema, decisiones y entregables</b></summary>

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

</details>

## Pruébala

Compara escenarios de costo en el panel local. La comparación en AWS usó datos ficticios en una prueba independiente.

<details>
<summary><b>Reproducir la prueba local paso a paso</b></summary>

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

</details>

## Alcance

[Registro completo de validación](VALIDATION.md) · Cobertura, riesgos y comprobaciones pendientes

<details>
<summary><b>Cobertura, validaciones anteriores y limitaciones</b></summary>

**Esto es una demostración con datos ficticios.** Los recursos, precios y resultados son ejemplos. No provienen de un cliente y este repositorio no presenta ahorros obtenidos.

**Qué se validó.** El 25 de diciembre de 2026, GitHub Actions aprobó:

- [47 pruebas de Python y siete de Terraform](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879722), estas últimas con un proveedor AWS simulado, y la demostración completa.
- La instalación en Linux con `install.sh`, hasta comprobar que el panel responde.
- [El análisis de secretos y de vulnerabilidades](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/runs/51781879742) en las dependencias.

Las mismas comprobaciones se ejecutan en cada cambio.

**Qué sigue pendiente.** Checkov, un analizador de seguridad para Terraform, registra 100 comprobaciones aprobadas y [20 fallidas](docs/SCAN-FINDINGS.md), explicadas una por una. La comprobación automática las muestra todas y falla si aparece otra.

**Qué no se ha probado en AWS**

- Una factura real ni datos reales de costos de AWS.
- El componente 04, presupuestos y anomalías de costo.
- La herramienta conectada a AWS. Los componentes de Terraform no forman todavía una aplicación completa.

**Otros límites**

- Los costos cubiertos no equivalen a una factura completa. Revisa la [matriz de cobertura](docs/RESOURCE-COVERAGE.md).
- No importa archivos de facturación de AWS (CUR o Parquet) ni incluye un catálogo completo de precios.
- Las aprobaciones y los nombres de revisores son simulados. No hay inicio de sesión ni roles reales.
- El panel es de solo lectura.

**Costos y seguridad.** Ejecutarla en tu computador no genera cargos de AWS, y las operaciones en la nube están bloqueadas. Trata los archivos y propuestas como confidenciales: el filtro oculta valores por el nombre del campo y puede pasar por alto un secreto. Ningún cálculo garantiza un ahorro. Un cambio real exige revisar rendimiento, seguridad y riesgo de reemplazo. [Seguridad](SECURITY.md)

</details>

## Contacto

Elige una carga de trabajo e indica un rango de costo y el cambio que quieres evaluar.

**[Solicitar una revisión](https://griffin-it-consulting.github.io/?lang=es#contacto)** · [Email](mailto:emanuelgm1998@gmail.com)

[Piloto propuesto](COMMERCIAL-BRIEF.es.md) · [Comparar soluciones](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md) · [Versión 0.1.0 (preliminar)](https://github.com/griffin-it-consulting/aws-intelligent-finops/releases/tag/v0.1.0-development)

**Licencia.** [Solo evaluación](LICENSE). Puedes leer el código y probarlo para evaluarlo. El uso comercial, el uso en producción y la redistribución requieren un acuerdo escrito con el autor. No es una licencia de código abierto.

Alcance, precio y soporte se acuerdan por separado. Este repositorio no incluye un servicio gestionado ni un acuerdo de nivel de servicio (SLA). El proyecto es independiente y no está afiliado a AWS ni avalado por AWS.

## Autor

**Emanuel G.Michea** · [GitHub](https://github.com/griffin-it-consulting) · [LinkedIn](https://www.linkedin.com/in/emanuel-g-michea-b6b202449/) · [Griffin IT Consulting](https://griffin-it-consulting.github.io/?lang=es)

<p>
<a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/aws-developer.png" alt="" height="30" align="middle">&nbsp; AWS Certified Developer – Associate</a><br>
<a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/security-plus.png" alt="" height="30" align="middle">&nbsp; CompTIA Security+ ce</a><br>
<a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/amd-rocm-associate.png" alt="" height="30" align="middle">&nbsp; AMD ROCm Certified Associate</a>
</p>

<p>
<a href="https://www.credly.com/users/emanuel-gonzalez-michea/badges/credly"><img src="assets/credly.png" alt="Credly by Pearson" height="17" align="middle"></a>
</p>

---

<div align="center">

[05 · Cloud Security & CSPM](https://github.com/griffin-it-consulting/aws-cloud-security-platform/blob/main/README.es.md) &nbsp; → &nbsp; **06 / 07** &nbsp; → &nbsp; [07 · Business Automation](https://github.com/griffin-it-consulting/aws-ai-business-automation/blob/main/README.es.md)

</div>
