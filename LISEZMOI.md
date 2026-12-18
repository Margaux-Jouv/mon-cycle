# Mon cycle : mise en ligne (≈ 30 min, gratuit)

Deux services gratuits, sans carte bancaire : **Supabase** (la base où vos jours sont enregistrés) et **GitHub** (qui héberge l'application).

## Ce qu'il faut savoir avant
- Le **code** de l'application sera public sur GitHub (c'est obligatoire pour GitHub Pages gratuit). Il ne contient **aucune donnée** : vos jours sont dans Supabase, protégés par votre compte.
- Chaque compte ne peut lire et modifier que ses propres jours. La règle est appliquée par la base, pas par l'application.
- L'application fonctionne aussi sans réseau : les jours notés hors ligne sont envoyés à la base au retour de la connexion.

## Contenu du kit
- `docs/` : l'application (index.html, config.js, manifest, sw.js, icônes)
- `supabase/schema.sql` : la base de données (à exécuter une fois)
- `.github/workflows/keepalive.yml` : garde la base éveillée

## 1. Créer la base (Supabase)
1. Allez sur https://supabase.com, créez un compte, puis **New project**. Choisissez un nom, un mot de passe de base (notez-le) et une région **en Europe** (Paris ou Francfort).
2. Une fois le projet créé : **SQL Editor** → **New query**.
3. Ouvrez `supabase/schema.sql`, copiez **tout** son contenu, collez-le et cliquez **Run**. Vous devez voir « Success ».

## 2. Récupérer l'adresse et la clé
**Project Settings → API** (ou « Data API » / « API Keys ») :
- **Project URL** (https://xxxx.supabase.co)
- la clé **publishable** (ou « anon public »)

Ne copiez **jamais** la clé « secret » / « service_role ».

## 3. Renseigner `docs/config.js`
Remplacez les deux valeurs `COLLE_ICI…` par l'adresse et la clé, en gardant les guillemets simples.

## 4. Publier l'application (GitHub Pages)
1. Créez un compte sur https://github.com, puis **New repository** : public, nom libre (ex. `mon-cycle`).
2. **Add file → Upload files** : envoyez le contenu du kit (dossiers `docs`, `supabase`, `.github` et ce fichier).
   Le dossier `.github` est parfois caché. S'il n'est pas envoyé, faites **Add file → Create new file**, nommez-le `.github/workflows/keepalive.yml` et collez son contenu.
3. **Settings → Pages** : Source = **Deploy from a branch**, branche `main`, dossier **/docs**, puis **Save**.
4. Après 1 à 2 minutes, l'adresse apparaît : `https://VOTRE-PSEUDO.github.io/mon-cycle/`.

## 5. Régler la connexion (Supabase)
1. **Authentication → URL Configuration** : dans **Site URL**, collez l'adresse de l'étape 4. Sans ça, le lien de confirmation reçu par e-mail ne ramènera pas vers l'application.
2. Ouvrez l'application, saisissez votre e-mail et un mot de passe solide, puis touchez **Créer mon compte**.
3. Ouvrez le lien reçu par e-mail, puis revenez dans l'application et touchez **Se connecter**.
4. **Important : fermez les inscriptions.** Dans Supabase, **Authentication → Sign In / Providers** (ou « Settings »), désactivez **Allow new users to sign up**. Personne d'autre ne pourra alors créer de compte sur votre base.

Mot de passe oublié : dans Supabase, **Authentication → Users**, cliquez sur votre compte puis **Send password recovery**.

## 6. Installer sur le téléphone
- **iPhone** : ouvrez l'adresse dans **Safari** → bouton Partager → **Sur l'écran d'accueil**. Ouvrez ensuite l'application depuis l'icône et connectez-vous **dans l'application** (elle ne partage pas la connexion de Safari).
- **Android** : Chrome → menu ⋮ → **Installer l'application**.

## 7. Garder la base éveillée
Supabase gratuit met un projet en pause après 7 jours sans activité. Si vous notez chaque jour, ça n'arrivera pas. Pour les vacances, le workflow `keepalive.yml` l'appelle tous les 2 jours :
1. Sur GitHub : **Settings → Secrets and variables → Actions → New repository secret**. Créez `SUPABASE_URL` (l'adresse) et `SUPABASE_ANON_KEY` (la clé publishable).
2. Onglet **Actions** : activez les workflows si GitHub le demande, puis **Garder la base éveillée → Run workflow** une fois pour tester. La coche doit être verte.

Si le projet est quand même en pause : Supabase → votre projet → **Restore**. Rien n'est perdu.

## Sauvegardes
- Dans l'application : **Aide → Mon compte → Exporter mes données** (fichier .json).
- Dans Supabase : **Table Editor → cycle_days → Export to CSV**.

## Mettre à jour l'application
Remplacez `docs/index.html` sur GitHub (**Add file → Upload files**). Le téléphone récupère la nouvelle version à la prochaine ouverture avec du réseau. Si elle n'apparaît pas, fermez complètement l'application et rouvrez-la.

## Dépannage
- « Configuration manquante » : `config.js` mal rempli.
- « Connexion impossible » ou erreur sur la table : `schema.sql` pas exécuté en entier.
- Le lien de confirmation ouvre une page d'erreur : vérifiez la **Site URL** (étape 5.1).
- En haut à droite, « Hors ligne · N en attente » : les jours sont gardés sur le téléphone et partiront au retour du réseau. Ne vous déconnectez pas avant.
