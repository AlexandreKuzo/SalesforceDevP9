# Projet n°9 - Salesforce Developer

## Auteur : Alexandre Kuzo

Repository contenant le code déployé pour une tâche de sprint en entreprise.

# Configuration CI/CD avec Gearset

## Vue d'ensemble
Ce projet utilise Gearset pour automatiser le déploiement des composants Salesforce 
entre les environnements (Sandbox → UAT → Production).

## Pipeline de déploiement
e
### Environnements
- **Source** : Sandbox / UAT
- **Destination** : Production
- **Déclencheurs** : Pull Request merge, déploiement manuel

### Composants déployés
- `PhoneEncoderE164.cls` - Classe Apex principale
- `PhoneEncoderE164Test.cls` - Tests unitaires
- `Screenflow_Invite_To_Platform.flow-meta.xml` - Flow modifié

### Processus de validation
1. Comparaison automatique des métadonnées
2. Exécution des tests unitaires
3. Vérification de la couverture de code (>= 75%)
4. Validation des dépendances
5. Déploiement si toutes les validations passent

### Sécurité
- IP Ranges configurés dans Security Settings
- Authentification OAuth
- Audit trail complet