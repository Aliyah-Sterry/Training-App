clientFolderUI <- function(id) {
  ns <- NS(id)
  tagList(
    div(class = "section-header",
        h2("📁 KAFS Client Folder Saving Format", class = "section-title-top")
    ),
    h3("Client Folder Saving Format"),
    p("This section provides a standardized format for saving client folders at KAFS. It ensures consistency, easy retrieval, and compliance with our data protection policies. The format includes guidelines on folder structure, naming conventions, and required documentation for each client."),
    tags$ul(
      tags$li("Date: Format as YYYY-MM-DD for clarity."),
      tags$li("Documentation: Ensure all relevant documents are saved in the appropriate subfolders.")
    ),
    div(
      class = "folder-container",
      img(
        src = "images/clientFolderImage.png",
        class = "client-folder-image",
        style = "max-width: 100%; height: auto; display: block; margin: 0 auto; border: 1px solid #ddd; border-radius: 6px; padding: 5px;"
      )
    ),
    # div(
    #   class = "folder-container",
    #   shinyTree::shinyTree(ns("folderTree"), theme = "default", themeIcons = TRUE, themeDots = TRUE)
    # )
  )
}

# clientFolderServer <- function(id) {
#   moduleServer(id, function(input, output, session) {

#     output$folderTree <- shinyTree::renderTree({
#       list(
#         "Client_Name " = list(
#           "01_Client_Information" = list(
#             "ID_Documents" = list("Passport.pdf", "KYC_Form.docx")
#           ),
#           "02_Policies" = list(
#             "Policy_Schedule.pdf",
#             "Endorsements.docx"
#           ),
#           "03_Valuations" = list(
#             "GI_Valuation_2025.xlsx",
#             "Life_Valuation_2025.xlsx"
#           ),
#           "04_Correspondence" = list(
#             "Emails",
#             "Letters"
#           ),
#           "05_Reports" = list(
#             "Actuarial_Report_2025.pdf",
#             "Client_Summary.docx"
#           )
#         )
#       )
#     })
#   })
# }
