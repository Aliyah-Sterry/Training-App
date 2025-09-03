Week1UI <- function(id) {
  ns <- NS(id)

  tagList(
    useShinyjs(),
    useShinyFeedback(),

    # Deep & Dreamy Styling
    tags$style(HTML("
      body {
        background: linear-gradient(135deg, #240046, #0137A6);
        font-family: 'Segoe UI', sans-serif;
        color: #fff;
      }

      .week1-heading {
        text-align: center;
        font-size: 3em;
        font-weight: bold;
        margin-top: 30px;
        margin-bottom: 10px;
        background: linear-gradient(90deg, #9b5de5, #240046);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        animation: fadeInDown 1s ease-in-out;
      }

      .subheading {
        text-align: center;
        font-size: 1.4em;
        margin-bottom: 30px;
        color: #d9e1f2;
        animation: fadeInUp 1.2s ease-in-out;
      }

      .hero-img {
        display: block;
        margin: 0 auto 20px;
        max-width: 300px;
        animation: fadeInUp 1.5s ease-in-out;
      }

      .week1-card {
        border-radius: 20px;
        padding: 25px;
        margin: 25px auto;
        max-width: 950px;
        box-shadow: 0px 8px 25px rgba(0,0,0,0.2);
        background-color: rgba(255,255,255,0.05);
        animation: fadeIn 1.5s ease-in-out;
      }

      .cleaning-card {
        background: linear-gradient(135deg, #0137A6, #240046);
        color: #fff;
      }

      .freqsev-card {
        background: linear-gradient(135deg, #f7971e, #ffd200);
        color: #222;
      }

      .section-title {
        font-size: 1.6em;
        font-weight: bold;
        margin-top: 30px;
        margin-bottom: 15px;
        color: #d9e1f2;
        animation: fadeInUp 1s ease-in-out;
      }

      .download-list li {
        margin-bottom: 12px;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }

      .pulse-button {
        animation: pulseGlow 2s infinite;
        border-radius: 10px;
      }

      @keyframes fadeInDown {
        0% { opacity: 0; transform: translateY(-30px); }
        100% { opacity: 1; transform: translateY(0); }
      }

      @keyframes fadeInUp {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
      }

      @keyframes fadeIn {
        0% { opacity: 0; }
        100% { opacity: 1; }
      }

      @keyframes pulseGlow {
        0% { box-shadow: 0 0 0px #9b5de5; }
        50% { box-shadow: 0 0 15px #9b5de5; }
        100% { box-shadow: 0 0 0px #9b5de5; }
      }
    ")),

    div(class = "week1-heading", "WELCOME TO WEEK 1"),
    div(class = "subheading", "Data Checks and Cleaning"),
    img(src = "images/week1_hero.jpg", class = "hero-img"),

    uiOutput(ns("progress_bar")),

    accordion(id = ns("week1_sections"), open = c("Objectives", "Training", "Frequency", "Submission"),

      accordion_panel("Objectives", value = "Objectives",
        div(class = "section-title", "🎯 Your Objectives"),
        div(class = "week1-card",
          div("Check them off as you progress!", style="margin-bottom:10px;"),
          div(class="custom-checkbox", checkboxInput(ns("obj1"), NULL, FALSE), span("📂 Understand premium and claims dataset structures")),
          div(class="custom-checkbox", checkboxInput(ns("obj2"), NULL, FALSE), span("🧹 Perform basic data cleaning and validation checks")),
          div(class="custom-checkbox", checkboxInput(ns("obj3"), NULL, FALSE), span("📊 Calculate claim frequency and severity")),
          div(class="custom-checkbox", checkboxInput(ns("obj4"), NULL, FALSE), span("🔍 Interpret results and identify insights"))
        )
      ),

      accordion_panel("Training Content", value = "Training",
        div(class = "section-title", "🧼 Premium & Claims Data Checks"),
        div(class = "week1-card cleaning-card",
          p("Raw premium data usually contains multiple columns and records that must be cleaned before it can be used for calculations, reporting or performance analysis. Data cleaning ensures accuracy, consistency and reliability of the information."),
          br(),
          p("The process involves:"),
          tags$ul(
            tags$li("· Identifying and organizing raw data into their respective columns."),
            tags$li("· Removing blanks and ensuring uniformity across all entries."),
            tags$li("· Validating policy numbers and dates, with checks to eliminate duplicates and ensure accuracy."),
            tags$li("· Reviewing start and end dates to confirm they are logical and consistent."),
            tags$li("· Checking net and gross premiums to detect discrepancies or unusual entries."),
            tags$li("· Raising data queries in a designated query sheet whenever inconsistencies or errors are found.")
          ),
          br(),
          div(class = "section-title", "📎 Downloadable Premium Documents"),
          tags$ul(class = "download-list",
            tags$li(tags$span("📄 Premium Register Dec 2024"), downloadButton(ns("premium_register"), "Download", class = "btn btn-outline-light btn-sm")),
            tags$li(tags$span("📄 Premium Cleanup Template"), downloadButton(ns("premium_cleanup"), "Download", class = "btn btn-outline-light btn-sm"))
          ),
          br(),
          div(class = "section-title", "📋 Claims Data Checks"),
          p("Claims data can sometimes have mistakes, missing details, or duplicates. Doing checks and cleanup helps make sure the information is accurate, clear, and useful for reporting and decision-making."),
          br(),
          p("Checks involve:"),
          tags$ul(
            tags$li("· Copy the raw data in a new sheet for clean up."),
            tags$li("· Link the two sheets using the sequence function."),
            tags$li("· Conduct checks for the loss and report date formatting."),
            tags$li("· Check whether the totals for gross and net amount outstanding in your working sheet is equal to the ones in the raw data."),
            tags$li("· Check for blanks.")
          ),
          br(),
          div(class = "section-title", "📎 Downloadable Claims Documents"),
          tags$ul(class = "download-list",
            tags$li(tags$span("📄 Claims Outstanding Report"), downloadButton(ns("claims_outstanding"), "Download", class = "btn btn-outline-light btn-sm")),
            tags$li(tags$span("📄 Claims Paid Report"), downloadButton(ns("claims_paid"), "Download", class = "btn btn-outline-light btn-sm")),
            tags$li(tags$span("📄 Claims Recoveries Report"), downloadButton(ns("claims_recoveries"), "Download", class = "btn btn-outline-light btn-sm"))
          )
        )
      ),

      accordion_panel("Frequency & Severity", value = "Frequency",
        div(class = "section-title", "📈 Frequency & Severity"),
        div(class = "week1-card freqsev-card",
          p("Frequency measures how often claims occur within a given exposure period, while severity reflects the average size of those claims. These metrics are foundational in pricing, reserving, and risk assessment. You’ll calculate frequency as the number of claims per exposure unit, and severity as the average claim amount. Together, they help quantify the insurer’s risk profile."),
          br(),
          div(class = "section-title", "📎 Downloadable Template"),
          downloadButton(ns("freqsev_download"), "Download Frequency & Severity Template", class = "btn btn-outline-dark btn-sm")
        )
      ),

      accordion_panel("Submission Portal", value = "Submission",
        div(class = "section-title", "📤 Submission Portal"),
        div(class = "week1-card",
          fileInput(ns("upload"), "Upload your finalised Excel documents", accept = ".xlsx"),
          br(),
          actionButton(ns("submit_btn"), "🚀 Submit for Review", class = "btn btn-success btn-lg pulse-button")
        )
      )
    ),

    div(style = "text-align: center; margin-top: 30px;",
      actionButton(ns("mcq_page"), "📝 Take the Quiz", class = "btn btn-primary btn-lg pulse-button")
    )
  )
}

