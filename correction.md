# Évaluation du travail pratique 2

## Identification

* Nom d’utilisation : al_haddad.elias
* Prénom et nom: 
* Code permanent: 

## Total: 98/100

## Vérification de base:

* L'URL du dépôt est correcte? oui
* Le dépôt est privé? oui
* Le dépôt est un *fork*? oui
* Le rôle accordé est *Maintainer*? oui
* Le projet compile sans erreur et sans avertissement avec la commande `make build`? oui
* Le fichier README contient le code permanent? oui
* Nombre d'heures de retard? 0

## Tâche 1: 10/10

* L'application compile sans erreur et sans avertissement? oui
* La mémoire est gérée correctement? oui
* Elle vérifie si la commande fournie a des arguments supplémentaires? oui
* En cas d'erreur, elle affiche un message d'erreur sur la sortie d'erreur et
  retourne le code approprié? oui
* Des tests fonctionnels ont été ajoutés pour refléter les modifications? oui
* Les *docstrings* du code source ont été mises à jour ou ajoutées s'il
  y a lieu? oui
* Le style de programmation existant est respecté? oui

## Tâche 2: 20/20

* L'application compile sans erreur et sans avertissement? oui
* La mémoire est gérée correctement? oui
* Elle gère les séries temporelles de façon plus flexible, à l'aide de
  l'allocation dynamique? oui
* Les modifications n'introduisent pas de régression? oui
* En cas de problème de mémoire, un message d'erreur est affiché sur la sortie
  d'erreur et l'application retourne le code approprié? oui
* Les *docstrings* du code source ont été mises à jour ou ajoutées aux
  nouvelles fonctions, s'il y a lieu? oui
* Le style de programmation existant est respecté? oui

## Tâche 3: 29/30

* L'application compile sans erreur et sans avertissement? oui
* La mémoire est gérée correctement? oui
* Elle introduit la nouvelle sous-commande `interpolate`? oui
* Elle rapporte correctement les valeurs interpolées? oui
* Les tests fonctionnels existants ont été mis à jour pour refléter les
  modifications, s'il y a lieu? oui
* Des nouveaux tests ont été ajoutés pour refléter l'ajout de la nouvelle
  sous-commande? oui
* Les *docstrings* du code source ont été mises à jour ou ajoutées aux
  nouvelles fonctions? oui
* Le fichier `README.md` et l'aide (`tempo help`) ont été mis à jour? oui
* Le style de programmation existant est respecté? oui
* Nombre de tests échouant sur la branche origin/interpolate-subcommand? 1

## Tâche 4: 19/20

* L'application compile sans erreur et sans avertissement? oui
* La mémoire est gérée correctement? oui
* Elle introduit l'option `-s|--step` à la sous-commande `interpolate`? oui
* Elle gère correctement des durées en secondes, en minutes et en heures? oui
* Elle gère les cas de mauvaise utilisation de l'option? oui
* Les tests fonctionnels existants ont été mis à jour pour refléter les
  modifications? oui
* Des nouveaux tests ont été ajoutés pour refléter l'ajout de la nouvelle
  option? oui
* Les *docstrings* du code source ont été mises à jour ou ajoutées aux
  nouvelles fonctions? oui
* Le fichier `README.md` et l'aide (`tempo help`) ont été mis à jour? oui
* Le style de programmation existant est respecté? oui
* Nombre de tests échouant sur la branche origin/interpolate-step-option? 1

## Utilisation de Git: 20/20

* Les modifications sont réparties en *commits* atomiques? oui
* Le fichier `.gitignore` est complet? oui
* Les messages de *commit* sont significatifs, uniformes et suivent la
  convention suggérée? oui
* Les *commits* sont répartis sur des branches nommées respectivement
  `validate-subcommands`, `dynamic-timeseries`, `interpolate-subcommand` et
  `interpolate-step-option`? oui
* Chaque *commit* est pertinent pour la branche sur laquelle il se trouve? oui
* Les branches des 3 premières tâches sont indépendantes, alors que la branche
  de la 4e tâche apparaît à la suite de la 3e tâche? oui

