Week1UI <- function(id) {
  ns <- NS(id)

  tagList(
    useShinyjs(),
    useShinyFeedback(),

    # Styling
    tags$style(HTML("
      body {
        background: linear-gradient(135deg, #240046, #0137A6, #D9E1F2);
        background-attachment: fixed;
      }

      .week1-heading {
  text-align: center;
  font-size: 2.8em;
  font-weight: bold;
  margin-bottom: 15px;
  background: linear-gradient(90deg, #9b5de5, #240046);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  animation: fadeInDown 1s ease-in-out;
}


      .section-title {
        font-size: 1.6em;
        font-weight: bold;
        margin-top: 30px;
        margin-bottom: 15px;
        color: #fff;
      }
      .sub-section-title {
        font-size: 1.2em;
        font-weight: bold;
        margin-top: 30px;
        margin-bottom: 15px;
        color: #fff;
      }

      .week1-card {
        border-radius: 20px;
        padding: 25px;
        margin: 25px auto;
        max-width: 950px;
        box-shadow: 0px 8px 25px rgba(0,0,0,0.15);
        background-color: rgba(255,255,255,0.05);
        color: #fff;
      }
      .cleaning-card {
  background: linear-gradient(135deg, #0137A6, #240046);
  color: #fff;
}


      .objectives-card {
        background: linear-gradient(135deg, #240046, #9b5de5);
        color: #fff;
      }

      .custom-checkbox {
        display: flex;
        align-items: center;
        margin: 10px 0;
        padding: 10px 15px;
        border-radius: 12px;
        background: rgba(255,255,255,0.15);
      }

      .custom-checkbox input[type='checkbox'] {
        transform: scale(1.5);
        margin-right: 15px;
        cursor: pointer;
      }

      .custom-checkbox span {
        font-size: 1.1em;
      }

      .custom-checkbox input[type='checkbox']:checked + span {
        text-decoration: line-through;
        opacity: 0.6;
      }

      .download-list li {
        margin-bottom: 12px;
        display: flex;
        align-items: center;
        justify-content: space-between;
      }

      .download-list span {
        font-size: 1.1em;
      }

      @keyframes fadeInDown {
        0% { opacity: 0; transform: translateY(-30px); }
        100% { opacity: 1; transform: translateY(0); }
      }
    ")),

    div(class = "week1-heading", "Welcome to Week 1 Training"),

    div(class = "week1-card",
      style = "font-size: 1.2em; max-width: 850px; margin: auto;",
      "Welcome to Week 1 of your actuarial training! This week, we’ll focus on preparing and validating insurance data, calculating key metrics, and interpreting results to uncover insights. You’ll work with premium and claims datasets, clean and structure them, and build a foundation for deeper actuarial analysis."
    ),

    uiOutput(ns("progress_bar")),

    accordion(id = ns("week1_sections"), open = c("Objectives", "Cleaning", "Frequency", "Submission"),

      accordion_panel("", value = "Objectives",
        div(class = "section-title", "🎯 Your Objectives"),
        div(class = "week1-card objectives-card",
          div("Check them off as you progress!", style="margin-bottom:10px;"),
          div(class="custom-checkbox", checkboxInput(ns("obj1"), NULL, FALSE), span("📂 Understand premium and claims dataset structures")),
          div(class="custom-checkbox", checkboxInput(ns("obj2"), NULL, FALSE), span("🧹 Perform basic data cleaning and validation checks")),
          div(class="custom-checkbox", checkboxInput(ns("obj3"), NULL, FALSE), span("📊 Calculate claim frequency and severity")),
          div(class="custom-checkbox", checkboxInput(ns("obj4"), NULL, FALSE), span("🔍 Interpret results and identify insights"))
        )
      ),

      accordion_panel("", value = "Cleaning",
  div(class = "section-title", "🧼 Data Cleaning & Checks"),

  div(class = "week1-card cleaning-card",
    div(style = "background-color: rgba(255,255,255,0.1); padding: 20px; border-radius: 12px;",
      
      div(class = "section-title", "📊 Premium Data Checks"),
      p("Raw premium data usually contains multiple columns and records that must be cleaned before it can be used for calculations, reporting or performance analysis. Data cleaning ensures accuracy, consistency and reliability of the information."),
      br(),
      p("The process involves:"),
      tags$ul(
        tags$li("· Identifying and organizing raw data into their respective columns."),
        tags$li("· Removing blanks and ensuring uniformity across all entries."),
        tags$li("· Validating policy numbers and dates, with checks to eliminate duplicates and ensure accuracy."),
        tags$li("· Reviewing start and end dates to confirm they are logical and consistent."),
        tags$li("· Checking net and gross premiums to detect discrepancies or unusual entries."),
        tags$li("· Raising data queries in a designated query sheet whenever inconsistencies or errors are found, so that issues can be resolved before analysis.")
      )
    ),

    div(class = "sub-section-title", "📎 Downloadable Premium Documents"),
    tags$ul(class = "download-list", style = "list-style: none; padding-left: 0;",
      tags$li(
        tags$span("📄 Premium Register Dec 2024"),
        downloadButton(ns("premium_register"), "Download", class = "btn btn-outline-light btn-sm")
      ),
      tags$li(
        tags$span("📄 Premium Cleanup Template"),
        downloadButton(ns("premium_cleanup"), "Download", class = "btn btn-outline-light btn-sm")
      )
    ),

    div(style = "background-color: rgba(255,255,255,0.1); padding: 20px; border-radius: 12px; margin-top: 30px;",
      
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
      )
    ),

    div(class = "section-title", "📎 Downloadable Claims Documents"),
    tags$ul(class = "download-list", style = "list-style: none; padding-left: 0;",
      tags$li(
        tags$span("📄 Claims Outstanding Report"),
        downloadButton(ns("claims_outstanding"), "Download", class = "btn btn-outline-light btn-sm")
      ),
      tags$li(
        tags$span("📄 Claims Paid Report"),
        downloadButton(ns("claims_paid"), "Download", class = "btn btn-outline-light btn-sm")
      ),
      tags$li(
        tags$span("📄 Claims Recoveries Report"),
        downloadButton(ns("claims_recoveries"), "Download", class = "btn btn-outline-light btn-sm")
      )
    )
  )
),

      accordion_panel("", value = "Frequency",
        div(class = "section-title", "📈 Frequency & Severity"),
        div(class = "week1-card freqsev-card",
          p("Frequency- is how often claims (losses) happen. It is the measure of the number of claims per unit exposure. Exposures are calculated on premiums data using periods covered (i.e. quarter and annual) and the policy period. The data is transferred to a pivot table."),
          p("Severity -the cost of average claims. It measures the average cost of claims. The claim amount and claim count from the premium data is used in calculating the claims severity and the data transferred to a pivot table."),
          downloadButton(ns("freqsev_download"), "Download Frequency & Severity Template")
        )
      ),

      accordion_panel("", value = "Submission",
        div(class = "section-title", "📤 Submission Portal"),
        div(class = "week1-card",
          fileInput(ns("upload"), "Upload your finalised Excel documents", accept = ".xlsx"),
          actionButton(ns("submit_btn"), "🚀 Submit for Review", class = "btn btn-success btn-lg")
        )
      )
    ),

    div(style = "text-align: center; margin-top: 20px;",
      actionButton(ns("mcq_page"), "📝 Take the Quiz", class = "btn btn-primary btn-lg pulse-button")
    )
  )
}
Week1Server <- function(id) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns

    # 🎯 Progress Bar Logic
    output$progress_bar <- renderUI({
      total <- 4
      completed <- sum(c(input$obj1, input$obj2, input$obj3, input$obj4))
      percent <- round((completed / total) * 100)

      div(style = "max-width: 600px; margin: auto; margin-bottom: 20px;",
        tags$label("Progress"),
        tags$div(class = "progress",
          tags$div(class = "progress-bar", role = "progressbar",
            style = paste0("width:", percent, "%; background-color:#9b5de5;"),
            paste0(percent, "% Complete")
          )
        )
      )
    })

    # 📥 Download Handlers
    output$premium_register <- downloadHandler(
      filename = function() { "Premium Register Dec 2024.xlsx" },
      content = function(file) {
        file.copy("www/Premium Register Dec 2024.xlsx", file)
      }
    )

    output$premium_cleanup <- downloadHandler(
      filename = function() { "Premium_Data_Clean_Up_Template.xlsx" },
      content = function(file) {
        file.copy("www/Premium_Data_Clean_Up_Template.xlsx", file)
      }
    )

    output$claims_outstanding <- downloadHandler(
      filename = function() { "Claims Outstanding Report Dec 2024 - 002 (002).xlsx" },
      content = function(file) {
        file.copy("www/Claims Outstanding Report Dec 2024 - 002 (002).xlsx", file)
      }
    )

    output$claims_paid <- downloadHandler(
      filename = function() { "Claims Paid Report Dec 2024.xlsx" },
      content = function(file) {
        file.copy("www/Claims Paid Report Dec 2024.xlsx", file)
      }
    )

    output$claims_recoveries <- downloadHandler(
      filename = function() { "Claims Recoveries Dec 2024.xlsx" },
      content = function(file) {
        file.copy("www/Claims Recoveries Dec 2024.xlsx", file)
      }
    )

    output$freqsev_download <- downloadHandler(
      filename = function() { "Frequency_Severity_Template.xlsx" },
      content = function(file) {
        file.copy("www/templates/Frequency_Severity_Template.xlsx", file)
      }
    )

    # 📝 Quiz Modal
    observeEvent(input$mcq_page, {
      showModal(modalDialog(
        title = "📚 Week 1 Quiz",
        size = "l",
        easyClose = TRUE,
        footer = modalButton("Close"),

        h4("Test your understanding of Week 1 concepts. Select the best answer for each question."),

        radioButtons(ns("q1"), "1. What is the primary goal of premium data checks?",
          choices = c("To identify fraudulent claims", "To ensure data completeness and formatting", "To calculate reserves")
        ),

        radioButtons(ns("q2"), "2. Which field is most critical in linking claims to policies?",
          choices = c("Claim status", "Policy identifier", "Premium amount")
        ),

        radioButtons(ns("q3"), "3. What does claim frequency measure?",
          choices = c("Average claim size", "Number of claims over time", "Total premium collected")
        ),

        radioButtons(ns("q4"), "4. What does claim severity represent?",
          choices = c("Likelihood of a claim", "Size of a claim", "Number of policies")
        ),

        radioButtons(ns("q5"), "5. Why is it important to check for missing values in claims data?",
          choices = c("To reduce file size", "To ensure accurate analysis", "To improve formatting")
        ),

        radioButtons(ns("q6"), "6. Which of the following is a common issue in premium data?",
          choices = c("Duplicate policy IDs", "Missing claim status", "Incorrect claim severity")
        ),

        radioButtons(ns("q7"), "7. After cleaning data, what is the next logical step?",
          choices = c("Visualize trends", "Delete all records", "Ignore outliers")
        ),

        actionButton(ns("submit_quiz"), "✅ Submit Answers", class = "btn btn-success")
      ))
    })

    # 🧠 Quiz Evaluation
    observeEvent(input$submit_quiz, {
      correct <- sum(
        input$q1 == "To ensure data completeness and formatting",
        input$q2 == "Policy identifier",
        input$q3 == "Number of claims over time",
        input$q4 == "Size of a claim",
        input$q5 == "To ensure accurate analysis",
        input$q6 == "Duplicate policy IDs",
        input$q7 == "Visualize trends"
      )

      showNotification(paste0("🎉 You scored ", correct, " out of 7!"), type = "message")
    })

    # 📤 Submission Confirmation
    observeEvent(input$submit_btn, {
      if (is.null(input$upload)) {
        showNotification("Please upload a file first!", type = "error")
      } else {
        showNotification("✅ Your file has been submitted for review!", type = "message")
      }
    })
  })
}


