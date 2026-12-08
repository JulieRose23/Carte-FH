# Carte des Faisceaux Hertziens (ANFR)

Application cartographique interactive permettant de visualiser et d'analyser les liaisons faisceaux hertziens (FH) déclarées à l'ANFR en France métropolitaine et dans les DROM (Guadeloupe, Martinique, Guyane, La Réunion, Mayotte).

**Accès en ligne :** https://julierose23.github.io/Carte-FH/

## Fonctionnalités

* **Archives mensuelles ANFR :** navigation entre les différentes publications mensuelles de l'ANFR avec alerte automatique lors d'une nouvelle mise à jour.
* **Filtrage par opérateur :** Orange, SFR, Bouygues Telecom, Free Mobile, **TDF** et Autres (avec adaptation automatique des noms d'opérateurs locaux en Outre-Mer).
* **Filtrage par bande de fréquence :** `< 10 GHz`, `11 - 15 GHz`, `18 GHz`, `23 - 26 GHz`, `32 - 38 GHz` et `70 - 80 GHz (E-Band)`.
* **Filtrage géographique :** vue globale France entière ou zoom/découpage précis sur une région de Métropole ou un DROM.
* **Filtres avancés (`Tous` / `Oui` / `Non`) :**
  * **Liens activés :** filtrage selon la présence d'une date de mise en service ANFR.
  * **Liens résolus :** affichage des liaisons appariées entre deux supports, des émetteurs non résolus (en pointillés), ou des deux.
  * **Évolutions du mois :** comparaison automatique avec l'archive du mois précédent pour isoler les **nouveautés (ajouts du mois)**, les **suppressions du mois** ou les **liens inchangés**.
  * **Sites mobiles (2G/3G/4G/5G) :** filtrage des liaisons ayant au moins une ou les deux extrémités implantées sur un site mobile actif (avec badge dédié dans l'infobulle).
* **Profil altimétrique & zone de Fresnel (F1) :** calcul en temps réel du profil topographique (MNT IGN) entre deux supports, affichage de l'ellipsoïde de Fresnel à 60 % (courbure terrestre $k = 1,33$) et diagnostic automatique (*Dégagé* / *Obstrué*).
* **Fonds de carte multiples :** OpenStreetMap, Plan IGN et Photographies aériennes IGN (avec bascule automatique sur IGN en cas d'indisponibilité d'OSM), plus lien direct vers **Cartoradio** sur chaque site.

## Structure du dépôt

* `index.html` : interface cartographique autonome (Leaflet + Canvas HTML5 + module altimétrique IGN).
* `generer_fh.py` : script Python de traitement des exports ANFR (`SUP_SUPPORT.txt`, `SUP_STATION.txt`, `SUP_EMETTEUR.txt`, `SUP_ANTENNE.txt`, `SUP_BANDE.txt`) vers les fichiers GeoJSON par opérateur.
* `data/<AAAA-MM>/` : fichiers GeoJSON générés (`fh_orange.geojson`, `fh_sfr.geojson`, `fh_bouygues.geojson`, `fh_free.geojson`, `fh_tdf.geojson`, `fh_autres.geojson`).
* `data/archives.json` : index des archives disponibles.
* `data/regions.geojson` : contours administratifs des régions et DROM.
* `maj.sh` : script d'automatisation de mise à jour (compatible Termux / Linux).

## Mise à jour des données ANFR

1. Télécharger l'archive `.zip` des installations radioélectriques de plus de 5 watts sur [data.gouv.fr](https://www.data.gouv.fr/).
2. Extraire les fichiers `.txt` à la racine du projet et exécuter :
   ```bash
   python generer_fh.py
