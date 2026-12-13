# NumWorks Maths Spé Ch2 — Fonction exponentielle (`.nwa`)

Application native en C (SDK EADK, cible NumWorks N0120) conçue pour vérifier étape par étape les calculs sur la **fonction exponentielle** (e^x) et s'entraîner en autonomie.

## Fonctionnalités
- **Calculateurs pas à pas** : dérivées de fonctions composées avec e^{u(x)}, simplifications algébriques, limites usuelles et résolution d'équations/inéquations exponentielles avec affichage détaillé de la méthode.
- **Fiches de synthèse (10 pages)** : propriétés algébriques, signe de f'(x), variations, courbe représentative et points de vigilance.
- **Exercices corrigés (14 cas types)** : résolution structurée pour vérifier son raisonnement.
- **Quiz aléatoire infini** : génération dynamique d'exercices d'entraînement via `eadk_random()`.

## Commandes rapides
- `0–9`, `.`, `-` : saisie numérique et changement de signe
- `<` / `>` : incrémenter/décrémenter un champ ou naviguer entre les pages de résultats
- `var` ou `x,n,t` : effacer la saisie
- `EXE` / `OK` : lancer le calcul · `BACK` : retour · `HOME` : quitter

## Installation & Compilation
- **Via GitHub Actions** : téléchargez l'artefact `app-numworks-nwa` (`target/maths-ch2-exp.nwa`) dans l'onglet **Actions**, puis installez-le sur [my.numworks.com/apps](https://my.numworks.com/apps).
- **En local** (avec `arm-none-eabi-gcc` et Node.js) :
```bash
make build
make run
```

## Licence
Distribué sous licence [MIT](LICENSE).