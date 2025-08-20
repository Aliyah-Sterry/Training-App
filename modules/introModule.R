IFRS17TrainingIntroUI <- function(id) {
  ns <- NS(id)

tagList(

  div(class = "intro-outer-wrapper",
      div(class ="ifrs17-intro-container",
          h1(class="module-header", style = "color: #0137A6;", "KAFS Digital Training Module"),
        div(class = "modules-section", 
          p(class = "intro-lead",
            "Welcome to the ",
            strong(em("Kenbright Actuarial and Financial Services Training Module,")),
           ),
          p(class = "intro-lead",
            "This module will equip you with core knowledge, skills, and policies needed to perform actuarial work to our company’s standards. You’ll learn how to value insurance liabilities, validate and protect data, follow review processes, and engage in continuous professional development, ensuring your work meets both internal and regulatory requirements.")
           
          ),
          # hr(class = "divider"),
        div(class = "modules-section",  
            h2(class = "cover-title", style = "color: #0137A6;", "What This Module Covers"),
            tags$ul(class = "cover-list",
              tags$li(class = "cover-box",
                span(class = "cover-icon", "🧮"),
                span(class = "cover-text", "Insurance valuation fundamentals")
              ),
              tags$li(class = "cover-box",
                span(class = "cover-icon", "📝"),
                span(class = "cover-text", "QAS Reporting and policy training")
              ),
              tags$li(class = "cover-box",
                span(class = "cover-icon", "📊"),
                span(class = "cover-text", "Data checks and validation techniques")
              ),
              tags$li(class = "cover-box",
                span(class = "cover-icon", "🧠"),
                span(class = "cover-text", "Interactive assessments, quizzes, and application-driven learning")
              )
          )
        ),


          div(class = "modules-section",
            h2(class = "modules-title", "📚 Course Modules"),
            div(class = "module-grid",
              div(class = "module-item", "🗃️Module 1: General Insurance Data Checks"),
              div(class = "module-item", "🛡️Module 2: General Insurance Valuation"),
              div(class = "module-item", "📋Module 3: Life Insurance Data Checks"),
              div(class = "module-item", "❤️‍🩹Module 4: Life Insurance Valuation"),
              div(class = "module-item", "👨‍💼Module 5: Actuarial Work Review Policy"),
              div(class = "module-item", "🔒Module 6: Data Protection Policy"),
              div(class = "module-item", "🎓Module 7: Training and Development Policy"),
              div(class = "module-item", "📁Module 8: KAFS Client Folder Saving Format")
            )
          ),

          # ——— New Objectives & Scope Section ———
          div(class = "modules-section",
          div(class = "intro-section-header", "Key Objectives "),
          tags$ul(class = "objectives-list",
            tags$li("🧮 Valuation of General and Life Insurance"),
            tags$li("📊 Explore Key insurance data checks"),
            tags$li("🔍 Understanding internal review and sign-off processes"),
            tags$li("🔒 Safeguarding personal and sensitive data")
          )),
        div(class = "modules-section",         
          div(
            class = "intro-note",
            # Icon + header
            div(class = "note-header",
                span(class = "note-icon", "ℹ️"),
                span(class = "note-title", "Why It Matters")
            ),
            # Two shorter paragraphs, with key phrases emphasized
            p(
              "The quality of our work directly impacts our clients’ decisions, compliance, and reputation. Accurate valuations, reliable data analysis, and robust review processes are essential to delivering advice our clients can trust."
            ),
            p(
              "This module builds the skills and standards needed to deliver work that meets industry expectations and strengthens our client relationships and reputation."
            )
          )),
          div(
            class = "intro-nav",
            actionButton(
              ns("to_measurement"),
              label = tagList(icon("arrow-right"), "Next: Training Links"),
              class = "control-button-tavnav"
            )
          )

      )
  )
)

}



IFRS17TrainingIntroServer <- function(id) {
  moduleServer(id, function(input, output, session) {
 
    to_measurement <- reactive(input$to_measurement)
    
    # return it
    to_measurement


  })
}

