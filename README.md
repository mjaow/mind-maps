# Mind maps

A mind map editor that runs as a static website and saves to your own Google Drive.
No server, no build step, no database. Files: `index.html`, `config.js`.

## 1. Put it online (GitHub Pages)

1. Create a **public** repository, for example `mind-maps`. (Pages on private repositories needs a paid GitHub plan.)
2. Upload `index.html`, `config.js` and this file to the `main` branch.
3. Go to Settings > Pages, choose "Deploy from a branch", then `main` and `/ (root)`.
4. The site appears at `https://mjaow.github.io/mind-maps/` after a minute or so.

Any static host works the same way: Firebase Hosting, Cloudflare Pages, Netlify.

## 2. Let it use Google Drive

In https://console.cloud.google.com, signed in to the account that will own the app:

1. Create a project.
2. APIs & Services > Library: enable **Google Drive API**.
3. Google Auth Platform (OAuth consent screen): enter an app name and your email, audience **External**.
4. Data access: add the scope `https://www.googleapis.com/auth/drive.file`. Google lists it as non-sensitive.
5. Audience: add your own Google address as a test user, or publish the app if other people will sign in.
6. Clients > Create client > **Web application**. Under Authorized JavaScript origins add:
   - `https://mjaow.github.io` (no path, no trailing slash)
   - `http://localhost:8000` (only for running it on your computer)

   Leave redirect URIs empty.
7. Copy the client ID into `config.js` and commit it. The client ID is public by design. The app never needs a client secret, so don't put one in the repository.

## Run it on your computer

    python3 -m http.server 8000

Open http://localhost:8000. Opening `index.html` as a file will not work with Google sign-in.

## How storage works

- Maps are `.json` files in a **Mind Maps Web** folder in your Drive, overwritten in place.
- With `drive.file`, the app can only reach files it created. It cannot see the rest of your Drive.
- Unsaved edits are also kept in the browser until Drive confirms the save.
- Google sign-in lasts about an hour. After that the status turns to "Sign in again to keep saving". Press it to carry on.

## Bring in existing maps

- From the version inside Claude: Export > Backup file, then My maps > Import here.
- From ProcessOn or XMind: export as `.xmind`, `.mm` or Markdown, then import.

## Problems

| Message | Fix |
|---|---|
| `origin_mismatch` | The origin in step 2.6 must match the site address exactly. Changes can take a few minutes. |
| `access_denied` | Add your address as a test user (step 2.5). |
| "Google refused" | Enable the Google Drive API (step 2.2). |
| Nothing opens on sign-in | Allow pop-ups for the site. |
