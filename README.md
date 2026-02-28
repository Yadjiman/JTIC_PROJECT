# Akwaba Trust & Explore (ATE) - MVP

MVP hackathon pour le tourisme culturel en Côte d'Ivoire, basé sur Flutter + Firebase + Blockchain.

## Fonctionnalités implémentées

1. **Exploration intelligente**
   - Carte interactive avec marqueurs des sites culturels clés.
   - Recommandation top 3 par scoring pondéré.

2. **Authenticité Blockchain**
   - Génération de certificats avec hash SHA-256.
   - Exemple de smart contract Solidity pour enregistrer et vérifier un hash.

3. **Patrimoine oral**
   - Écran Scan & Voix avec simulation de scan d'objet et lecteur audio.

4. **Billetterie sécurisée**
   - Génération d'un hash de billet et affichage d'un QR code.

## Arborescence
- `lib/screens`: 4 écrans demandés.
- `lib/services`: services IA/scoring, hash blockchain, ticketing.
- `docs/firestore_schema.md`: structure des collections Firestore.
- `contracts/AteAuthenticityRegistry.sol`: contrat exemple.

## Lancement
```bash
flutter pub get
flutter run
```

> Ajouter vos clés Firebase et Google Maps pour une exécution complète.
