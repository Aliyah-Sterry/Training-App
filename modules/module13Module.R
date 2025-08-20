# modules/quizModule.R

# ---- UI ----
IFRS17Module13UI<- function(id) {
  ns <- NS(id)

tagList(
    div(
      class = "section-header",
      h2("📘 Training Manuals", class = "section-title-top")
    ),
 
      #General Insurance Valuation Manual
      div(class = "module-section",
        h5(style = "color: #0137A6;", "General Insurance Valuation Manual"),
        p("This manual provides guidance on valuing liabilities in general insurance, including premium liabilities, outstanding claims, and IBNR reserves. It explains common reserving methods (such as Chain Ladder, Bornhuetter-Ferguson, and Average Cost per Claim), use of data in claims reserving, and the importance of professional judgment. It equips actuaries with the structured processes needed to perform reliable general insurance valuations"),
    ),

      #Life Insurance Valuation Manual
      div(class = "module-section",
        h5(style = "color: #0137A6;","Life Insurance Valuation Manual"),
        p("This manual outlines the framework for valuing life insurance liabilities, focusing on ", em("best estimate liabilities"), "and", em("risk margins."), "It details methodologies for different product types (group policies, pensions, and ordinary life) and explains how to set assumptions, apply regulatory guidance, and ensure results are robust. It emphasizes the role of actuarial judgment and regulatory compliance in producing consistent life insurance valuations."),
      ),

      #Life Insurance Data Checks Manual
      div(class = "module-section",
        h5(style = "color: #0137A6;","Life Insurance Data Checks Manual"),
        p("This manual sets out the data requirements and validation checks necessary for accurate life insurance valuations. It describes the specific data needed across various products (ordinary life, pensions, investment-linked, group covers), and provides systematic checks for reasonableness, consistency, completeness, and accuracy. It serves as a practical reference for ensuring clean, reliable data before undertaking actuarial analysis."),
      ),
)}
