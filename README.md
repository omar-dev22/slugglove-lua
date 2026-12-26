# SlugGlove Remote Lua Hot-Reload Repo

Lightweight repository containing only the hot-reloadable `.lua` scripts and `manifest.json` for `Demo.unity`.

## 1. Push to a tiny GitHub repo
Create an empty GitHub repository (public is easiest; private requires a read-only GitHub PAT entered in the in-app **Repo** panel), then run inside this folder:

```powershell
git remote add origin https://github.com/<YOUR_OWNER>/<YOUR_REPO>.git
git push -u origin main
```

## 2. Configure the Android APK (no rebuild needed!)
1. Launch `Demo` on your phone.
2. Tap the **LUA** button (top-right).
3. Tap **Repo**.
4. Enter:
   - **Owner**: `<YOUR_OWNER>`
   - **Repo**: `<YOUR_REPO>`
   - **Branch**: `main`
   - **SubPath**: *(leave empty)*
   - **Token**: *(leave empty for public repo; paste PAT for private repo)*
5. Tap **Save & Fetch GitHub**.

## 3. Sync changes from the Unity project
From `d:\in air action 1`:
```powershell
.\Tools\Sync-LuaToRemoteRepo.ps1
cd RemoteLuaRepo
git add -A
git commit -m "Update Lua scripts"
git push
```
Then tap **GitHub** in the phone overlay to hot-reload live.
