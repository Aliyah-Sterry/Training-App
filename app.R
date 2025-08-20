library(shiny)
library(shinyWidgets)
library(rmarkdown) 
library(bs4Dash)
library(ggplot2)
library(bslib)
library(plotly)
library(DT) 
library(dplyr)
library(lubridate)
library(shinyjs)
library(shinyBS)
library(scales)
library(shinyFeedback)
shinyjs::useShinyjs()


#source("supabase_functions.R", chdir = TRUE)  # Load Supabase helpers
source("modules/introModule.R")
source("modules/measurementModule.R")
source("modules/caseStudiesModule.R")
source("modules/module11Module.R")
source("modules/module13Module.R")
source("modules/module14Module.R")




# Define a custom theme using bslib
my_theme <- bs_theme(
  bg = "#202123", 
  fg = "#E1E1E1", 
  primary = "#EA80FC", 
  info = "#17a2b8",
  secondary = "#0137A6",
  base_font = font_google("Nunito Sans"),
  heading_font = font_google("Nunito Sans"),
  code_font = font_google("Nunito Sans"),
  navbar_bg = "#333333",  
  navbar_fg = "#ffffff"  
)

# Define the UI
ui <- dashboardPage(
  title = "KAFS Digital Training Module",
  freshTheme = my_theme,
  dark = NULL,
  help = NULL,
  fullscreen = FALSE,
  scrollToTop = TRUE,
  dashboardHeader(
    disable = TRUE,
    fixed = FALSE,
    sidebarIcon = NULL
  ),
  dashboardSidebar(
    div(class = "logos",
        img(src = "images/kenbright.png", class = "ira-logo") 
    ),
  tags$div(
    class = "menu-container", 
    sidebarMenu(
      id = "sidebar", 
      # top‐level items
      menuItem("Introduction",  tabName = "intro",  icon = icon("info-circle")),
      menuItem("Training Links",  tabName = "measurement",  icon = icon("link"),
        menuSubItem(" | QAS Reports and Policies",  tabName = "module11", icon = icon("link")),
        menuSubItem(" | Training Manuals",  tabName = "module13", icon = icon("link")),
        menuSubItem(" | Training Links",  tabName = "module14", icon = icon("link")),
        menuSubItem(" | Client-Folder Saving Format",  tabName = "module15", icon = icon("link"))
      ),
      # grouped KAFS Training Modules
      menuItem("Training Modules", icon = icon("th-list"),
        menuSubItem(" | Module 1",  tabName = "module1", icon = icon("book")),
        menuSubItem(" | Module 2",  tabName = "module2", icon = icon("book")),
        menuSubItem(" | Module 3",  tabName = "module3", icon = icon("book")),
        menuSubItem(" | Module 4",  tabName = "module4", icon = icon("book")),
        menuSubItem(" | Module 5",  tabName = "module5", icon = icon("book")),
        menuSubItem(" | Module 6",  tabName = "module6", icon = icon("book")),
        menuSubItem(" | Module 7",  tabName = "module7", icon = icon("book")),
        menuSubItem(" | Module 8",  tabName = "module8", icon = icon("book"))
      )
      # final item
      # menuItem("Case Studies", tabName = "cases", icon = icon("book-open"))
    )
  )

    # div(class = "sidebar-footer",
    #     img(src = "images/kenbright.png")
    # )
  ), 
  dashboardBody(
    shinyFeedback::useShinyFeedback(),
    shinyjs::useShinyjs(),
    tags$head(
      includeCSS("www/css/intro.css"),
      includeCSS("www/css/media_queries.css"),
      includeCSS("www/css/custom_styles.css"),
      includeCSS("www/css/measurement.css"),
      includeCSS("www/css/module1.css"), 
      includeCSS("www/css/module2.css"),
      includeCSS("www/css/module3.css"),
      includeCSS("www/css/module4.css"),
      includeCSS("www/css/module5.css"),
      includeCSS("www/css/module6.css"),
      includeCSS("www/css/module7.css"),      
      includeCSS("www/css/module9.css"),  
      includeCSS("www/css/module11.css"),  
      includeCSS("www/css/module13.css"), 
      includeCSS("www/css/module14.css"),
      tags$script(src = "js/custom.js"),
      tags$link(rel = "shortcut icon", href = "favicon/kenbright.ico", type = "image/x-icon"),
      tags$link(
        href = "https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;700&display=swap", 
        rel = "stylesheet")
    ),
    tabItems(
      tabItem(tabName = "intro", IFRS17TrainingIntroUI("intro")),
      tabItem(tabName = "measurement", IFRS17MeasurementUI("measurement")),
      # tabItem(tabName = "cases", IFRS17CaseStudiesUI("cases")),

      # Additional Modules 2–16
      
      tabItem(tabName = "module11",    IFRS17Module11UI("module11")),
      tabItem(tabName = "module13",    IFRS17Module13UI("module13")),
      tabItem(tabName = "module14",    IFRS17Module14UI("module14"))
    ),
    div(
      class = "app-footer",
      style = "text-align: center; padding: 10px; color: #bbb; font-size: 14px;",
      tags$span("Powered by "),
      tags$img(src = "images/kenbright.png", style = "height: 25px; vertical-align: middle; margin-left: 5px;")
    )
  )
)

# Define the server logic
server <- function(input, output, session) {

  # This now captures the Intro navigation event
  intro_nav <- IFRS17TrainingIntroServer("intro")
  
  # When the user clicks “Next: Measurement Models”, jump the sidebar
  observeEvent(intro_nav(), {
    updateTabItems(
      session,            # THIS session is the **root** session
      inputId   = "sidebar",
      selected  = "measurement"
    )
  })


  # This captures the Measurement navigation event
  measurement_nav <- IFRS17MeasurementServer("measurement")

  # When the user clicks “Next: Module 1 - Introduction to IFRS 17”, jump the sidebar 
  observeEvent(measurement_nav(), {
    updateTabItems(
      session,            # THIS session is the **root** session
      inputId   = "sidebar",
      selected  = "module1"
    )
  })

 

}

# Run the Shiny app
shinyApp(ui, server)  






