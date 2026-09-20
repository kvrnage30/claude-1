# refs/produits/ — où déposer les photos produit

**Un dossier par produit**, nommé comme le produit en minuscules avec des
tirets. Dedans, trois sous-dossiers :

```
refs/produits/
└── serum-nuit/
    ├── packshots/   Produit seul, fond neutre/blanc/détouré. La référence.
    ├── lifestyle/   Produit en contexte : main, table, salle de bain, modèle
    ├── details/     Macro : texture, étiquette, bouchon, matière, couture
    └── FICHE.md     (optionnel) nom exact, contenance, matière, couleurs, claims
```

`_exemple-mon-produit/` est un gabarit : copie-le, renomme-le, remplis-le.

## Ce qui aide vraiment Claude

- **Plusieurs angles** du même produit : face, 3/4, dos, dessus.
- **La plus haute résolution que tu as.** Pas de capture d'écran de ton Shopify.
- **Au moins un packshot fond blanc propre** : c'est ce qui sert de référence
  de forme, de couleur et d'étiquette pour toute génération.
- **Une photo de l'étiquette lisible** dans `details/` si le texte compte.
- Formats : `.jpg`, `.png`, `.webp`. Le `.heic` de l'iPhone passe mal —
  convertis-le (`scripts/` peut s'en charger).

## Nommage

`<produit>_<type>_<variante>_v01.jpg`

```
serum-nuit_packshot_fond-blanc_v01.jpg
serum-nuit_lifestyle_salle-de-bain_v02.jpg
serum-nuit_detail_etiquette_v01.jpg
```

Minuscules, tirets, pas d'accents, pas d'espaces. Si tes photos sortent de
l'appareil en `IMG_4821.JPG`, dépose-les quand même — un script de renommage
les remettra d'équerre.
