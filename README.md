# beamer-imta-latex

Thème Beamer aux couleurs d'IMT Atlantique, pensé pour les soutenances de projet : fond blanc, titres sobres, pied de page discret, et des outils pour les schémas, les tableaux d'avancement, les chiffres clés et les frises.

![Aperçu du thème](docs/apercu.png)

Exemples compilés :

| Fichier | Contenu |
|---|---|
| [`exemple/demo.pdf`](exemple/demo.pdf) | Tour complet : listes, colonnes, tableaux, avancement, chiffres clés, frise, étiquettes, équations, annexes |
| [`exemple/blocs.pdf`](exemple/blocs.pdf) | Mise en valeur du texte (gras, surlignage...), blocs Beamer, définitions et théorèmes, encadrés attention, info, astuce... |
| [`exemple/schemas.pdf`](exemple/schemas.pdf) | Chaîne de traitement, couches, boucle, organigramme, planning, courbe, histogramme, avant/après, figure annotée, cycle |
| [`exemple/variantes.pdf`](exemple/variantes.pdf) | Page de titre à gauche, pied de page avec logo, police Fira, logo partenaire |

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

Pour l'utiliser dans tous vos projets, copier le dossier `theme/` dans votre arbre TeX personnel (`kpsewhich -var-value TEXMFHOME` donne son emplacement), par exemple `~/Library/texmf/tex/latex/imta/` sur macOS ou `~/texmf/tex/latex/imta/` sur Linux.

### Sur Overleaf

Importer les 7 fichiers du dossier `theme/` à la racine du projet.

## Utilisation

```latex
\documentclass[aspectratio=169,11pt]{beamer}
\usepackage[utf8]{inputenc}
\usepackage[T1]{fontenc}
\usepackage[french]{babel}

\usetheme{IMTA}

\title[PROCOM -- Radar automobile sur FPGA]{Traitement du signal radar sur FPGA}
\subtitle{Soutenance du projet}
\author{Prénom Nom, Prénom Nom}
\institute{IMT Atlantique -- Encadrants : Prénom Nom}
\date{Décembre 2026}

\begin{document}

\pagetitre

\begin{frame}{Le sujet}
  Contenu
\end{frame}

\merci

\end{document}
```

Le titre court (entre crochets dans `\title`) s'affiche en bas à gauche de chaque frame. Le fichier [`modele/presentation.tex`](modele/presentation.tex) est un point de départ minimal.

## Options du thème

`\usetheme[option1, option2=valeur]{IMTA}`

| Option         | Valeurs                                                         | Par défaut |
|----------------|-----------------------------------------------------------------|------------|
| `pagetitre`    | `centre`, `gauche`                                              | `centre`   |
| `pied`         | `complet` (titre court + numéro), `numero`, `logo`, `aucun`     | `complet`  |
| `police`       | `cm`, `fira`, `sourcesans`, `lato`, `roboto`, `opensans`        | `cm`       |
| `pagessection` | page de section (fond blanc) à chaque `\section`                | désactivée |
| `english`      | libellés en anglais (Outline, Thank you, done, in progress...) | désactivée |
| `notes`        | notes d'orateur (`\note{...}`) sur un second écran, à droite    | désactivée |

### Polices

![Comparaison des polices](docs/polices.png)

De gauche à droite et de haut en bas : `cm` (Computer Modern, par défaut), `fira`, `sourcesans`, `lato`, `roboto`, `opensans`. Toutes sont incluses dans TeX Live et disponibles sur Overleaf.

## Options de frame

| Option                         | Effet                                                    |
|--------------------------------|----------------------------------------------------------|
| `[etiquette=TEXTE]`            | Étiquette en haut à droite (bleu IMT par défaut)         |
| `[etiquette-couleur=couleur]`  | Couleur de l'étiquette, par exemple `IMTAencours`        |
| `[sombre]`                     | Fond bleu marine et texte blanc, pour une frame isolée   |

