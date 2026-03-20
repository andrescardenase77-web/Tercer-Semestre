library(shiny)
library(dplyr)
library(DT)
library(ggplot2)
library(e1071)     # para curtosis y asimetría
library(moments)   # pra medidas de forma
library(scales)    # para etiquetas en campana de Gaussa

# Cargar datos
fertilizantes <- read.csv("fao_data_fertilizers_data.csv", stringsAsFactors = FALSE)
produccion <- read.csv("fao_data_production_indices_data.csv", stringsAsFactors = FALSE)

# Interfaz de usuario
ui <- fluidPage(
  titlePanel("Análisis Agrícola por País y Año"),
  
  tabsetPanel(
    tabPanel("Producción por Cultivo",
             sidebarLayout(
               sidebarPanel(
                 selectInput("pais_prod", "Selecciona el país:", choices = unique(produccion$country_or_area))
               ),
               mainPanel(
                 DTOutput("tabla_produccion")
               )
             )
    ),
    
    tabPanel("Uso de Tierra e Insumos",
             sidebarLayout(
               sidebarPanel(
                 selectInput("pais_fert", "Selecciona el país:", choices = unique(fertilizantes$country_or_area))
               ),
               mainPanel(
                 DTOutput("tabla_fertilizantes")
               )
             )
    ),
    
    tabPanel("Análisis Estadístico",
             sidebarLayout(
               sidebarPanel(
                 selectInput("dataset", "Selecciona el conjunto de datos:",
                             choices = c("Producción" = "produccion", "Fertilizantes" = "fertilizantes")),
                 selectInput("pais_stats", "Selecciona el país:", choices = unique(produccion$country_or_area)),
                 selectInput("elemento_stats", "Selecciona el elemento:", choices = NULL),
                 
                 checkboxGroupInput("graficos", "Selecciona gráficos a mostrar:",
                                    choices = c("Histograma" = "hist",
                                                "Ojiva" = "ojiva",
                                                "Boxplot" = "box",
                                                "Campana de Gauss" = "gauss")),
                 
                 checkboxGroupInput("medidas", "Selecciona medidas estadísticas:",
                                    choices = c("Tendencia Central" = "tc",
                                                "Dispersión" = "disp",
                                                "Posición" = "pos",
                                                "Forma" = "forma"))
               ),
               mainPanel(
                 conditionalPanel(condition = "input.graficos && input.graficos.includes('hist')", plotOutput("histograma")),
                 conditionalPanel(condition = "input.graficos && input.graficos.includes('ojiva')", plotOutput("ojiva")),
                 conditionalPanel(condition = "input.graficos && input.graficos.includes('box')", plotOutput("boxplot")),
                 conditionalPanel(condition = "input.graficos && input.graficos.includes('gauss')", plotOutput("gauss")),
                 
                 conditionalPanel(condition = "input.medidas && input.medidas.length > 0", verbatimTextOutput("medidas"))
               )
             )
    ),
    
    tabPanel("Frecuencias y Gráficos Básicos",
             sidebarLayout(
               sidebarPanel(
                 selectInput("freq_dataset", "Selecciona el conjunto de datos:",
                             choices = c("Producción" = "produccion", "Fertilizantes" = "fertilizantes")),
                 selectInput("freq_pais", "Selecciona el país:", choices = unique(produccion$country_or_area)),
                 selectInput("freq_elemento", "Selecciona el elemento:", choices = NULL),
                 
                 checkboxGroupInput("freq_opciones", "Selecciona lo que quieres visualizar:",
                                    choices = c("Gráfico de Barras" = "barras",
                                                "Gráfico Circular" = "circular",
                                                "Frecuencia Absoluta" = "abs",
                                                "Frecuencia Relativa" = "rel",
                                                "Frecuencia Acumulada" = "acum"))
               ),
               mainPanel(
                 conditionalPanel(condition = "input.freq_opciones && input.freq_opciones.includes('barras')", plotOutput("grafico_barras")),
                 conditionalPanel(condition = "input.freq_opciones && input.freq_opciones.includes('circular')", plotOutput("grafico_circular")),
                 conditionalPanel(condition = "input.freq_opciones && input.freq_opciones.includes('abs')", 
                                  h4("Frecuencia Absoluta"), DTOutput("tabla_absoluta")),
                 conditionalPanel(condition = "input.freq_opciones && input.freq_opciones.includes('rel')", 
                                  h4("Frecuencia Relativa"), DTOutput("tabla_relativa")),
                 conditionalPanel(condition = "input.freq_opciones && input.freq_opciones.includes('acum')", 
                                  h4("Frecuencia Acumulada"), DTOutput("tabla_acumulada"))
               )
             )
    )
    
  ) # <- cierre de tabsetPanel
)

