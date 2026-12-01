# aactclinica

<!-- badges: start -->
<!-- badges: end -->

Este paquete contiene una simple función original que muestra la cantidad de ensayos clínicos (de la base de datos de AACT) realizados en cada país por año (textual y gráficamente), al consultar las tablas ctgov.studies y ctgov.countries

## Instalación

Puede instalar este paquete desde [GitHub](https://github.com/) mediante:

``` r
# install.packages("pak")
pak::pak("blanca-beland/aactclinica")
```

## Cómo utilizar

Primero de todo, debe sustituir 'AACT_USER' y 'AACT_PASSWORD' dentro del código del paquete por sus propias credenciales. Puede consultarlas al iniciar sesión en 'https://aact.ctti-clinicaltrials.org/', en la sección 'Database Access' de los ajustes. Puede guardarlas en el archivo .Renviron como AACT_USER=usuario y AACT_PASSWORD=contraseña (en líneas sepparadas)

Al llamar la función, recuerde que debe nombrar el país que desee consultar en inglés, ya que está consultando una base de datos estadounidense.

``` r
library(aactclinica)
mi_funcion("Spain")
mi_funcion("Paraguay")
#ejemplo incorrecto:
mi_funcion("España")
```

