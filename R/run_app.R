#' Run the Elicitation Wizard Shiny App
#'
#' Launches the LLM-based Bayesian prior elicitation wizard.
#'
#' @param ... Arguments passed to \code{\link[shiny]{runApp}}.
#' @return No return value, called for side effects. Launches a Shiny application in the user's default web browser or the RStudio View pane.
#' @export
#' @examples
#' if (interactive()){
#' run_elicitation()
#' }
run_elicitation <- function(...) {
  app_dir <- system.file("app", package = "ElicitationWizard")
  if (app_dir == "") stop("Could not find app directory. Try re-installing the package.")
  shiny::runApp(app_dir, ...)
}
