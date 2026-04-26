# Vehicle Inspection Module

Application de controle vehicule CEDRE, structuree pour une exploitation web moderne avec `apps/web` comme application principale, `demo-web` comme archive de secours et `supabase` comme source de verite.

## Structure

```text
vehicle-inspection-module/
  apps/
    web/        # application principale React/Vite
  demo-web/     # archive statique de reference
  docs/         # documentation projet
  supabase/     # schema, policies, seed et fonctions backend
  README.md     # point d'entree principal
```

## Role de chaque dossier

- `apps/web/`: application principale a deployer sur Vercel.
- `demo-web/`: reference UX/fonctionnelle autonome, a garder comme archive de secours.
- `supabase/`: migrations SQL, seed et fonctions associees a l'infrastructure de donnees.
- `docs/`: documentation projet centralisee.

## Lancer l'application

```bash
cd apps/web
npm install
npm run dev
```

L'application tourne en mode demo local si `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` ne sont pas renseignes.

## Build

```bash
cd apps/web
npm run build
```

## Deploiement sur Vercel

Projet cible:

- Root Directory: `apps/web`
- Framework Preset: `Vite`
- Build Command: `npm run build`
- Output Directory: `dist`

Variables d'environnement a configurer dans Vercel:

- `VITE_SUPABASE_URL`
- `VITE_SUPABASE_ANON_KEY`

## Documentation

- `docs/apps-web.md`: notes sur l'application web principale.
- `docs/demo-web.md`: description de la demo statique archivee.
- `docs/architecture-production.md`: cible d'architecture et migration.
- `docs/legacy-react-native-module.md`: trace de l'ancien module React Native retire du dossier principal.

## Notes importantes

- `apps/web` n'a pas ete supprime ni modifie dans sa logique metier.
- `demo-web` est conserve intact comme archive de secours.
- `supabase` est conserve intact.
- Les fichiers parasites et reliquats du vieux module racine ont ete retires pour clarifier la base avant deploiement.