## Annexe validate-subcommands: Rapport de tests Bats

* Nombre de tests réussis pour la branche `validate-subcommands`? 63
```
1..63
ok 1 tempo describe with empty timeseries displays the domain
ok 2 tempo describe with timeseries of size 1 displays the domain
ok 3 tempo describe with chronological timeseries of size 2 displays the domain
ok 4 tempo describe with antichronological timeseries of size 2 displays the domain
ok 5 tempo describe with timeseries with repeated offsets displays the domain
ok 6 tempo describe with empty timeseries displays the codomain
ok 7 tempo describe with timeseries of size 1 displays the codomain
ok 8 tempo describe with chronological timeseries of size 2 displays the codomain
ok 9 tempo describe with antichronological timeseries of size 2 displays the codomain
ok 10 tempo describe with timeseries with repeated offsets displays the codomain
ok 11 tempo describe with empty timeseries displays the size
ok 12 tempo describe with timeseries of size 1 displays the size
ok 13 tempo describe with chronological timeseries of size 2 displays the size
ok 14 tempo describe with antichronological timeseries of size 2 displays the size
ok 15 tempo describe with timeseries with repeated offsets displays the size
ok 16 tempo describe with empty timeseries displays the duration
ok 17 tempo describe with timeseries of size 1 displays the duration
ok 18 tempo describe with chronological timeseries of size 2 displays the duration
ok 19 tempo describe with antichronological timeseries of size 2 displays the duration
ok 20 tempo describe with timeseries with repeated offsets displays the duration
ok 21 tempo describe with empty timeseries displays the amplitude
ok 22 tempo describe with timeseries of size 1 displays the amplitude
ok 23 tempo describe with chronological timeseries of size 2 displays the amplitude
ok 24 tempo describe with antichronological timeseries of size 2 displays the amplitude
ok 25 tempo describe with timeseries with repeated offsets displays the amplitude
ok 26 tempo show with datetime missing the character T returns an error
ok 27 tempo show with wrong character in date returns an error
ok 28 tempo show with wrong character in time returns an error
ok 29 tempo show with wrong day returns an error
ok 30 tempo show with another wrong day returns an error
ok 31 tempo show with wrong month returns an error
ok 32 tempo show with wrong year returns an error
ok 33 tempo show with empty observation line returns an error
ok 34 tempo show with wrong character in observation returns an error
ok 35 tempo show with wrong offset format returns an error
ok 36 tempo show with wrong value format returns an error
ok 37 tempo show with negative offset format returns an error
ok 38 tempo describe runs without memory problem
ok 39 tempo help runs without memory problem
ok 40 tempo show runs without memory problem on empty timeseries
ok 41 tempo show runs without memory problem on nonempty timeseries
ok 42 tempo show with empty timeseries works
ok 43 tempo show with timeseries of size 1 works
ok 44 tempo show with timeseries of size 1 with spaces works
ok 45 tempo show with chronological timeseries of size 2 works
ok 46 tempo show with antichronological timeseries of size 2 works
ok 47 tempo show with timeseries with repeated offsets works
ok 48 tempo show with timeseries with multiple repeated offsets works
ok 49 tempo show with year-changing timeseries works
ok 50 tempo show with month-changing timeseries works
ok 51 tempo show with day-changing timeseries works
ok 52 tempo show with hour-changing timeseries works
ok 53 tempo show with minute-changing timeseries works
ok 54 tempo help shows the help
ok 55 tempo help describes a valid timeseries text stream
ok 56 tempo help mentions the describe subcommand
ok 57 tempo help mentions the help subcommand
ok 58 tempo help mentions the show subcommand
ok 59 tempo without subcommand returns an error
ok 60 tempo with unrecognized subcommand returns an error
ok 61 tempo describe with additional arguments returns an error
ok 62 tempo help with additional arguments returns an error
ok 63 tempo show with additional arguments returns an error
```

