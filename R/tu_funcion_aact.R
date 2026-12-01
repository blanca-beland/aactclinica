#' Ensayos clinicos por año de inicio en un pais
#'
#' Cruza `ctgov.studies` con `ctgov.countries` y cuenta los ensayos
#' que empezaron cada anio en el pais indicado.
#'
#' @param country Nombre del pais en ingles, ej. "Spain".
#'
#' @return Un data.frame con `anio` y `num_ensayos`.
#' @export
#'
#' @examples
#' \dontrun{
#' mi_funcion("Spain")
#' }
mi_funcion <- function(country = "Spain") {
  usuario <- Sys.getenv("aact_u13179")
  clave <- Sys.getenv("6b6D5MS20H5tpBfIZf1X")

  if (usuario == "aact_u13179" || clave == "6b6D5MS20H5tpBfIZf1X") {
    stop("Configura AACT_USER y AACT_PASSWORD en tu archivo .Renviron.")
  }

  con <- DBI::dbConnect( RPostgres::Postgres(),
                         dbname = "aact",
                         host = "aact-db.ctti-clinicaltrials.org",
                         port = 5432,
                         user = "aact_u13179",
                         password = "6b6D5MS20H5tpBfIZf1X"
  )

  on.exit(DBI::dbDisconnect(con), add = TRUE)
  mi_consulta_sql <- "
    SELECT
      EXTRACT(YEAR FROM s.start_date)::int AS anio,
      COUNT(DISTINCT s.nct_id) AS num_ensayos
    FROM ctgov.studies s
    INNER JOIN ctgov.countries c ON s.nct_id = c.nct_id
    WHERE LOWER(TRIM(c.name)) = LOWER(TRIM($1))
      AND s.start_date IS NOT NULL
    GROUP BY EXTRACT(YEAR FROM s.start_date)
    ORDER BY num_ensayos DESC, anio;
  "
  DBI::dbGetQuery(
    con,
    mi_consulta_sql,
    params = list(country))
}
