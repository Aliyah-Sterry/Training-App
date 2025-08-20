IFRS17Module11UI <- function(id) {
  ns <- NS(id)
 
  tagList(
    div(class = "section-header",
        h2("📝QAS Reports and Policies", class = "section-title-top")
    ),
 
    div(class = "module-section",
        p("This section provides key policies and reports that guide actuarial work, data protection, and professional development at KAFS. They form part of our Quality Assurance Scheme (QAS) framework and are designed to ensure high standards, regulatory compliance, and continuous improvement in how we work. Each overview below highlights the purpose of the policy, with full documents attached for deeper reference.")
    ),
 
    div(class = "module-section",
        h3(style = "color: #0137A6;", em("KAFS Actuarial Work Review Policy")),
        p("This policy sets out the framework for reviewing all actuarial work at KAFS to ensure accuracy, objectivity, and compliance with professional standards. It outlines peer-review and managerial sign-off processes, defines roles in the review chain, and emphasizes proper documentation of reviews. The Quality Assurance Committee oversees adherence to high standards and ongoing staff training.")
    ),
 
    div(class = "module-section",
        h3(style = "color: #0137A6;", em("KAFS Data Protection Policy")),
        p("This policy explains how KAFS safeguards personal and sensitive data in line with Kenya’s Data Protection Act (2019), the Actuaries’ Code, and international standards. It defines principles such as fairness, accuracy, confidentiality, and accountability, and sets rules for lawful collection, processing, and storage of data. It also establishes the role of the Data Protection Officer, employee responsibilities, and disciplinary measures for breaches.")
    ),
 
    # 🔽 Add this block to display download links
    div(class = "module-section",
        h3(style = "color:#0137A6;", em("Downloads")),
        uiOutput(ns("qas_links"))
    )
  )
}
IFRS17Module11Server <- function(id) {
  moduleServer(id, function(input, output, session) {
    # Make sure the helpers are loaded once (in global.R add: source("supabase_functions.R"))
    sb_init()
 
    bucket <- "documents" # from your screenshot
 
    wanted <- c(
      "KAFS Actuarial Work Review Policy_2025",
      "KAFS Data Protection Policy_2025",
      "KAFS Training and Development Policy_2025"
    )
 
    # Get data.frame with columns: title, object_name, url, found
    links_df <- sb_links_by_titles(bucket, wanted)
 
    output$qas_links <- renderUI({
      # Build a neat list with links (or show not-found messages)
      if (!nrow(links_df)) {
        return(tags$p("No documents found in the bucket."))
      }
 
      tags$ul(
        lapply(seq_len(nrow(links_df)), function(i) {
          if (isTRUE(links_df$found[i])) {
            tags$li(
              tags$a(
                href   = links_df$url[i],
                target = "_blank",
                rel    = "noopener",
                paste0(links_df$title[i], " (PDF) — Download")
              )
            )
          } else {
            tags$li(
              paste0(links_df$title[i], " — not found in bucket '", bucket, "'.")
            )
          }
        })
      )
    })
  })
}
