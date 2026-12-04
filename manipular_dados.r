library(readxl)

arquivo <- file.choose()

criancas0a6_1991 <- read_excel(
    arquivo,
    sheet = "tab12",
    range = "A8:B34",
    col_names = FALSE
)

criancas0a6_2000 <- read_excel(
    arquivo,
    sheet = "tab12",
    range = "A36:B62",
    col_names = FALSE
)

EmDomiciliosComMulheresChefe_1991 <- read_excel(
    arquivo,
    sheet="tab12",
    range = "A8:C34",
    col_names = FALSE
)

EmDomiciliosComMulheresChefe_2000 <- read_excel(
    arquivo,
    sheet="tab12",
    range = "A36:C62",
    col_names = FALSE
)

dados <- data.frame(
    Capital = criancas0a6_1991[[1]],
    criancas0a6_1991 = criancas0a6_1991[[2]],
    criancas0a6_2000 = criancas0a6_2000[[2]],
    EmDomiciliosComMulheresChefe_1991 = EmDomiciliosComMulheresChefe_1991[[3]],
    EmDomiciliosComMulheresChefe_2000 = EmDomiciliosComMulheresChefe_2000[[3]]
)

View(dados)

summary(dados)
names(dados)



media_1991 <- mean(dados$criancas0a6_1991)
media_2000 <- mean (dados$criancas0a6_2000)
diferenca <- media_2000 - media_1991
diferenca

dados$diferenca <- dados$criancas0a6_2000 - dados$criancas0a6_1991


media_EmDomiciliosComMulheresChefe_1991 <- mean(dados$EmDomiciliosComMulheresChefe_1991)
media_EmDomiciliosComMulheresChefe_2000 <- mean(dados$EmDomiciliosComMulheresChefe_2000)

diferenca_EmDomiciliosComMulheresChefe <- media_EmDomiciliosComMulheresChefe_2000 - media_EmDomiciliosComMulheresChefe_1991
dados$diferenca_EmDomiciliosComMulheresChefe <- dados$EmDomiciliosComMulheresChefe_2000 - dados$EmDomiciliosComMulheresChefe_1991

View(dados)

min(dados$diferenca)
max(dados$diferenca)

dados_ordenados <- dados [
order (dados$diferenca_EmDomiciliosComMulheresChefe, decreasing = TRUE),]

View(dados_ordenados)