## Annexe dynamic-timeseries: Rapport de tests Bats

* Nombre de tests réussis pour la branche `dynamic-timeseries`? 58
```
1..58
ok 1 tempo describe with empty timeseries displays the domain
ok 2 tempo describe with timeseries of size 1 displays the domain
ok 3 tempo describe with chronological timeseries of size 2 displays the domain
ok 4 tempo describe with antichronological timeseries of size 2 displays the domain
ok 5 tempo describe with timeseries with repeated offsets displays the domain
ok 6 tempo describe with empty timeseries displays the codomain
ok 7 tempo describe with timeseries of size 1 displays the codomain
ok 8 tempo describe with chronological timeseries of size 2 displays the codomain
ok 9 tempo describe with antichronological timeseries of size 2 displays the codomain
ok 10 tempo describe with timeseries with repeated offsets displays the codomain
ok 11 tempo describe with empty timeseries displays the size
ok 12 tempo describe with timeseries of size 1 displays the size
ok 13 tempo describe with chronological timeseries of size 2 displays the size
ok 14 tempo describe with antichronological timeseries of size 2 displays the size
ok 15 tempo describe with timeseries with repeated offsets displays the size
ok 16 tempo describe with empty timeseries displays the duration
ok 17 tempo describe with timeseries of size 1 displays the duration
ok 18 tempo describe with chronological timeseries of size 2 displays the duration
ok 19 tempo describe with antichronological timeseries of size 2 displays the duration
ok 20 tempo describe with timeseries with repeated offsets displays the duration
ok 21 tempo describe with empty timeseries displays the amplitude
ok 22 tempo describe with timeseries of size 1 displays the amplitude
ok 23 tempo describe with chronological timeseries of size 2 displays the amplitude
ok 24 tempo describe with antichronological timeseries of size 2 displays the amplitude
ok 25 tempo describe with timeseries with repeated offsets displays the amplitude
ok 26 tempo show with datetime missing the character T returns an error
ok 27 tempo show with wrong character in date returns an error
ok 28 tempo show with wrong character in time returns an error
ok 29 tempo show with wrong day returns an error
ok 30 tempo show with another wrong day returns an error
ok 31 tempo show with wrong month returns an error
ok 32 tempo show with wrong year returns an error
ok 33 tempo show with empty observation line returns an error
ok 34 tempo show with wrong character in observation returns an error
ok 35 tempo show with wrong offset format returns an error
ok 36 tempo show with wrong value format returns an error
ok 37 tempo show with negative offset format returns an error
ok 38 tempo describe runs without memory problem
ok 39 tempo help runs without memory problem
ok 40 tempo show runs without memory problem on empty timeseries
ok 41 tempo show runs without memory problem on nonempty timeseries
ok 42 tempo show with empty timeseries works
ok 43 tempo show with timeseries of size 1 works
ok 44 tempo show with timeseries of size 1 with spaces works
ok 45 tempo show with chronological timeseries of size 2 works
ok 46 tempo show with antichronological timeseries of size 2 works
ok 47 tempo show with timeseries with repeated offsets works
ok 48 tempo show with timeseries with multiple repeated offsets works
ok 49 tempo show with year-changing timeseries works
ok 50 tempo show with month-changing timeseries works
ok 51 tempo show with day-changing timeseries works
ok 52 tempo show with hour-changing timeseries works
ok 53 tempo show with minute-changing timeseries works
ok 54 tempo help shows the help
ok 55 tempo help describes a valid timeseries text stream
ok 56 tempo help mentions the describe subcommand
ok 57 tempo help mentions the help subcommand
ok 58 tempo help mentions the show subcommand
```

## Annexe interpolate-subcommand: Rapport de tests Bats

