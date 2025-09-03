trainingLinksUI <- function(id) {
  ns <- NS(id)
 
  tagList(
    # Scoped CSS (safe: all inside strings)
    tags$style(HTML(paste0(
      "#", ns("wrap"), " { --card-bg:#fff; --card-br:#e7eaef; --muted:#667085; --ink:#0f172a; }",
      "#", ns("wrap"), " .section-title { color: var(--ink); margin: 0 0 12px; }",
 
      "#", ns("wrap"), " .links-grid {",
      "  display: grid;",
      "  margin: 4px",
      "  grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));",
      "  row-gap: 28px;",         # vertical spacing between cards
      "  column-gap: 24px;",      # horizontal spacing between cards
      "  margin-top: 16px;",
      "}",

      "#", ns("wrap"), " .link-card {",
      "  display: flex; flex-direction: column; justify-content: space-between;",
      "  background: var(--card-bg); border: 1px solid var(--card-br);",
      "  border-radius: 14px; padding: 18px; min-height: 180px;",
      "  box-shadow: 0 3px 10px rgba(2,6,23,0.06);",
      "  transition: box-shadow .2s ease, transform .2s ease, border-color .2s ease;",
      "  text-decoration: none; color: inherit;",
      "}",
      "#", ns("wrap"), " .link-card:hover {",
      "  box-shadow: 0 6px 20px rgba(2,6,23,0.12);",
      "  transform: translateY(-3px); border-color:#cfd6e4;",
      "}",
 
      "#", ns("wrap"), " .card-top {",
      "  display:flex; align-items:center; justify-content:space-between; margin-bottom:8px;",
      "}",
      "#", ns("wrap"), " .card-title {",
      "  font-weight:600; font-size:1.05rem; color:var(--ink); margin:0;",
      "}",
      "#", ns("wrap"), " .badge {",
      "  font-size:.75rem; padding:4px 10px; border-radius:999px;",
      "  background:#eef2ff; border:1px solid #e0e7ff; color:#3949ab;",
      "}",
      "#", ns("wrap"), " .card-desc {",
      "  color:var(--muted); font-size:0.9rem; line-height:1.4;",
      "  margin:6px 0 12px; flex-grow:1;",
      "}",
      "#", ns("wrap"), " .card-footer {",
      "  display:flex; align-items:center; gap:6px; color:#2563eb; font-weight:500;",
      "}"
    ))),
 
    div(
      id = ns("wrap"),
      h3(class = "section-title", "Useful Training Links"),
      div(class = "links-grid", uiOutput(ns("cards")))
    )
  )
}

 
trainingLinksServer <- function(id, links = NULL) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns
 
    # Default links (replace with your exact URLs or pass `links=` from outside)
    links_df <- if (is.null(links)) {
      data.frame(
        title  = c(
          "Excel",
          "Power Query (Udemy)",
          "Power Query (LinkedIn Learning)",
          "Statistics",
          "VBA",
          "Tableau",
          "R & SQL"
        ),
        href   = c(
          "https://www.udemy.com/share/101ZaY3@jiPy0cot-C8XJNEex5dImwyViExrO2IYoh0I_DoJANoxbc9b_SflhtS8uMU2WutW-g==/",
          "https://www.udemy.com/share/103dMQ3@MaES0tvaHvjQQUL5FZL4q0qjsr7Ezr33qdyJCTdtxf3_y4327xJVxZraZr2sjEj9tQ==/",
          "https://www.linkedin.com/learning/excel-power-query-get-transform-2",
          "https://www.udemy.com/share/101ZP43@rcgt6IxXHPq-Nw3jn3mGAkyWRnDvvCoMgLRbPltGGMY2SbppZiodB3Bwcr_0Z7YZJg==/",
          "https://www.udemy.com/share/101WMA3@CFBwrqv-bP1OV_1vHzHftVaBK6zLHLKpmX0wVayPclnf9sjMrAZKiLLCdWOSuJ4meQ==/",
          "https://www.udemy.com/share/101WHe3@Z9eAS7b-9hBQxcmAXCn3sSVp2vinmCZwhELgB8CC7iQaXyWNqTM0H57UkBXSgsLGEw==/",
          "https://www.datacamp.com/"
        ),
        source = c("Udemy","Udemy","LinkedIn Learning","Udemy","Udemy","Udemy","DataCamp"),
        desc   = c(
          "Hands-on Excel skills: formulas, dashboards, and productivity shortcuts.",
          "Import, clean, and transform data in Excel with reusable Power Query steps.",
          "Learn Power Query (Get & Transform) with practical, repeatable workflows.",
          "Foundations of statistical thinking for real-world analysis.",
          "Automate Excel tasks and build utilities with Visual Basic for Applications.",
          "Data viz best practices and interactive dashboards with Tableau.",
          "Learn R and SQL for data analysis, pipelines, and reporting."
        ),
        stringsAsFactors = FALSE
      )
    } else {
      links
    }
 
    output$cards <- renderUI({
      lapply(seq_len(nrow(links_df)), function(i) {
        tags$a(
          href   = links_df$href[i],
          target = "_blank",
          class  = "link-card",
          div(
            div(class = "card-top",
                h4(class = "card-title", links_df$title[i]),
                span(class = "badge", links_df$source[i])
            ),
            p(class = "card-desc", links_df$desc[i]),
            div(class = "card-footer", HTML("Open &#x2197;"))
          )
        )
      })
    })
  })
}
# ---- SERVER ----
trainingLinksServer <- function(id, links = NULL) {
  moduleServer(id, function(input, output, session) {
    ns <- session$ns
 
    # Default data (edit these to your exact links).
    # Tip: You can also pass a data.frame tibble to the 'links' argument with the same columns.
    links_df <- if (is.null(links)) {
      data.frame(
        title = c(
          "Excel",
          "Power Query (Udemy)",
          "Power Query (LinkedIn Learning)",
          "Statistics",
          "VBA",
          "Tableau",
          "R & SQL"
        ),
        href = c(
          # From your screenshots (replace with the precise URLs if needed)
          "https://www.udemy.com/share/101ZaY3@jiPy0cot-C8XJNEex5dImwyViExrO2IYoh0I_DoJANoxbc9b_SflhtS8uMU2WutW-g==/",
          "https://www.udemy.com/share/103dMQ3@MaES0tvaHvjQQUL5FZL4q0qjsr7Ezr33qdyJCTdtxf3_y4327xJVxZraZr2sjEj9tQ==/",
          "https://www.linkedin.com/learning/excel-power-query-get-transform-2",
          "https://www.udemy.com/share/101ZP43@rcgt6IxXHPq-Nw3jn3mGAkyWRnDvvCoMgLRbPltGGMY2SbppZiodB3Bwcr_0Z7YZJg==/",
          "https://www.udemy.com/share/101WMA3@CFBwrqv-bP1OV_1vHzHftVaBK6zLHLKpmX0wVayPclnf9sjMrAZKiLLCdWOSuJ4meQ==/",
          "https://www.udemy.com/share/101WHe3@Z9eAS7b-9hBQxcmAXCn3sSVp2vinmCZwhELgB8CC7iQaXyWNqTM0H57UkBXSgsLGEw==/",
          "https://www.datacamp.com/"
        ),
        source = c("Udemy", "Udemy", "LinkedIn Learning", "Udemy", "Udemy", "Udemy", "DataCamp"),
        desc = c(
          "Hands-on Excel skills: formulas, dashboards, and productivity shortcuts.",
          "Import, clean, and transform data in Excel with reusable Power Query steps.",
          "Learn Power Query (Get & Transform) with practical, repeatable workflows.",
          "Foundations of statistical thinking for real-world analysis.",
          "Automate Excel tasks and build utilities with Visual Basic for Applications.",
          "Data viz best practices and interactive dashboards with Tableau.",
          "Learn R and SQL for data analysis, pipelines, and reporting."
        ),
        stringsAsFactors = FALSE
      )
    } else links
 
    # Render the cards
    output$cards <- renderUI({
      lapply(seq_len(nrow(links_df)), function(i) {
        a(
          href   = links_df$href[i],
          target = "_blank",
          class  = "link-card",
          # card body
          div(
            div(class = "card-top",
                h4(class = "card-title", links_df$title[i]),
                span(class = "badge", links_df$source[i])
            ),
            p(class = "card-desc", links_df$desc[i]),
            div(class = "card-footer",
                tags$i(class = "fa-solid fa-arrow-up-right-from-square ext-icon"),
                span("Open")
            )
          )
        )
      })
    })
  })
}