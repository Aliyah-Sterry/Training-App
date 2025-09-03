QASUI <- function(id) {
  ns <- NS(id)
 
  tagList(
    div(class = "section-header",
        h2("📝 QAS Reports and Policies", class = "section-title-top")
    ),
 
    div(class = "module-section",
        p("This section provides key policies and reports that guide actuarial work, data protection, and professional development at KAFS. They form part of our Quality Assurance Scheme (QAS) framework and are designed to ensure high standards, regulatory compliance, and continuous improvement in how we work. Each overview below highlights the purpose of the policy, with full documents attached for deeper reference.")
    ),
 
    div(class = "module-section",
        h5(style = "color: #0137A6;", ("KAFS Actuarial Work Review Policy")),
        p("This policy sets out the framework for reviewing all actuarial work at KAFS to ensure accuracy, objectivity, and compliance with professional standards. It outlines peer-review and managerial sign-off processes, defines roles in the review chain, and emphasizes proper documentation of reviews. The Quality Assurance Committee oversees adherence to high standards and ongoing staff training."),
        tags$a(
          href = "KAFS_Actuarial_Work_Review_Policy_2025.pdf",
          download = "KAFS_Actuarial_Work_Review_Policy_2025.pdf",
          "⬇️ Download Actuarial Work Review Policy"
          )
      ),

    div(class = "module-section",
        h5(style = "color: #0137A6;", ("KAFS Training and Development Policy")),
        p("This policy sets out the framework for training and professional development at KAFS. It emphasizes the importance of continuous learning, skills enhancement, and career progression for all staff members. The policy outlines available training programs, mentorship opportunities, and performance evaluation processes to support employee growth."),
        tags$a(
          href = "KAFS_Training_and_Development_Policy_2025.pdf",
          download = "KAFS_Training_and_Development_Policy_2025.pdf",
          "⬇️ Download Training and Development Policy"
          )
      ),
 
    div(class = "module-section",
        h5(style = "color: #0137A6;", ("KAFS Data Protection Policy")),
        p("This policy explains how KAFS safeguards personal and sensitive data in line with Kenya’s Data Protection Act (2019), the Actuaries’ Code, and international standards. It defines principles such as fairness, accuracy, confidentiality, and accountability, and sets rules for lawful collection, processing, and storage of data. It also establishes the role of the Data Protection Officer, employee responsibilities, and disciplinary measures for breaches."),
        tags$a(
          href = "KAFS_Data_Protection_Policy_2025.pdf",
          download = "KAFS_Data_Protection_Policy_2025.pdf",
          "⬇️ Download Data Protection Policy"
        ),

    # div(class = "qas-nav",
    #         actionButton(
    #           ns("to_measurement"),
    #           label = tagList(icon("arrow-right"), "Next: QAS Reports and Policies"),
    #           class = "control-button-tavnav"
    #         )
    #       )
    )
  )
}