# Servidor
server <- function(input, output, session) {
  
  observe({
    datos <- if (input$dataset == "produccion") produccion else fertilizantes
    elems <- datos %>%
      filter(country_or_area == input$pais_stats) %>%
      pull(element) %>%
      unique()
    updateSelectInput(session, "elemento_stats", choices = elems)
  })
  
  observe({
    datos <- if (input$freq_dataset == "produccion") produccion else fertilizantes
    elems <- datos %>%
      filter(country_or_area == input$freq_pais) %>%
      pull(element) %>%
      unique()
    updateSelectInput(session, "freq_elemento", choices = elems)
  })
  
  output$tabla_produccion <- renderDT({
    produccion %>%
      filter(country_or_area == input$pais_prod) %>%
      group_by(year) %>%
      top_n(1, wt = value) %>%
      arrange(year) %>%
      select(Año = year, Cultivo = element, Producción = value, Unidad = unit) %>%
      datatable()
  })
  
  output$tabla_fertilizantes <- renderDT({
    fertilizantes %>%
      filter(country_or_area == input$pais_fert) %>%
      group_by(year) %>%
      arrange(desc(value)) %>%
      slice_head(n = 5) %>%
      select(Año = year, Elemento = element, Valor = value, Unidad = unit) %>%
      datatable()
  })
  
  datos_filtrados <- reactive({
    datos <- if (input$dataset == "produccion") produccion else fertilizantes
    datos %>%
      filter(country_or_area == input$pais_stats, element == input$elemento_stats) %>%
      select(year, value)
  })
  
  datos_freq <- reactive({
    datos <- if (input$freq_dataset == "produccion") produccion else fertilizantes
    datos %>%
      filter(country_or_area == input$freq_pais, element == input$freq_elemento) %>%
      select(value)
  })
  
  output$histograma <- renderPlot({
    df <- datos_filtrados()
    ggplot(df, aes(x = value)) +
      geom_histogram(fill = "skyblue", bins = 10, color = "black") +
      labs(title = "Histograma", x = "Valor", y = "Frecuencia")
  })
  
  output$ojiva <- renderPlot({
    df <- datos_filtrados() %>% arrange(value)
    plot(ecdf(df$value), main = "Ojiva de Frecuencia", xlab = "Valor", ylab = "Frecuencia Acumulada", col = "darkblue")
  })
  
  output$boxplot <- renderPlot({
    df <- datos_filtrados()
    ggplot(df, aes(y = value)) +
      geom_boxplot(fill = "lightgreen") +
      labs(title = "Boxplot", y = "Valor")
  })
  
  output$gauss <- renderPlot({
    df <- datos_filtrados()
    media <- mean(df$value)
    sdv <- sd(df$value)
    
    ggplot(df, aes(x = value)) +
      geom_histogram(aes(y = ..density..), bins = 15, fill = "lightgray", color = "black") +
      stat_function(fun = dnorm, args = list(mean = media, sd = sdv), color = "red", size = 1) +
      labs(title = "Campana de Gauss", x = "Valor", y = "Densidad") +
      theme_minimal()
  })
  
  output$medidas <- renderPrint({
    df <- datos_filtrados()
    x <- df$value
    
    moda <- function(x) {
      ux <- unique(x)
      ux[which.max(tabulate(match(x, ux)))]
    }
    
    if ("tc" %in% input$medidas) {
      cat("📊 Medidas de Tendencia Central:\n")
      cat("Media:", mean(x), "\n")
      cat("Mediana:", median(x), "\n")
      cat("Moda:", moda(x), "\n\n")
    }
    
    if ("disp" %in% input$medidas) {
      cat("📐 Medidas de Dispersión:\n")
      cat("Rango:", range(x)[2] - range(x)[1], "\n")
      cat("Varianza:", var(x), "\n")
      cat("Desviación estándar:", sd(x), "\n")
      cat("Coeficiente de variación (%):", round(100 * sd(x) / mean(x), 2), "\n\n")
    }
    
    if ("pos" %in% input$medidas) {
      cat("📌 Medidas de Posición:\n")
      cat("Cuartiles:", quantile(x, probs = c(0.25, 0.5, 0.75)), "\n")
      cat("Percentiles (10, 90):", quantile(x, probs = c(0.10, 0.90)), "\n\n")
    }
    
    if ("forma" %in% input$medidas) {
      cat("🔺 Medidas de Forma:\n")
      cat("Asimetría:", skewness(x), "\n")
      cat("Curtosis:", kurtosis(x), "\n")
    }
  })
  
  output$grafico_barras <- renderPlot({
    df <- datos_freq()
    ggplot(df, aes(x = cut(value, breaks = 5))) +
      geom_bar(fill = "coral") +
      labs(title = "Gráfico de Barras", x = "Intervalo", y = "Frecuencia")
  })
  
  output$grafico_circular <- renderPlot({
    df <- datos_freq()
    frec <- table(cut(df$value, breaks = 5))
    pie(frec, main = "Gráfico Circular", col = rainbow(length(frec)))
  })
  
  output$tabla_absoluta <- renderDT({
    df <- datos_freq()
    freq_abs <- as.data.frame(table(cut(df$value, breaks = 5)))
    colnames(freq_abs) <- c("Intervalo", "Frecuencia Absoluta")
    datatable(freq_abs)
  })
  
  output$tabla_relativa <- renderDT({
    df <- datos_freq()
    freq <- table(cut(df$value, breaks = 5))
    freq_rel <- as.data.frame(prop.table(freq))
    colnames(freq_rel) <- c("Intervalo", "Frecuencia Relativa")
    datatable(freq_rel)
  })
  
  output$tabla_acumulada <- renderDT({
    df <- datos_freq()
    freq <- table(cut(df$value, breaks = 5))
    freq_acum <- cumsum(freq)
    df_acum <- data.frame(Intervalo = names(freq), Frecuencia_Acumulada = as.vector(freq_acum))
    datatable(df_acum)
  })
}

# Lanzar la aplicación
shinyApp(ui = ui, server = server)



