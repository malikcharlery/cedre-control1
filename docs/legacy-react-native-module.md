# Legacy React Native Module

L'ancien module React Native/TypeScript qui vivait a la racine du projet a ete retire du dossier principal lors du nettoyage pre-deploiement.

Elements retires:

- `src/`
- `__tests__/`
- `package.json` racine legacy
- `tsconfig.json` racine legacy
- `jest.config.js`

Raison:

- ces fichiers ne sont plus utilises par `apps/web`
- ils ajoutaient de la confusion sur la vraie application a deployer
- ils melangeaient deux architectures differentes dans le meme niveau racine

Le projet actif est maintenant:

- `apps/web` pour l'application
- `demo-web` pour l'archive de demonstration
- `supabase` pour la couche data
