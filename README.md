# TP-R_headbrain

Analyse statistique avec **R** de la relation entre le **volume de la tête** et le **poids du cerveau**.

## Objectif

Étudier si le volume de la tête (`Head`, cm³) permet d'expliquer le poids du cerveau (`Brain`, g) à l'aide de statistiques descriptives, d'un test de corrélation et d'une régression linéaire.

## Données

Fichier : `headbrain_clean.csv` (237 observations, 4 variables)

| Variable | Description |
|----------|-------------|
| Gender   | Sexe (1 ou 2) |
| Age      | Tranche d'âge (1 ou 2) |
| Head     | Volume de la tête (cm³) |
| Brain    | Poids du cerveau (g) |

## Structure du projet

```
Tp-R_headbrain/
├── TP_Headbrain.R         # script principal
├── headbrain_clean.csv    # données
├── images/                # graphiques générés
└── README.md
```

## Méthodes

1. **Introduction** : import des données (`dim`, `str`, `summary`)
2. **Statistiques descriptives** : moyenne, médiane, variance, écart-type, quantiles
3. **Visualisation** : histogrammes, boxplots, nuage de points
4. **Corrélation** : `cor` et `cor.test` entre Head et Brain
5. **Régression linéaire** : modèle `Brain ~ Head`
6. **Analyse par groupes** : régression selon Gender et Age

## Résultats

### Histogrammes et boxplots
![Histogrammes](images/histogrammes.png)

### Régression linéaire
![Régression](images/regression.png)

### Nuage de points par Gender
![ggplot](images/ggplot_gender.png)

## Interprétation

- Il existe une corrélation positive et significative entre `Head` et `Brain` (p-value < 2.2e-16).
- Plus le volume de la tête augmente, plus le poids du cerveau augmente.
- Les droites de régression des deux groupes de `Gender` sont très proches : l'effet du sexe est faible.

## Exécution

```r
install.packages(c("readr", "ggplot2"))
setwd("chemin/vers/le/dossier")
source("TP_Headbrain.R")
```

## Outils

R, RStudio, readr, ggplot2

## Auteur
BENALI ZAYNEB

zaynebbenali150-creator
