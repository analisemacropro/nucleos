#' IPCA/IBGE classifications (December/2019 Quarterly Inflation Report from BCB).
#'
#' A dataset containing sub-item codes and classifications for core
#' inflation exclusion methods.
#'
#' @format A list with 15 numeric vectors.
#' \describe{
#'   \item{monitorados}{tracked items}
#'   \item{servicos}{service sector items}
#'   \item{servicos_subjacente}{items from the underlying service sector}
#'   \item{servicos_ex_subjacente}{ex-underlying service sector items}
#'   \item{servicos_ex_passagem}{services ex-airfare (passagem aérea)}
#'   \item{servicos_intensivos}{labor-intensive services (BCB RI Dec/2013; list in RI Jun/2024, note 12)}
#'   \item{servicos_intensivos_ex_dom}{labor-intensive services ex-domestic workers and labor (RI Jun/2024)}
#'   \item{ex0}{IPCA-EX0 exclusion core items}
#'   \item{ex1}{IPCA-EX1 exclusion core items}
#'   \item{ex2}{IPCA-EX2 exclusion core items}
#'   \item{ex3}{IPCA-EX3 exclusion core items}
#'   \item{smoothed}{IPCA-MS items to smooth}
#'   \item{ex3_servicos}{EX3 Serviços (former "serviços subjacente") components}
#'   \item{ex3_industriais}{EX3 Industriais (former "industriais núcleo") components}
#'   \item{exfe}{IPCA-EX-FE (ex-food and energy) components}
#' }
#' @source \url{https://www.bcb.gov.br/content/ri/relatorioinflacao/201912/ri201912p.pdf} and
#'   BCB Technical Note 57 \url{https://www.bcb.gov.br/content/publicacoes/notastecnicas/NT_57_202512.pdf}
"ipca_classes_2020"

#' IPCA/IBGE classifications (December/2011 Quarterly Inflation Report from BCB).
#'
#' A dataset containing sub-item codes and classifications for core
#' inflation exclusion methods.
#'
#' @format A list with 15 numeric vectors.
#' \describe{
#'   \item{monitorados}{tracked items}
#'   \item{servicos}{service sector items}
#'   \item{servicos_subjacente}{items from the underlying service sector}
#'   \item{servicos_ex_subjacente}{ex-underlying service sector items}
#'   \item{servicos_ex_passagem}{services ex-airfare (passagem aérea)}
#'   \item{servicos_intensivos}{labor-intensive services (BCB RI Dec/2013; list in RI Jun/2024, note 12)}
#'   \item{servicos_intensivos_ex_dom}{labor-intensive services ex-domestic workers and labor (RI Jun/2024)}
#'   \item{ex0}{IPCA-EX0 exclusion core items}
#'   \item{ex1}{IPCA-EX1 exclusion core items}
#'   \item{ex2}{IPCA-EX2 exclusion core items}
#'   \item{ex3}{IPCA-EX3 exclusion core items}
#'   \item{smoothed}{IPCA-MS items to smooth}
#'   \item{ex3_servicos}{EX3 Serviços (former "serviços subjacente") components}
#'   \item{ex3_industriais}{EX3 Industriais (former "industriais núcleo") components}
#'   \item{exfe}{IPCA-EX-FE (ex-food and energy) components}
#' }
#' @source \url{https://www.bcb.gov.br/content/ri/relatorioinflacao/201112/RELINF201112-ri201112b3p.pdf} and
#'   BCB Technical Note 57 \url{https://www.bcb.gov.br/content/publicacoes/notastecnicas/NT_57_202512.pdf}
"ipca_classes_2012"
