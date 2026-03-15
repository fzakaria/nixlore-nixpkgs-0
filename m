From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electron_39: fix patchdir patch dir
Date: Sun, 15 Mar 2026 20:38:55 +0000
Message-ID: <500068.c4063844556@nixpkgs.nixlore.dev>
In-Reply-To: <500068@nixpkgs.nixlore.dev>
References: <500068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500068#issuecomment-4063844556
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

still fails:

```
electron-unwrapped> applying patch /nix/store/mplyzscbw4g4fbfr9bhvy1wsncnpjfbv-39-angle-patchdir.patch
electron-unwrapped> patching file electron/patches/config.json
electron-unwrapped> Hunk #1 FAILED at 14.
electron-unwrapped> 1 out of 1 hunk FAILED -- saving rejects to file electron/patches/config.json.rej
```