Les options se combinent : `\begin{frame}[etiquette=EN COURS, etiquette-couleur=IMTAencours]{Titre}`.

## Commandes

### Frames toutes faites

| Commande                        | Effet                                                                |
|---------------------------------|----------------------------------------------------------------------|
| `\pagetitre`                    | Page de titre, non numérotée                                         |
| `\sommaire`                     | Table des matières                                                   |
| `\merci`                        | Frame de fin : « Merci / Des questions ? »                           |
| `\pagefin[sous-titre]{titre}`   | Frame de fin personnalisée                                           |
| `\annexes`                      | Passe en annexe : les frames suivantes ne comptent pas dans le total |
| `\pleinecran[légende]{fichier}` | Image sur toute la frame, avec une légende optionnelle               |

### Texte

| Commande                             | Effet                                                      |
|--------------------------------------|------------------------------------------------------------|
| `\source{n}`                         | Appel de source discret : [n]                              |
| `\discret{texte}`                    | Texte secondaire, en gris                                  |
| `\accroche{texte}`                   | Phrase mise en avant, en italique bleu                     |
| `\citer{texte}{auteur}`              | Citation avec un filet bleu à gauche                       |
| `\code{texte}`                       | Code en ligne                                              |
| `\surligne[couleur]{texte}`          | Fond coloré derrière quelques mots (bleu clair par défaut) |
| `\fait`, `\encours`, `\afaire`       | État d'avancement en couleur                               |
| `\statut{couleur}{texte}`            | État sur mesure, par exemple `\statut{IMTAalerte}{bloqué}` |
| `\chiffre[largeur]{nombre}{légende}` | Chiffre clé avec sa légende                                |
| `\frise{date/texte, ...}{date finale}{libellé}` | Frise chronologique                             |

### Logos et pied de page

| Commande                   | Effet                                                         |
|----------------------------|---------------------------------------------------------------|
| `\logoimta[hauteur]`       | Logo IMT Atlantique                                           |
| `\logopartenaire{fichier}` | Second logo sur la page de titre (entreprise, laboratoire...) |
| `\piedgauche{texte}`       | Remplace le titre court en bas à gauche                       |

## Encadrés

![Texte et encadrés](docs/apercu-blocs.png)

Six encadrés avec icône, en plus des blocs Beamer (`block`, `alertblock`, `exampleblock`, `definition`, `theorem`, `example`) :

| Environnement | Couleur     | Usage                                    |
|---------------|-------------|------------------------------------------|
| `attention`   | orange      | une limite, un piège                     |
| `info`        | bleu IMT    | une précision, un contexte               |
| `astuce`      | bleu marine | une bonne pratique                       |
| `valide`      | vert        | un résultat obtenu, un test qui passe    |
| `erreur`      | rouge       | un échec, ce qu'il ne faut pas faire     |
| `remarque`    | gris        | une note secondaire                      |

```latex
\begin{attention}[Piège de synthèse]
  Le dernier étage \textbf{simulait juste}, mais l'outil le \textbf{synthétisait faux}.
\end{attention}
```

Sans argument, le titre par défaut s'affiche (« Attention », « À savoir », « Astuce »...).

Pour que les blocs `definition`, `theorem` et `example` soient titrés en français, passer la langue en option de classe : `\documentclass[french]{beamer}` puis `\usepackage{babel}`.

## Exemples

### Tableau d'avancement

```latex
\begin{tabular}{lll}
  \toprule
  \textbf{Tâche} & \textbf{État} & \textbf{Vérifié} \\
  \midrule
  Modèle de référence & \fait    & bit à bit \\
  Liaison réseau      & \encours & en simulation \\
  Interface           & \afaire  & -- \\
  \bottomrule
\end{tabular}
```

### Schéma

Le thème définit des styles TikZ : `imta bloc`, `imta bloc accent` (fond bleu clair), `imta bloc vert`, `imta fleche`, `imta double fleche` et `imta accolade`.

