# 🗄️ TP SQL – Base de données EduCore

Projet de groupe (Daizy et Evrad) : conception et exploitation de la base de données d'**EduCore**, une plateforme fictive de cours en ligne (utilisateurs, cours, inscriptions, paiements).

## 📋 Les missions

| Fichier | Mission | Notions travaillées |
|---|---|---|
| [`Educore.sql`](Educore.sql) | Script complet | Création de la base et des tables |
| `Mission 1.sql` | Modélisation | Tables, clés primaires et étrangères, contraintes `UNIQUE` et `CHECK` |
| `Mission 2.sql` | Jeu de données | `INSERT` d'utilisateurs, de cours, d'inscriptions et de paiements |
| `Mission 3.sql` | Analyses | Jointures, `GROUP BY`, `HAVING` (inscrits et revenus par cours) |
| `Mission 4.sql` | Suivi pédagogique | Progression moyenne par cours |
| `Mission 5.sql` | Requêtes avancées | Sous-requêtes (clients au-dessus de la moyenne, cours les plus chers) |
| `Mission 6.sql` | Vues | Utilisateurs actifs, revenu mensuel, cours populaires |
| `Mission 7.sql` | Optimisation | `EXPLAIN`, création d'index, comparaison avant / après |
| `Mission 8.sql` | Transactions | `START TRANSACTION`, `COMMIT`, `SAVEPOINT`, `ROLLBACK` |

## 🛠️ Technologies

MySQL / MariaDB (moteur InnoDB, encodage utf8mb4)

## 🚀 Utilisation

```bash
mysql -u root -p < Educore.sql
```

Exécute ensuite les missions dans l'ordre, de `Mission 1.sql` à `Mission 8.sql`.

## 👥 Auteurs

**Daizy Momha** ([GitHub](https://github.com/Daizy-22)) et **Evrad**
