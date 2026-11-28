# ![app icon](./.github/readme-images/app-icon.png) My Tachiyomi / Mihon Extensions

Personal extension repository forked from [`crklz/tachi-revival`](https://github.com/crklz/tachi-revival) (based on `ThePBone/tachiyomi-extensions-revived`).

## Downloads

### Add this repo to Mihon / Tachiyomi (v0.15.2 and later)

1. Open **Mihon** or **Tachiyomi** (v0.15.2+).
2. Go to **Settings > Browse > Extension repos > Add**.
3. Enter the following URL and accept:
   `https://raw.githubusercontent.com/abderrahmanBouanani/my-project/repo/index.min.json`
   *(Alternative CDN mirror: `https://cdn.jsdelivr.net/gh/abderrahmanBouanani/my-project@repo/index.min.json`)*
4. Go to the extension management screen, refresh it, and download the extensions you want.
5. After installing an extension, approve it by tapping **Trust**.

> [!NOTE]
> All extensions in this repo use the `revived` package suffix (`eu.kanade.tachiyomi.revived`). Uninstall older extensions with conflicting sources before installing from this repo.

### Direct APK downloads
Once the GitHub Actions workflow has built the `repo` branch, you can also download APK files directly from the [`repo` branch](https://github.com/abderrahmanBouanani/my-project/tree/repo/apk).

---

## CI Setup (GitHub Actions)

The CI workflow ([`.github/workflows/build_push.yml`](./.github/workflows/build_push.yml)) builds all extensions on pushes to `main` (or manual **Run workflow** dispatch) and automatically initializes and updates the `repo` branch (`repo.json`, `index.json`, `index.min.json`, `icon/`, and `apk/`).

Before running the workflow for the first time, add these 4 repository secrets under **Settings > Secrets and variables > Actions**:

| Secret | Description |
| --- | --- |
| `SIGNING_KEY` | Base64-encoded `.jks` keystore file |
| `ALIAS` | Key alias inside the keystore (e.g., `signingkey`) |
| `KEY_STORE_PASSWORD` | Keystore password |
| `KEY_PASSWORD` | Key password |

Example command to generate a signing keystore and encode it for `SIGNING_KEY`:

```bash
keytool -genkeypair -v \
  -keystore signingkey.jks \
  -alias signingkey \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000

base64 -w 0 signingkey.jks
```

*(On macOS, use `base64 -i signingkey.jks | tr -d '\n'`.)*

After saving the secrets, go to the **Actions** tab and run the **CI** workflow manually (or push a change to `main`) to build the APKs and publish the `repo` branch.

## Disclaimer

The maintainer of this repository does not have any affiliation with the content providers available.

## License

    Copyright 2015 Javier Tomás

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

    http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
