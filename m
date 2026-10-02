From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] xapp: 3.2.2 -> 3.2.3
Date: Fri, 02 Oct 2026 01:50:53 +0000
Message-ID: <569257.c5944099196@nixpkgs.nixlore.dev>
In-Reply-To: <569257@nixpkgs.nixlore.dev>
References: <569257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569257#issuecomment-5944099196
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## [`npb`](https://github.com/samestep/npb/tree/v1.1.3) · 1532cf179cffe35d1cb25b9c1eedcd0396145b29 → 7e860623f62e4a10fdb4df922ec084b8b26b6603

Expand this for a reproducible command.
```sh
npb --base 1532cf179cffe35d1cb25b9c1eedcd0396145b29 --head 1532cf179cffe35d1cb25b9c1eedcd0396145b29 --patch 1532cf179cffe35d1cb25b9c1eedcd0396145b29...7e860623f62e4a10fdb4df922ec084b8b26b6603 -s x86_64-linux -s aarch64-linux -s aarch64-darwin
```
Expand this for a legend of all symbols below.
- ✅ = successfully built
- ❌ = failed to build
- 🚫 = dependency failed to build
- ❔ = couldn't try to build
- ⏩ = failed to evaluate
- ➖ = doesn't exist

### `x86_64-linux`

✅ → ✅ · 27 packages
- `cinnamon-gsettings-overrides`
- `cinnamon-screensaver`
- `cinnamon-session`
- `cinnamon`
- `hypnotix`
- `nemo-fileroller`
- `nemo-preview`
- `nemo-python`
- `nemo-seahorse`
- `nemo-with-extensions`
- `nemo`
- `pix`
- `python313Packages.python-xapp`
- `python314Packages.python-xapp`
- `sticky`
- `themechanger`
- `timeshift-minimal`
- `timeshift-unwrapped`
- `timeshift`
- `warpinator`
- `xapp-thumbnailers`
- `xapp`
- `xdg-desktop-portal-xapp`
- `xed-editor`
- `xfce4-settings`
- `xreader`
- `xviewer`

### `aarch64-linux`

✅ → ✅ · 27 packages
- `cinnamon-gsettings-overrides`
- `cinnamon-screensaver`
- `cinnamon-session`
- `cinnamon`
- `hypnotix`
- `nemo-fileroller`
- `nemo-preview`
- `nemo-python`
- `nemo-seahorse`
- `nemo-with-extensions`
- `nemo`
- `pix`
- `python313Packages.python-xapp`
- `python314Packages.python-xapp`
- `sticky`
- `themechanger`
- `timeshift-minimal`
- `timeshift-unwrapped`
- `timeshift`
- `warpinator`
- `xapp-thumbnailers`
- `xapp`
- `xdg-desktop-portal-xapp`
- `xed-editor`
- `xfce4-settings`
- `xreader`
- `xviewer`

### `aarch64-darwin`

No changes.