```latex
\begin{tikzpicture}[node distance=0.25cm]
  \node[imta bloc] (a) {\textbf{Entrée}\\12 bits};
  \node[imta bloc, right=of a] (b) {\textbf{FFT}\\256 points};
  \node[imta bloc accent, right=of b] (c) {\textbf{Sortie}\\ARM};
  \draw[imta fleche] (a) -- (b);
  \draw[imta fleche] (b) -- (c);
\end{tikzpicture}
```

### Graphiques

![Schémas et graphiques](docs/apercu-schemas.png)

Si le document charge `pgfplots`, les styles `imta` (courbes) et `imta barres` (histogrammes) sont disponibles :

```latex
\usepackage{pgfplots}
\pgfplotsset{compat=1.18}
...
\begin{axis}[imta barres, symbolic x coords={LUT, DSP}, xtick=data, nodes near coords]
  \addplot coordinates {(LUT,12.6) (DSP,7.3)};
  \addplot coordinates {(LUT,12.5) (DSP,26.4)};
  \legend{HLS, VHDL}
\end{axis}
```

### Chiffres clés

```latex
\begin{frame}{Résultats}
  \vfill
  \centering
  \chiffre{715\,µs}{par trame}\hfill
  \chiffre{$\times$\,9,6}{plus rapide}\hfill
  \chiffre{28\,dB}{de marge}
  \vfill
\end{frame}
```

### Frise chronologique

```latex
\frise{%
  Sept. 2026/{Lancement\\du projet},
  Oct. 2026/{Premier\\prototype},
  Nov. 2026/{Version\\complète}%
}{Janv. 2027}{Soutenance}
```

Les événements alternent au-dessus et en dessous de la ligne. Mettre le texte entre accolades s'il contient des virgules ou des retours à la ligne.

## Couleurs

| Nom              | RGB           | Usage                         |
|------------------|---------------|-------------------------------|
| `IMTAbleu`       | 0, 184, 222   | puces, accents, liens         |
| `IMTAbleumarine` | 12, 35, 64    | titres                        |
| `IMTAvert`       | 153, 204, 153 | blocs d'exemple (charte 2025) |
| `IMTAgris`       | 230, 230, 230 | fonds de blocs                |
| `IMTAgrisfonce`  | 150, 150, 150 | texte secondaire              |
| `IMTAnoir`       | 60, 60, 60    |                               |
| `IMTAok`         | 0, 140, 70    | `\fait`                       |
| `IMTAencours`    | 200, 120, 0   | `\encours`                    |
| `IMTAalerte`     | 200, 40, 40   | états bloquants               |

Elles s'utilisent comme n'importe quelle couleur : `\textcolor{IMTAbleu}{texte}`.

## Compiler les exemples

```sh
make          # compile les quatre exemples et le modèle
make clean    # supprime les fichiers intermédiaires
```

Chaque dossier contient un `.latexmkrc` qui indique à `latexmk` où trouver le thème : `latexmk demo.tex` fonctionne aussi directement depuis `exemple/`.

Prérequis : une distribution LaTeX récente (TeX Live ou MacTeX 2021 ou plus) avec `latexmk`. Le thème utilise `tcolorbox` et `fontawesome5`, et les exemples les images de test de `mwe` : tous sont inclus dans TeX Live et sur Overleaf.

## Structure

```
theme/      fichiers du thème et logos
exemple/    démonstration, blocs, schémas et variantes
modele/     modèle minimal pour démarrer
docs/       images d'aperçu
```

## Licence

Le thème est distribué sous licence [MIT](LICENSE) : vous pouvez l'utiliser, le modifier et le redistribuer librement, y compris dans vos propres thèmes, à condition de conserver la mention de copyright.

Les logos IMT Atlantique inclus dans `theme/` ne sont pas couverts par cette licence : ils appartiennent à IMT Atlantique et restent soumis à sa charte graphique.
