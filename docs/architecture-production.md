# Architecture production cible

## Objectif

Transformer la demo locale en web app exploitable par une flotte de plus de 20 chauffeurs.

## Stack retenue

- Front: Vite, React, TypeScript
- Hosting front: Netlify
- Backend: Supabase Auth, Postgres, Storage, RLS
- PDF: front en phase 1, Edge Function en phase 2

## Repertoires

- `demo-web/`: demo statique conservee comme reference terrain.
- `apps/web/`: nouvelle application front production.
- `supabase/migrations/`: schema, RLS et storage policies.
- `supabase/functions/`: fonctions backend optionnelles.

## Source de verite

- Avant: navigateur et `localStorage`.
- Apres: Supabase Postgres + Storage.
- Local browser: uniquement cache/brouillon temporaire a ajouter en phase offline.

## Roles

- `driver`: cree ses propres inspections, lit ses rapports.
- `admin`: gere flotte, chauffeurs, materiels, rapports de son organisation.

## Donnees principales

- `organizations`
- `profiles`
- `vehicles`
- `equipment_items`
- `inspections`
- `inspection_assets`
- `inspection_photos`
- `inspection_signatures`
- `inspection_reports`
- `audit_logs`

## Plan de migration

1. Poser le socle web et Supabase sans casser la demo.
2. Extraire les regles metier et les tester.
3. Migrer le flow depart.
4. Migrer le flow retour.
5. Brancher photos/signature Storage.
6. Brancher rapports PDF.
7. Construire l'admin complet.
8. Ajouter brouillons offline et retry upload.
9. Deployer staging Netlify + Supabase.
10. Test terrain mobile puis production.
