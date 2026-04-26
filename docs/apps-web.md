# CEDRE Fleet Check Web

Nouvelle application web production-ready destinee a remplacer progressivement la demo statique `demo-web/index.html`.

## Role de Netlify

Netlify sert uniquement le front compile depuis `apps/web/dist`.
Les donnees, l'authentification, les photos et les rapports sont centralises dans Supabase.

## Demarrage local

```bash
cd apps/web
cp .env.example .env
npm install
npm run dev
```

Sans variables Supabase, l'application demarre en mode demo front pour valider le shell et le routage.

## Variables Netlify

- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

La cle `service_role` Supabase ne doit jamais etre exposee au front.

## Migration depuis la demo

1. Garder `demo-web/index.html` comme reference UX et fonctionnelle.
2. Migrer chaque ecran chauffeur vers `features/inspections/driver-flow`.
3. Remplacer les lectures/ecritures `localStorage` par les APIs Supabase.
4. Uploader les photos et signatures dans le bucket `inspection-assets`.
5. Garder la generation PDF front en phase 1, puis brancher `supabase/functions/generate-report` si necessaire.
6. Brancher les pages admin CRUD sur `vehicles`, `profiles`, `equipment_items`.
7. Ajouter des tests sur `inspection.rules.ts` avant toute modification de flow.
