
# Instalar e carregar o pacote
# A instalação só precisa ser feita uma vez
library(readxl)

# Selecionar o arquivo Excel
arquivo <- file.choose()

# Importar somente os dados da Tabela 8
dados <- read_excel(
  arquivo,
  sheet = "tab8",
  range = "A6:C32",
  col_names = FALSE
)

# Nomear as colunas
names(dados) <- c(
  "capital",
  "rendimento_1991",
  "rendimento_2000"
)

# Visualizar a tabela
View(dados)


nrow(dados) # quantas obesvações temos
ncol(dados) #quantas variveis temos
names(dados) #nome das variaveis
summary(dados) #resumo estatistico

boxplot(
  dados$rendimento_1991,
  dados$rendimento_2000,
  names = c("1991", "2000"),
  main = "Distribuição dos rendimentos por ano",
  ylab = "Rendimento médio (R$)",
  col = c("lightblue", "lightgreen")
)


mean(dados$rendimento_1991)
mean(dados$rendimento_2000)

media_1991 <- mean(dados$rendimento_1991)
media_2000 <- mean(dados$rendimento_2000)
diferenca <- media_2000 - media_1991
diferenca

aumento_percentual <- (diferenca / media_1991) * 100
aumento_percentual

View(dados)

#criar uma varivel na tabela

dados$diferenca <- dados$rendimento_2000 - dados$rendimento_1991
View(dados)
min(dados$diferenca)
max(dados$diferenca)

dados_ordenados <- dados[
  order(dados$diferenca, decreasing = TRUE),
]

View(dados_ordenados)

top5 <- head(dados_ordenados, 5)



barplot(
  top5$diferenca,
  names.arg = top5$capital,
  main = "Cinco capitais com maiores aumentos",
  xlab = "Capital",
  ylab = "Aumento do rendimento (R$)",
  las = 2,
  col = "lightblue"
)


plot(
  dados$rendimento_1991,
  dados$rendimento_2000,
  main = "Rendimento em 1991 e 2000",
  xlab = "Rendimento em 1991 (R$)",
  ylab = "Rendimento em 2000 (R$)",
  pch = 19,
  col = "steelblue"
)

abline(
  lm(rendimento_2000 ~ rendimento_1991, data = dados),
  col = "red",
  lwd = 2
)