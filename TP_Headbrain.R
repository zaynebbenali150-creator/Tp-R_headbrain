# ===== PART 1 : Introduction =====
library(readr); library(ggplot2)
data <- read_csv("headbrain_clean.csv")   # mettre le chemin du fichier
names(data) <- c("Gender","Age","Head","Brain")
dim(data); str(data); summary(data)
# Y = Brain (poids du cerveau, g) ; X = Head (volume de la tête, cm3)

# ===== PART 2 : Statistique descriptive =====
for (v in c("Head","Brain")) {
  x <- data[[v]]; cat("\n---", v, "---\n")
  cat("Moyenne:", mean(x), " Médiane:", median(x), " Min:", min(x), " Max:", max(x), "\n")
  cat("Variance:", var(x), " Ecart-type:", sd(x), "\n"); print(quantile(x))
}
par(mfrow=c(2,2))
hist(data$Head, main="Head Size", col="lightblue"); hist(data$Brain, main="Brain Weight", col="lightgreen")
boxplot(data$Head, main="Head Size"); boxplot(data$Brain, main="Brain Weight")
par(mfrow=c(1,1))
table(data$Gender); table(data$Age)

cor(data$Head, data$Brain); cor.test(data$Head, data$Brain)
plot(data$Head, data$Brain, pch=19, col="blue", xlab="Head Size", ylab="Brain Weight")

# ===== PART 3 : Régression =====
modele <- lm(Brain ~ Head, data = data); summary(modele)
abline(modele, col="red", lwd=2)
par(mfrow=c(2,2)); plot(modele); par(mfrow=c(1,1))

# Par groupes
summary(lm(Brain ~ Head, data = subset(data, Gender==1)))
summary(lm(Brain ~ Head, data = subset(data, Gender==2)))
summary(lm(Brain ~ Head, data = subset(data, Age==1)))
summary(lm(Brain ~ Head, data = subset(data, Age==2)))
ggplot(data, aes(Head, Brain, color=factor(Gender))) + geom_point() + geom_smooth(method="lm")
