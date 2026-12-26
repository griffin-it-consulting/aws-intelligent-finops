# AWS Intelligent FinOps — piloto propuesto

[English](COMMERCIAL-BRIEF.md) · [Ver la demostración](README.es.md) · [Comparar las demostraciones AWS](https://github.com/griffin-it-consulting/griffin-it-consulting/blob/main/SOLUTIONS.es.md)

Para equipos de tecnología y finanzas que tienen una idea para gastar menos en AWS y necesitan saber si vale la pena.

## Qué decides con el piloto

**¿Este cambio se paga solo, o cuesta más de lo que ahorra?**

1. Elegimos un solo cambio, por ejemplo, un servidor más pequeño.
2. Anotamos el costo actual, el uso, la región y la fecha de cada precio.
3. Comparamos escenarios con los costos recurrentes y de implementación.
4. Preparamos el cambio en Terraform como propuesta aparte, sin tocar el original.

## Qué recibes

| Entregable | Está completo cuando |
| --- | --- |
| Registro de supuestos | Cada cifra indica de dónde sale, y lo desconocido está marcado |
| Comparación de escenarios | Finanzas y tecnología pueden repetir el cálculo y obtener lo mismo |
| Propuesta de cambio | La diferencia exacta está lista para que tu equipo la revise |

Son entregables propuestos. El alcance final, el precio y los plazos se acuerdan por escrito antes de empezar.

## Qué necesito de ti

- El código Terraform del recurso, sin datos confidenciales.
- El costo actual y las métricas de uso que tengas.
- La persona que decide.

No envíes contraseñas, claves de acceso ni datos de clientes. Tú conservas el control de tus cuentas y autorizas cada cambio.

## Qué está probado y qué no

El cálculo, el informe y la propuesta funcionan en local con datos ficticios, y 47 pruebas de Python pasan en GitHub Actions. Seis de los siete componentes de Terraform se desplegaron una vez en una cuenta de AWS del autor, se probaron con datos ficticios y se eliminaron. La herramienta no se ha conectado a una factura real. Checkov mantiene [20 hallazgos documentados](docs/SCAN-FINDINGS.md) en los componentes de Terraform. [Registro de validación](VALIDATION.md)

## Qué queda fuera

La importación automática de facturas, un catálogo completo de precios y la aplicación del cambio en tu cuenta. Revisa la [matriz de cobertura](docs/RESOURCE-COVERAGE.md) antes de elegir el recurso.

El piloto no garantiza ahorros ni el cumplimiento de una norma, y no incluye soporte continuo ni un acuerdo de nivel de servicio (SLA). Los cargos de AWS y de otros proveedores son del dueño de la cuenta. El uso comercial del código requiere un acuerdo aparte.

## Siguiente paso

[Contacta a Emanuel González Michea](https://www.linkedin.com/in/emanuel-gonzalez-michea/) e indica qué gasto te preocupa, qué datos de costos tienes y quién toma la decisión.
