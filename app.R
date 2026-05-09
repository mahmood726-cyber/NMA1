library(shiny)

ui <- fluidPage(
  titlePanel("NetShinyNMA"),
  tags$p("This repository contains the NetShinyNMA manuscript in MANUSCRIPT.md."),
  tags$p("No executable Shiny implementation is bundled in this repo yet."),
  tags$p("Use the maintained NMA app repos in this portfolio for runnable analysis workflows.")
)

server <- function(input, output, session) {}

shinyApp(ui, server)