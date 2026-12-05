# beamer-imta-latex

Thème Beamer aux couleurs d'IMT Atlantique : sobre, aéré, avec des frames sombres pour les moments forts, des chiffres clés, des étiquettes et une frise chronologique.

![Aperçu du thème](docs/apercu.png)

Démonstration complète : [`exemple/demo.pdf`](exemple/demo.pdf)

## Installation

### En local

Copier le contenu du dossier `theme/` à côté de votre fichier `.tex` :

```
mon-projet/
├── presentation.tex
├── beamerthemeIMTA.sty
├── beamercolorthemeIMTA.sty
├── beamerfontthemeIMTA.sty
├── beamerinnerthemeIMTA.sty
├── beamerouterthemeIMTA.sty
├── imta-logo.pdf
└── imta-logo-blanc.png
```

Pour l'utiliser dans tous vos projets, vous pouvez aussi copier le dossier `theme/` dans votre arbre TeX personnel (`kpsewhich -var-value TEXMFHOME` donne son emplacement), par exemple `~/Library/texmf/tex/latex/imta/` sur macOS ou `~/texmf/tex/latex/imta/` sur Linux.

### Sur Overleaf

Importer les 7 fichiers du dossier `theme/` à la racine du projet.

## Utilisation

```latex
\documentclass[aspectratio=169,11pt]{beamer}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[french]{babel}

\usetheme{IMTA}

\title{Titre de la présentation}
\subtitle{Sous-titre}
\author{Prénom Nom}
\date{\today}

\begin{document}

\pagetitre

\begin{frame}{Première frame}
  Contenu
\end{frame}

\merci

\end{document}
```

Le fichier [`modele/presentation.tex`](modele/presentation.tex) est un point de départ minimal.

## Options du thème

`\usetheme[option1, option2]{IMTA}`

| Option         | Effet                                                                        |
|----------------|------------------------------------------------------------------------------|
| `pagessection` | Ajoute une page de section (fond bleu marine, numéro en grand) à chaque `\section` |
| `sansnumeros`  | Retire le numéro de page en bas à droite                                     |
| `english`      | Libellés en anglais (Outline, Thank you, Questions?)                         |
| `notes`        | Affiche les notes d'orateur (`\note{...}`) sur un second écran, à droite     |

## Options de frame

| Option                         | Effet                                                       |
|--------------------------------|-------------------------------------------------------------|
| `[sombre]`                     | Fond bleu marine, texte blanc                               |
| `[etiquette=TEXTE]`            | Étiquette en haut à droite (bleu IMT par défaut)            |
| `[etiquette-couleur=couleur]`  | Couleur de l'étiquette, par exemple `IMTAgrisfonce`         |

Les options se combinent : `\begin{frame}[sombre, etiquette=SCÉNARIO]{Titre}`.

## Commandes

| Commande                                   | Effet                                                        |
|--------------------------------------------|--------------------------------------------------------------|
| `\pagetitre`                               | Frame de titre, non numérotée                                |
| `\sommaire`                                | Frame avec la table des matières                             |
| `\merci`                                   | Frame de fin : « Merci / Des questions ? »                   |
| `\pagefin[sous-titre]{titre}`              | Frame de fin personnalisée                                   |
| `\accroche{texte}`                         | Phrase mise en avant, en italique bleu                       |
| `\chiffre[largeur]{nombre}{légende}`       | Chiffre clé en grand avec sa légende                         |
| `\frise{date/texte, ...}{date finale}{libellé}` | Frise chronologique, le dernier point marque l'aboutissement |
| `\source{n}`                               | Appel de source discret : [n]                                |
| `\discret{texte}`                          | Texte secondaire, en gris                                    |
| `\logoimta[hauteur]`                       | Logo IMT Atlantique (version blanche sur les frames sombres) |
| `\logopartenaire{fichier}`                 | Second logo sur la page de titre                             |

### Chiffres clés

```latex
\begin{frame}{Des chiffres clés}
  \vfill
  \centering
  \chiffre{100\,000}{foyers}\hfill
  \chiffre{$\times$\,2,3}{entre 2024 et 2030}\hfill
  \chiffre{23\,\%}{de l'électricité}
  \vfill
\end{frame}
```

### Frise chronologique

```latex
\frise{%
  Avril 2025/{\textbf{Amsterdam}\\interdit les nouveaux sites},
  Sept. 2026/{\textbf{Écosse}\\vote une pause},
  Nov. 2026/{\textbf{Europe}\\manifestations}%
}{7 déc. 2026}{Le moratoire}
```

Les événements alternent au-dessus et en dessous de la ligne. Mettre le texte entre accolades s'il contient des virgules ou des retours à la ligne.

## Couleurs

| Nom              | RGB           |
|------------------|---------------|
| `IMTAbleu`       | 0, 184, 222   |
| `IMTAbleumarine` | 12, 35, 64    |
| `IMTAvert`       | 164, 210, 51  |
| `IMTAgris`       | 230, 230, 230 |
| `IMTAgrisfonce`  | 150, 150, 150 |
| `IMTAnoir`       | 60, 60, 60    |

Elles s'utilisent comme n'importe quelle couleur : `\textcolor{IMTAbleu}{texte}`.

## Compiler la démonstration

```sh
make          # compile exemple/demo.pdf et modele/presentation.pdf
make clean    # supprime les fichiers intermédiaires
```

Chaque dossier contient un `.latexmkrc` qui indique à `latexmk` où trouver le thème : `latexmk demo.tex` fonctionne aussi directement depuis `exemple/`.

Prérequis : une distribution LaTeX récente (TeX Live ou MacTeX 2021 ou plus) avec `latexmk`.

## Structure

```
theme/      fichiers du thème et logos
exemple/    démonstration de toutes les fonctionnalités
modele/     modèle minimal pour démarrer
docs/       image d'aperçu
```

## Logos

Les logos IMT Atlantique inclus dans `theme/` appartiennent à IMT Atlantique et restent soumis à sa charte graphique.