* Nombre de tests réussis pour la branche `interpolate-subcommand`? 62
```
1..63
ok 1 tempo describe with empty timeseries displays the domain
ok 2 tempo describe with timeseries of size 1 displays the domain
ok 3 tempo describe with chronological timeseries of size 2 displays the domain
ok 4 tempo describe with antichronological timeseries of size 2 displays the domain
ok 5 tempo describe with timeseries with repeated offsets displays the domain
ok 6 tempo describe with empty timeseries displays the codomain
ok 7 tempo describe with timeseries of size 1 displays the codomain
ok 8 tempo describe with chronological timeseries of size 2 displays the codomain
ok 9 tempo describe with antichronological timeseries of size 2 displays the codomain
ok 10 tempo describe with timeseries with repeated offsets displays the codomain
ok 11 tempo describe with empty timeseries displays the size
ok 12 tempo describe with timeseries of size 1 displays the size
ok 13 tempo describe with chronological timeseries of size 2 displays the size
ok 14 tempo describe with antichronological timeseries of size 2 displays the size
ok 15 tempo describe with timeseries with repeated offsets displays the size
ok 16 tempo describe with empty timeseries displays the duration
ok 17 tempo describe with timeseries of size 1 displays the duration
ok 18 tempo describe with chronological timeseries of size 2 displays the duration
ok 19 tempo describe with antichronological timeseries of size 2 displays the duration
ok 20 tempo describe with timeseries with repeated offsets displays the duration
ok 21 tempo describe with empty timeseries displays the amplitude
ok 22 tempo describe with timeseries of size 1 displays the amplitude
ok 23 tempo describe with chronological timeseries of size 2 displays the amplitude
ok 24 tempo describe with antichronological timeseries of size 2 displays the amplitude
ok 25 tempo describe with timeseries with repeated offsets displays the amplitude
ok 26 tempo show with datetime missing the character T returns an error
ok 27 tempo show with wrong character in date returns an error
ok 28 tempo show with wrong character in time returns an error
ok 29 tempo show with wrong day returns an error
ok 30 tempo show with another wrong day returns an error
ok 31 tempo show with wrong month returns an error
ok 32 tempo show with wrong year returns an error
ok 33 tempo show with empty observation line returns an error
ok 34 tempo show with wrong character in observation returns an error
ok 35 tempo show with wrong offset format returns an error
ok 36 tempo show with wrong value format returns an error
ok 37 tempo show with negative offset format returns an error
not ok 38 tempo interpolate with empty timeseries works
# (in test file bats/test_interpolate.bats, line 11)
#   `[ "$status" -ne 0 ]' failed
ok 39 tempo interpolate with timeseries of size 1 works
ok 40 tempo interpolate with timeseries of size 2 works
ok 41 tempo interpolate with timeseries of size 3 works
ok 42 tempo describe runs without memory problem
ok 43 tempo help runs without memory problem
ok 44 tempo show runs without memory problem on empty timeseries
ok 45 tempo show runs without memory problem on nonempty timeseries
ok 46 tempo show with empty timeseries works
ok 47 tempo show with timeseries of size 1 works
ok 48 tempo show with timeseries of size 1 with spaces works
ok 49 tempo show with chronological timeseries of size 2 works
ok 50 tempo show with antichronological timeseries of size 2 works
ok 51 tempo show with timeseries with repeated offsets works
ok 52 tempo show with timeseries with multiple repeated offsets works
ok 53 tempo show with year-changing timeseries works
ok 54 tempo show with month-changing timeseries works
ok 55 tempo show with day-changing timeseries works
ok 56 tempo show with hour-changing timeseries works
ok 57 tempo show with minute-changing timeseries works
ok 58 tempo help shows the help
ok 59 tempo help describes a valid timeseries text stream
ok 60 tempo help mentions the describe subcommand
ok 61 tempo help mentions the help subcommand
ok 62 tempo help mentions the show subcommand
ok 63 tempo help mentions the interpolate subcommand
```

## Annexe interpolate-step-option: Rapport de tests Bats

* Nombre de tests réussis pour la branche `interpolate-step-option`? 61
```
1..62
ok 1 tempo describe with empty timeseries displays the domain
ok 2 tempo describe with timeseries of size 1 displays the domain
ok 3 tempo describe with chronological timeseries of size 2 displays the domain
ok 4 tempo describe with antichronological timeseries of size 2 displays the domain
ok 5 tempo describe with timeseries with repeated offsets displays the domain
ok 6 tempo describe with empty timeseries displays the codomain
ok 7 tempo describe with timeseries of size 1 displays the codomain
ok 8 tempo describe with chronological timeseries of size 2 displays the codomain
ok 9 tempo describe with antichronological timeseries of size 2 displays the codomain
ok 10 tempo describe with timeseries with repeated offsets displays the codomain
ok 11 tempo describe with empty timeseries displays the size
ok 12 tempo describe with timeseries of size 1 displays the size
ok 13 tempo describe with chronological timeseries of size 2 displays the size
ok 14 tempo describe with antichronological timeseries of size 2 displays the size
ok 15 tempo describe with timeseries with repeated offsets displays the size
ok 16 tempo describe with empty timeseries displays the duration
ok 17 tempo describe with timeseries of size 1 displays the duration
ok 18 tempo describe with chronological timeseries of size 2 displays the duration
ok 19 tempo describe with antichronological timeseries of size 2 displays the duration
ok 20 tempo describe with timeseries with repeated offsets displays the duration
ok 21 tempo describe with empty timeseries displays the amplitude
ok 22 tempo describe with timeseries of size 1 displays the amplitude
ok 23 tempo describe with chronological timeseries of size 2 displays the amplitude
ok 24 tempo describe with antichronological timeseries of size 2 displays the amplitude
ok 25 tempo describe with timeseries with repeated offsets displays the amplitude
ok 26 tempo show with datetime missing the character T returns an error
ok 27 tempo show with wrong character in date returns an error
ok 28 tempo show with wrong character in time returns an error
ok 29 tempo show with wrong day returns an error
ok 30 tempo show with another wrong day returns an error
ok 31 tempo show with wrong month returns an error
ok 32 tempo show with wrong year returns an error
ok 33 tempo show with empty observation line returns an error
ok 34 tempo show with wrong character in observation returns an error
ok 35 tempo show with wrong offset format returns an error
ok 36 tempo show with wrong value format returns an error
ok 37 tempo show with negative offset format returns an error
not ok 38 tempo interpolate -s 4s with timeseries of size 3 works
# (from function `assert_line' in file bats/bats-assert/src/assert_line.bash, line 202,
#  in test file bats/test_interpolate_step.bats, line 13)
#   `assert_line --index 2 "2025-09-01T09:00:08 17"' failed
#
# -- line differs --
# index    : 2
# expected : 2025-09-01T09:00:08 17
# actual   : 2025-09-01T09:00:05 20
# --
#
ok 39 tempo interpolate -s 30m with timeseries of size 2 works
ok 40 tempo interpolate -s 4h with timeseries 24h.ts works
ok 41 tempo describe runs without memory problem
ok 42 tempo help runs without memory problem
ok 43 tempo show runs without memory problem on empty timeseries
ok 44 tempo show runs without memory problem on nonempty timeseries
ok 45 tempo show with empty timeseries works
ok 46 tempo show with timeseries of size 1 works
ok 47 tempo show with timeseries of size 1 with spaces works
ok 48 tempo show with chronological timeseries of size 2 works
ok 49 tempo show with antichronological timeseries of size 2 works
ok 50 tempo show with timeseries with repeated offsets works
ok 51 tempo show with timeseries with multiple repeated offsets works
ok 52 tempo show with year-changing timeseries works
ok 53 tempo show with month-changing timeseries works
ok 54 tempo show with day-changing timeseries works
ok 55 tempo show with hour-changing timeseries works
ok 56 tempo show with minute-changing timeseries works
ok 57 tempo help shows the help
ok 58 tempo help describes a valid timeseries text stream
ok 59 tempo help mentions the describe subcommand
ok 60 tempo help mentions the help subcommand
ok 61 tempo help mentions the show subcommand
ok 62 tempo help mentions the -s|--step option
```
