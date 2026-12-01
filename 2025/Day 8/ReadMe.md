#AOC 2025 Day 8

Distance entre 2 points sur un axe 3D :

Racine carrée( (xa - xb)^2^ + (ya - yb)^2^ + (za - zb)^2^ )

- Calculer la distance entre chaque points
- trier de la plus petite distance à la plus grande
- prendre le premier couple le mettre dans un groupe
- prendre le second
    - si un des 2 points est déjà dans un groupe on ajoute le couple dans le groupe
    - si les deux points sont déjà dans un groupe on ne fait rien
    - sinon on créait un nouveau groupe avec le couple
- Trier les groupes du plus grand au plus petit
- Prendre le nombre de groupes de tête demandé
