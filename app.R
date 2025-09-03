library(shiny)
library(shinyWidgets)
library(rmarkdown) 
library(bs4Dash)
library(ggplot2)
library(plotly)
library(DT) 
library(dplyr)
library(lubridate)
library(shinyjs)
library(shinyBS)
library(scales)
library(shinyFeedback)
library(bslib)  # for accordion

shinyjs::useShinyjs()

# ---- SOURCE MODULES ----
source("modules/introModule.R")
source("modules/qas_reports_and_policies.R")
source("modules/IFRS17.R")
source("modules/trainingLinks.R")
source("modules/clientFolder.R")
source("modules/week_1.R")

# ---- UI ----
ui <- bs4DashPage(
  title = "KAFS Digital Training Module",
  fullscreen = FALSE,
  scrollToTop = TRUE,

  # ---- HEADER ----
  header = bs4DashNavbar(
    skin = "dark",
    status = "primary",
    rightUi = tagList(
      tags$li(
        class = "dropdown",
        tags$button(
          id = "theme-toggle",
          class = "btn btn-light",
          "🌙 / ☀️"
        )
      )
    )
  ),

  # ---- SIDEBAR ----
  sidebar = bs4DashSidebar(
    skin = "dark",
    status = "primary",
    brandColor = "primary",
    title = "Menu",
    collapsed = FALSE,
    collapsible = TRUE,

    div(
      class = "sidebar-logo",
      img(
        src = "images/kenbright.png",
        class = "sidebar-logo-img",
        style = "max-width: 70%; margin: 15px auto; display: block;"
      )
    ),

    sidebarMenu(
      id = "sidebar",
      menuItem("Introduction", tabName = "intro", icon = icon("info-circle")),

      menuItem("Resources", tabName = "resources", icon = icon("link"),
        menuSubItem(" | QAS Reports and Policies", tabName = "qas_reports_and_policies", icon = icon("link")),
        menuSubItem(" | IFRS 17", tabName = "IFRS17", icon = icon("link")),
        menuSubItem(" | Training Links", tabName = "trainingLinks", icon = icon("link")),
        menuSubItem(" | File Saving Format", tabName = "clientFolder", icon = icon("link"))
      ),

      menuItem("Training Modules", icon = icon("th-list"),
        menuSubItem(" | Week 1", tabName = "week_1", icon = icon("book")),
        menuSubItem(" | Week 2", tabName = "module2", icon = icon("book")),
        menuSubItem(" | Week 3", tabName = "module3", icon = icon("book")),
        menuSubItem(" | Week 4", tabName = "module4", icon = icon("book")),
        menuSubItem(" | Week 5", tabName = "module5", icon = icon("book")),
        menuSubItem(" | Week 6", tabName = "module6", icon = icon("book")),
        menuSubItem(" | Week 7", tabName = "module7", icon = icon("book")),
        menuSubItem(" | Week 8", tabName = "module8", icon = icon("book"))
      )
    )
  ),

  # ---- BODY ----
  body = bs4DashBody(
    shinyFeedback::useShinyFeedback(),
    shinyjs::useShinyjs(),

    tags$head(
      includeCSS("www/css/intro.css"),
      includeCSS("www/css/media_queries.css"),
      includeCSS("www/css/custom_styles.css"),
      includeCSS("www/css/qas_reports_and_policies.css"),  
      includeCSS("www/css/trainManual.css"), 
      includeCSS("www/css/trainingLinks.css"),
      tags$script(src = "js/custom.js"),
      tags$link(rel = "shortcut icon", href = "favicon/kenbright.ico", type = "image/x-icon"),
      tags$link(
        href = "https://fonts.googleapis.com/css2?family=Nunito+Sans:wght@400;700&display=swap", 
        rel = "stylesheet"),

      # ---- THEME VARIABLES ----
      tags$style(HTML("
        :root {
          --bg-color: #ffffff;
          --text-color: #222222;
          --sidebar-bg: #0137A6;
          --sidebar-text: #ffffff;
          --card-bg: #f5f7fa;
          --header-bg: #D9E1F2;
          --accent-color: #0137A6;
        }

        [data-theme='dark'] {
          --bg-color: #1a1a40;
          --text-color: #E1E1E1;
          --sidebar-bg: #0d0d2b;
          --sidebar-text: #cdb4db;
          --card-bg: #2a2a4f;
          --header-bg: #240046;
          --accent-color: #9b5de5;
        }

        body, .content-wrapper, .main-footer {
          background-color: var(--bg-color) !important;
          color: var(--text-color) !important;
          font-family: 'Nunito Sans', sans-serif;
        }

        .main-header, .navbar, .brand-link {
          background-color: var(--header-bg) !important;
          color: var(--text-color) !important;
          border-bottom: 2px solid var(--accent-color) !important;
        }

        .main-sidebar {
          background-color: var(--sidebar-bg) !important;
          color: var(--sidebar-text) !important;
        }

        .nav-sidebar .nav-link, .sidebar .nav-link {
          color: var(--sidebar-text) !important;
        }

        .nav-sidebar .nav-link.active, .nav-sidebar .nav-link:hover {
          background-color: #0137A6 !important;
          color: #ffffff !important;
        }

        .btn-primary, .bg-primary, .navbar-dark {
          background-color: var(--accent-color) !important;
          border-color: var(--accent-color) !important;
        }

        .card, .info-box {
          background-color: var(--card-bg) !important;
          color: var(--text-color) !important;
        }

        .pulse-button {
          animation: pulseGlow 2s infinite;
          border-radius: 10px;
        }

        @keyframes pulseGlow {
          0% { box-shadow: 0 0 0px var(--accent-color); }
          50% { box-shadow: 0 0 15px var(--accent-color); }
          100% { box-shadow: 0 0 0px var(--accent-color); }
        }
      ")),

      # ---- THEME TOGGLE JS ----
      tags$script(HTML("
        document.addEventListener('DOMContentLoaded', function() {
          const toggle = document.getElementById('theme-toggle');
          if(toggle){
            toggle.addEventListener('click', function() {
              const currentTheme = document.documentElement.getAttribute('data-theme');
              document.documentElement.setAttribute('data-theme',
                currentTheme === 'dark' ? 'light' : 'dark');
            });
          }
        });
      ")),

      # ---- DEFAULT TO DARK MODE ----
      tags$script(HTML("document.documentElement.setAttribute('data-theme','dark');"))
    ),

    tabItems(
      tabItem(tabName = "intro", IntroModuleUI("intro")),
      tabItem(tabName = "qas_reports_and_policies", QASUI("qas_reports_and_policies")),
      tabItem(tabName = "IFRS17", trainManualUI("IFRS17")),
      tabItem(tabName = "trainingLinks", trainingLinksUI("trainingLinks")),
      tabItem(tabName = "clientFolder", clientFolderUI("clientFolder")),
      tabItem(tabName = "week_1", Week1UI("week_1"))
      # tabItem(tabName = "week_2", Week2UI("week_2")),
      # tabItem(tabName = "week_3", Week3UI("week_3")),
      # tabItem(tabName = "week_4", Week4UI("week_4")),
      # tabItem(tabName = "week_5", Week5UI("week_5")),
      # tabItem(tabName = "week_6", Week6UI("week_6")),
      # tabItem(tabName = "week_7", Week7UI("week_7")),
      # tabItem(tabName = "week_8", Week8UI("week_8"))
    ),

    div(
      class = "app-footer",
      style = "text-align: center; padding: 10px; color: #bbb; font-size: 14px;",
      tags$span("Powered by "),
      tags$img(src = "images/kenbright.png", style = "height: 25px; vertical-align: middle; margin-left: 5px;"),
      tags$span(" AI")
    )
  )
)

# ---- SERVER ----
server <- function(input, output, session) {
  intro_nav <- IntroModuleServer("intro")
  trainingLinksServer("trainingLinks")
  Week1Server("week_1")

  observeEvent(intro_nav(), {
    updateTabItems(session, inputId = "sidebar", selected = "qas_reports_and_policies")
  })
}

# ---- RUN APP ----
shinyApp(ui, server)