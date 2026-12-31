<img src="assets/banner.es.png" alt="Griffin IT Consulting™ · SERIE AWS 06 / 07 · Intelligent FinOps · Costos de Terraform · Prueba parcial en AWS · Emanuel G. Michea" width="100%">

# Revisión de costos de Terraform antes de aplicar

[English](README.md) · [![Pruebas](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml/badge.svg?branch=main)](https://github.com/griffin-it-consulting/aws-intelligent-finops/actions/workflows/local-validation.yml)

1. **Problema:** el costo de un cambio en Terraform suele verse cuando llega la factura.
2. **Qué construí:** una herramienta local que lee el código, estima el costo y propone un cambio para que alguien lo revise.
3. **Tecnologías:** Python, Terraform, Athena, DynamoDB, SQS y CloudFront.
4. **Resultado:** 47 pruebas de Python superadas. En AWS, una consulta devolvió los USD 146 ficticios esperados.
5. **Límite:** no se ha usado con una factura real y la herramienta todavía no se conecta a AWS. **No demuestra ahorros.**

## Empieza por la demostración

![Panel local con costos ficticios](assets/dashboard.png)

El ejemplo compara un servidor ficticio de USD 146 al mes con uno más pequeño de USD 73. Son precios de muestra: la diferencia ilustra el cálculo, no un ahorro logrado.

```bash
git clone https://github.com/griffin-it-consulting/aws-intelligent-finops.git
cd aws-intelligent-finops
bash scripts/install.sh
.venv/bin/python -m finops_platform dashboard
```

Abre `http://127.0.0.1:8790`. No necesita cuenta de AWS. [En Windows](docs/DETALLES.es.md#pruébala)

<a id="arquitectura"></a>

## Dos partes que aún no están unidas

![El estimador local y las pruebas en AWS son independientes. Athena consultó datos ficticios, CloudFront sirvió contenido de S3 y la alarma de cola se configuró por separado.](assets/architecture-es.svg)

Los USD 146 provienen de datos de prueba. La herramienta local no lee facturas de AWS ni publica cambios en el panel.

[Ampliar diagrama](assets/architecture-es.svg) · [Detalle técnico](architecture/diagrams/local-flow.svg) · [Implementación](terraform/README.md) · [AWS Architecture Icons](https://aws.amazon.com/architecture/icons/)

<a id="probada-en-aws"></a>

## Probada en AWS

El 26 de diciembre de 2026 desplegué por separado 6 de los 7 componentes, con datos ficticios. Se crearon 36 recursos y se borraron los 36. [Registro](VALIDATION.md#aws-test--2026-12-26)

[![Conciliación de costos en AWS](assets/evidence-1920/01-despliegue-y-pruebas.png)](assets/evidence-full-hd/01-despliegue-y-pruebas.png)

[Full HD · 1920 × 1080](assets/evidence-full-hd/01-despliegue-y-pruebas.png) · [Sin márgenes](assets/evidence-1920/01-despliegue-y-pruebas.png) · [Original](assets/aws-test/01-despliegue-y-pruebas.png) · [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png)

<details>
<summary>Ver las 5 capturas y sus resoluciones</summary>

Las ampliaciones conservan el contenido original. La versión Full HD añade márgenes para evitar recortes.

| Captura | Full HD | Sin márgenes | Original | 4K |
| --- | --- | --- | --- | --- |
| 01 · Conciliación de costos en AWS | [Full HD](assets/evidence-full-hd/01-despliegue-y-pruebas.png) | [1920 × 1111](assets/evidence-1920/01-despliegue-y-pruebas.png) | [Original](assets/aws-test/01-despliegue-y-pruebas.png) | [4K](assets/aws-test-4k/01-despliegue-y-pruebas.png) |
| 02 · Importe guardado en DynamoDB | [Full HD](assets/evidence-full-hd/04-datos-dynamodb.png) | [1920 × 1111](assets/evidence-1920/04-datos-dynamodb.png) | [Original](assets/aws-test/04-datos-dynamodb.png) | [4K](assets/aws-test-4k/04-datos-dynamodb.png) |
| 03 · Almacenamiento en S3 | [Full HD](assets/evidence-full-hd/03-buckets.png) | [1920 × 1111](assets/evidence-1920/03-buckets.png) | [Original](assets/aws-test/03-buckets.png) | [4K](assets/aws-test-4k/03-buckets.png) |
| 04 · Distribución de CloudFront | [Full HD](assets/evidence-full-hd/05-cloudfront.png) | [1920 × 1111](assets/evidence-1920/05-cloudfront.png) | [Original](assets/aws-test/05-cloudfront.png) | [4K](assets/aws-test-4k/05-cloudfront.png) |
| 05 · Eliminación de recursos | [Full HD](assets/evidence-full-hd/06-eliminado-y-comprobado.png) | [1920 × 1111](assets/evidence-1920/06-eliminado-y-comprobado.png) | [Original](assets/aws-test/06-eliminado-y-comprobado.png) | [4K](assets/aws-test-4k/06-eliminado-y-comprobado.png) |

[Archivo de pruebas](docs/DETALLES.es.md#aws-4k)

</details>

**El monitor de anomalías falló**, porque la cuenta ya tenía uno. El código ahora puede reutilizarlo. Al revisar esa corrección encontré otro error: un valor vacío se tomaba como un monitor existente y no se creaba nada. Cinco pruebas simuladas cubren ambos casos. Falta confirmarlo en AWS.

## Decisiones

| Decisión | Motivo |
| --- | --- |
| Un precio desconocido queda como desconocido | Un cero parecería gratis y falsearía el total |
| Nunca se ejecuta el código que se analiza | Un repositorio ajeno puede incluir proveedores o módulos dañinos |
| La propuesta queda unida al hash del archivo | Si el archivo cambia después del análisis, la propuesta deja de valer |

## Próximos pasos

- Confirmar en AWS el monitor de anomalías, en una cuenta que ya tenga uno.
- Leer una exportación real de costos, sin publicarla.
- Conectar el análisis local con el almacenamiento en AWS.

Quedan [16 hallazgos de Checkov justificados](docs/SCAN-FINDINGS.md), cuatro menos que antes.

[Detalle](docs/DETALLES.es.md) · [Método de cálculo](FINANCIAL-METHODOLOGY.md) · [Recursos que reconoce](docs/RESOURCE-COVERAGE.md) · [Seguridad](SECURITY.md)

[Licencia de evaluación](LICENSE)

---

<a name="credenciales"></a>
<p>
  <strong>Emanuel G. Michea</strong> &nbsp;·&nbsp; <sub>Cloud Engineer</sub><br>
  <sub>
    <a href="https://www.credly.com/badges/c7b45e88-75bf-41cf-9637-da95e00c4543"><img src="assets/credentials/aws-developer-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AWS Certified Developer – Associate</a><br>
    <a href="https://www.credly.com/badges/896d0fff-96f8-4eb8-8428-bc3d9430b7ce"><img src="assets/credentials/comptia-security-plus.png" height="30" width="30" align="middle" alt="">&nbsp;CompTIA Security+ ce</a><br>
    <a href="https://www.credly.com/badges/f972389d-ac86-4ac6-8838-763461348dc6"><img src="assets/credentials/amd-rocm-associate.png" height="30" width="30" align="middle" alt="">&nbsp;AMD ROCm Certified Associate</a>
  </sub>
</p>
<p>
  <sub><a href="https://www.linkedin.com/in/emanuel-g-michea-b6b202449/"><img src="assets/credentials/linkedin.svg" height="22" width="22" align="middle" alt="">&nbsp;LinkedIn</a>&nbsp;&nbsp;&nbsp;<a href="mailto:emanuelgm1998@gmail.com"><img src="assets/credentials/email.svg" height="19" width="19" align="middle" alt="">&nbsp;Correo</a></sub>
</p>
